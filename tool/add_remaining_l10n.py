"""Insert the remaining untranslated App Store / nutrition / account-deletion
strings into every non-English app_*.arb. Line-based so the rest of each
file is not reflowed.
"""

from __future__ import annotations

import io
import os

# (key, insert-after-anchor)
INSERTIONS = [
    ("errorDeleteAccount", "errorNotSignedIn"),
    ("nutritionSourcesTitle", "nutritionSetupFootnote"),
    ("nutritionSourcesBody", "nutritionSourcesTitle"),
    ("nutritionSourcesDisclaimer", "nutritionSourcesBody"),
    ("profileDeleteAccount", "profileLogOutButton"),
    ("profileDeleteAccountConfirmTitle", "profileDeleteAccount"),
    ("profileDeleteAccountConfirmBody", "profileDeleteAccountConfirmTitle"),
    ("profileDeleteAccountPasswordPrompt", "profileDeleteAccountConfirmBody"),
    ("profileDeleteAccountPasswordLabel", "profileDeleteAccountPasswordPrompt"),
    ("profileDeleteAccountButton", "profileDeleteAccountPasswordLabel"),
]

# locale -> {key: value}
TRANSLATIONS: dict[str, dict[str, str]] = {
    "es": {
        "errorDeleteAccount": "No hemos podido eliminar tu cuenta. Inténtalo de nuevo.",
        "nutritionSourcesTitle": "Cómo se calculan estos objetivos",
        "nutritionSourcesBody": "Las calorías diarias usan la ecuación de energía en reposo de Mifflin–St Jeor con un factor de actividad física moderada (aprox. 1,55). La proteína se estima cerca de 1,8 g por kg de peso corporal para adultos activos. La grasa se sitúa cerca del 25 % de las calorías, y los carbohidratos completan el resto — dentro de rangos habituales de orientación dietética.",
        "nutritionSourcesDisclaimer": "Estas cifras son solo estimaciones generales de bienestar. No son un diagnóstico, una prescripción ni un sustituto del consejo de un profesional sanitario o un dietista-nutricionista cualificado.",
        "profileDeleteAccount": "Eliminar cuenta",
        "profileDeleteAccountConfirmTitle": "¿Eliminar tu cuenta?",
        "profileDeleteAccountConfirmBody": "Esto elimina permanentemente tu cuenta y todos tus datos, incluidas las rutinas guardadas, el registro de comidas y el historial de chat. No se puede deshacer.",
        "profileDeleteAccountPasswordPrompt": "Introduce tu contraseña para confirmar.",
        "profileDeleteAccountPasswordLabel": "Contraseña",
        "profileDeleteAccountButton": "Eliminar mi cuenta",
    },
    "fr": {
        "errorDeleteAccount": "Nous n'avons pas pu supprimer votre compte. Veuillez réessayer.",
        "nutritionSourcesTitle": "Comment ces objectifs sont calculés",
        "nutritionSourcesBody": "Les calories quotidiennes utilisent l'équation de dépense énergétique au repos de Mifflin–St Jeor avec un facteur d'activité physique modérée (environ 1,55). Les protéines sont estimées près de 1,8 g par kg de poids corporel pour les adultes actifs. Les lipides sont fixés près de 25 % des calories, les glucides comblant le reste — dans des fourchettes courantes de recommandations alimentaires.",
        "nutritionSourcesDisclaimer": "Ces chiffres sont uniquement des estimations générales de bien-être. Ils ne constituent ni un diagnostic, ni une prescription, ni un substitut aux conseils d'un clinicien ou d'un diététicien qualifié.",
        "profileDeleteAccount": "Supprimer le compte",
        "profileDeleteAccountConfirmTitle": "Supprimer votre compte ?",
        "profileDeleteAccountConfirmBody": "Cela supprime définitivement votre compte et toutes vos données, y compris les routines enregistrées, les journaux de repas et l'historique de chat. Cette action est irréversible.",
        "profileDeleteAccountPasswordPrompt": "Saisissez votre mot de passe pour confirmer.",
        "profileDeleteAccountPasswordLabel": "Mot de passe",
        "profileDeleteAccountButton": "Supprimer mon compte",
    },
    "de": {
        "errorDeleteAccount": "Dein Konto konnte nicht gelöscht werden. Bitte versuche es erneut.",
        "nutritionSourcesTitle": "So werden diese Ziele berechnet",
        "nutritionSourcesBody": "Die täglichen Kalorien nutzen die Mifflin–St-Jeor-Gleichung für den Ruheenergiebedarf mit einem moderaten Aktivitätsfaktor (etwa 1,55). Protein wird für aktive Erwachsene bei etwa 1,8 g pro kg Körpergewicht geschätzt. Fett liegt bei etwa 25 % der Kalorien, Kohlenhydrate füllen den Rest — innerhalb üblicher ernährungsbezogener Richtwerte.",
        "nutritionSourcesDisclaimer": "Diese Werte sind nur allgemeine Wellness-Schätzungen. Sie sind keine Diagnose, keine Verordnung und kein Ersatz für den Rat einer qualifizierten Fachkraft oder einer registrierten Ernährungsberaterin bzw. eines registrierten Ernährungsberaters.",
        "profileDeleteAccount": "Konto löschen",
        "profileDeleteAccountConfirmTitle": "Konto löschen?",
        "profileDeleteAccountConfirmBody": "Dadurch werden dein Konto und alle deine Daten dauerhaft gelöscht, einschließlich gespeicherter Routinen, Mahlzeitenprotokolle und Chatverlauf. Das kann nicht rückgängig gemacht werden.",
        "profileDeleteAccountPasswordPrompt": "Gib dein Passwort zur Bestätigung ein.",
        "profileDeleteAccountPasswordLabel": "Passwort",
        "profileDeleteAccountButton": "Mein Konto löschen",
    },
    "it": {
        "errorDeleteAccount": "Non siamo riusciti a eliminare il tuo account. Riprova.",
        "nutritionSourcesTitle": "Come vengono calcolati questi obiettivi",
        "nutritionSourcesBody": "Le calorie giornaliere usano l'equazione di energia a riposo Mifflin–St Jeor con un fattore di attività fisica moderata (circa 1,55). Le proteine sono stimate vicino a 1,8 g per kg di peso corporeo per adulti attivi. I grassi sono impostati vicino al 25% delle calorie, con i carboidrati a riempire il resto — entro intervalli comuni delle linee guida alimentari.",
        "nutritionSourcesDisclaimer": "Queste cifre sono solo stime generali di benessere. Non sono una diagnosi, una prescrizione né un sostituto del consiglio di un clinico o di un dietista qualificati.",
        "profileDeleteAccount": "Elimina account",
        "profileDeleteAccountConfirmTitle": "Eliminare il tuo account?",
        "profileDeleteAccountConfirmBody": "Questo elimina definitivamente il tuo account e tutti i tuoi dati, incluse le routine salvate, i diari dei pasti e la cronologia chat. L'operazione non può essere annullata.",
        "profileDeleteAccountPasswordPrompt": "Inserisci la password per confermare.",
        "profileDeleteAccountPasswordLabel": "Password",
        "profileDeleteAccountButton": "Elimina il mio account",
    },
    "nl": {
        "errorDeleteAccount": "We konden je account niet verwijderen. Probeer het opnieuw.",
        "nutritionSourcesTitle": "Hoe deze doelen worden berekend",
        "nutritionSourcesBody": "Dagelijkse calorieën gebruiken de Mifflin–St Jeor-vergelijking voor rustenergie met een matige activiteitsfactor (ongeveer 1,55). Eiwit wordt geschat op ongeveer 1,8 g per kg lichaamsgewicht voor actieve volwassenen. Vet wordt op ongeveer 25% van de calorieën gezet, met koolhydraten voor de rest — binnen gangbare voedingsrichtlijnen.",
        "nutritionSourcesDisclaimer": "Deze cijfers zijn alleen algemene welzijnsschattingen. Ze zijn geen diagnose, voorschrift of vervanging van advies van een gekwalificeerde clinicus of diëtist.",
        "profileDeleteAccount": "Account verwijderen",
        "profileDeleteAccountConfirmTitle": "Je account verwijderen?",
        "profileDeleteAccountConfirmBody": "Dit verwijdert permanent je account en al je gegevens, inclusief opgeslagen routines, maaltijdlogs en chatgeschiedenis. Dit kan niet ongedaan worden gemaakt.",
        "profileDeleteAccountPasswordPrompt": "Voer je wachtwoord in om te bevestigen.",
        "profileDeleteAccountPasswordLabel": "Wachtwoord",
        "profileDeleteAccountButton": "Mijn account verwijderen",
    },
    "pl": {
        "errorDeleteAccount": "Nie udało się usunąć Twojego konta. Spróbuj ponownie.",
        "nutritionSourcesTitle": "Jak obliczane są te cele",
        "nutritionSourcesBody": "Dzienne kalorie opierają się na równaniu Mifflin–St Jeor dla energii spoczynkowej z umiarkowanym współczynnikiem aktywności fizycznej (ok. 1,55). Białko szacuje się na ok. 1,8 g na kg masy ciała u aktywnych dorosłych. Tłuszcz ustawia się na ok. 25% kalorii, a węglowodany uzupełniają resztę — w typowych zakresach zaleceń żywieniowych.",
        "nutritionSourcesDisclaimer": "Te wartości to tylko ogólne szacunki wellness. Nie stanowią diagnozy, recepty ani zamiennika porady wykwalifikowanego klinicysty lub dietetyka.",
        "profileDeleteAccount": "Usuń konto",
        "profileDeleteAccountConfirmTitle": "Usunąć Twoje konto?",
        "profileDeleteAccountConfirmBody": "To trwale usuwa Twoje konto i wszystkie dane, w tym zapisane rutyny, dzienniki posiłków i historię czatu. Tej operacji nie można cofnąć.",
        "profileDeleteAccountPasswordPrompt": "Wpisz hasło, aby potwierdzić.",
        "profileDeleteAccountPasswordLabel": "Hasło",
        "profileDeleteAccountButton": "Usuń moje konto",
    },
    "pt": {
        "errorDeleteAccount": "Não foi possível eliminar a sua conta. Tente novamente.",
        "nutritionSourcesTitle": "Como estes objetivos são calculados",
        "nutritionSourcesBody": "As calorias diárias usam a equação de energia em repouso de Mifflin–St Jeor com um fator de atividade física moderada (cerca de 1,55). A proteína é estimada perto de 1,8 g por kg de peso corporal para adultos ativos. A gordura fica perto de 25% das calorias, com os hidratos a preencher o restante — dentro de intervalos comuns de orientação alimentar.",
        "nutritionSourcesDisclaimer": "Estes valores são apenas estimativas gerais de bem-estar. Não são um diagnóstico, uma prescrição nem um substituto do conselho de um clínico ou nutricionista qualificado.",
        "profileDeleteAccount": "Eliminar conta",
        "profileDeleteAccountConfirmTitle": "Eliminar a sua conta?",
        "profileDeleteAccountConfirmBody": "Isto elimina permanentemente a sua conta e todos os seus dados, incluindo rotinas guardadas, registos de refeições e histórico de chat. Não pode ser anulado.",
        "profileDeleteAccountPasswordPrompt": "Introduza a sua palavra-passe para confirmar.",
        "profileDeleteAccountPasswordLabel": "Palavra-passe",
        "profileDeleteAccountButton": "Eliminar a minha conta",
    },
    "ru": {
        "errorDeleteAccount": "Не удалось удалить ваш аккаунт. Попробуйте ещё раз.",
        "nutritionSourcesTitle": "Как рассчитываются эти цели",
        "nutritionSourcesBody": "Суточные калории основаны на уравнении Mifflin–St Jeor для энергии покоя с умеренным коэффициентом физической активности (около 1,55). Белок оценивается примерно в 1,8 г на кг массы тела для активных взрослых. Жиры — около 25% калорий, остальное заполняют углеводы — в пределах распространённых диетических рекомендаций.",
        "nutritionSourcesDisclaimer": "Эти цифры — лишь общие оценки для велнеса. Они не являются диагнозом, назначением или заменой совета квалифицированного врача или диетолога.",
        "profileDeleteAccount": "Удалить аккаунт",
        "profileDeleteAccountConfirmTitle": "Удалить ваш аккаунт?",
        "profileDeleteAccountConfirmBody": "Это навсегда удалит ваш аккаунт и все данные, включая сохранённые программы, дневники питания и историю чата. Отменить это нельзя.",
        "profileDeleteAccountPasswordPrompt": "Введите пароль для подтверждения.",
        "profileDeleteAccountPasswordLabel": "Пароль",
        "profileDeleteAccountButton": "Удалить мой аккаунт",
    },
    "tr": {
        "errorDeleteAccount": "Hesabınız silinemedi. Lütfen tekrar deneyin.",
        "nutritionSourcesTitle": "Bu hedefler nasıl hesaplanır",
        "nutritionSourcesBody": "Günlük kaloriler, orta düzey fiziksel aktivite faktörü (yaklaşık 1,55) ile Mifflin–St Jeor dinlenme enerjisi denklemini kullanır. Protein, aktif yetişkinler için vücut ağırlığının kg'ı başına yaklaşık 1,8 g olarak tahmin edilir. Yağ kalorilerin yaklaşık %25'ine ayarlanır, kalanını karbonhidratlar doldurur — yaygın beslenme rehberliği aralıkları içinde.",
        "nutritionSourcesDisclaimer": "Bu rakamlar yalnızca genel sağlıklı yaşam tahminleridir. Teşhis, reçete veya nitelikli bir klinisyen ya da diyetisyenin tavsiyesinin yerine geçmez.",
        "profileDeleteAccount": "Hesabı sil",
        "profileDeleteAccountConfirmTitle": "Hesabınız silinsin mi?",
        "profileDeleteAccountConfirmBody": "Bu işlem hesabınızı ve kayıtlı rutinler, öğün kayıtları ve sohbet geçmişi dahil tüm verilerinizi kalıcı olarak siler. Geri alınamaz.",
        "profileDeleteAccountPasswordPrompt": "Onaylamak için şifrenizi girin.",
        "profileDeleteAccountPasswordLabel": "Şifre",
        "profileDeleteAccountButton": "Hesabımı sil",
    },
    "ar": {
        "errorDeleteAccount": "تعذّر حذف حسابك. يُرجى المحاولة مرة أخرى.",
        "nutritionSourcesTitle": "كيف تُحسب هذه الأهداف",
        "nutritionSourcesBody": "تعتمد السعرات اليومية على معادلة ميفلين–سانت جيور لطاقة الراحة مع عامل نشاط بدني متوسط (حوالي 1.55). تُقدَّر البروتينات بنحو 1.8 غ لكل كغ من وزن الجسم للبالغين النشطين. وتُضبط الدهون قرب 25٪ من السعرات، مع ملء الكربوهيدرات للباقي — ضمن نطاقات التوجيه الغذائي الشائعة.",
        "nutritionSourcesDisclaimer": "هذه الأرقام تقديرات عامة للعافية فقط. وهي ليست تشخيصًا أو وصفة طبية أو بديلاً عن مشورة طبيب أو أخصائي تغذية مؤهل.",
        "profileDeleteAccount": "حذف الحساب",
        "profileDeleteAccountConfirmTitle": "هل تريد حذف حسابك؟",
        "profileDeleteAccountConfirmBody": "يؤدي هذا إلى حذف حسابك وجميع بياناتك نهائيًا، بما في ذلك الروتينات المحفوظة وسجلات الوجبات وسجل الدردشة. لا يمكن التراجع عن ذلك.",
        "profileDeleteAccountPasswordPrompt": "أدخل كلمة المرور للتأكيد.",
        "profileDeleteAccountPasswordLabel": "كلمة المرور",
        "profileDeleteAccountButton": "احذف حسابي",
    },
    "hi": {
        "errorDeleteAccount": "हम आपका खाता नहीं हटा सके। कृपया फिर से कोशिश करें।",
        "nutritionSourcesTitle": "ये लक्ष्य कैसे गणना किए जाते हैं",
        "nutritionSourcesBody": "दैनिक कैलोरी मध्यम शारीरिक गतिविधि कारक (लगभग 1.55) के साथ Mifflin–St Jeor विश्राम ऊर्जा समीकरण का उपयोग करती हैं। सक्रिय वयस्कों के लिए प्रोटीन शरीर के वजन के प्रति किग्रा लगभग 1.8 ग्रा अनुमानित है। वसा कैलोरी का लगभग 25% निर्धारित है, और बाकी कार्ब्स भरते हैं — सामान्य आहार मार्गदर्शन सीमाओं के भीतर।",
        "nutritionSourcesDisclaimer": "ये आँकड़े केवल सामान्य वेलनेस अनुमान हैं। ये निदान, नुस्खा, या किसी योग्य चिकित्सक या पंजीकृत आहार विशेषज्ञ की सलाह का विकल्प नहीं हैं।",
        "profileDeleteAccount": "खाता हटाएँ",
        "profileDeleteAccountConfirmTitle": "अपना खाता हटाएँ?",
        "profileDeleteAccountConfirmBody": "यह आपके खाते और आपके सभी डेटा को स्थायी रूप से हटा देता है, जिसमें सहेजी गई दिनचर्या, भोजन लॉग और चैट इतिहास शामिल हैं। इसे पूर्ववत नहीं किया जा सकता।",
        "profileDeleteAccountPasswordPrompt": "पुष्टि के लिए अपना पासवर्ड दर्ज करें।",
        "profileDeleteAccountPasswordLabel": "पासवर्ड",
        "profileDeleteAccountButton": "मेरा खाता हटाएँ",
    },
    "zh": {
        "errorDeleteAccount": "无法删除您的账户，请重试。",
        "nutritionSourcesTitle": "这些目标如何计算",
        "nutritionSourcesBody": "每日热量采用 Mifflin–St Jeor 静息能量公式，并乘以中等体力活动系数（约 1.55）。活跃成人的蛋白质估算约为每公斤体重 1.8 克。脂肪约占热量的 25%，其余由碳水化合物补足——均在常见膳食指导范围内。",
        "nutritionSourcesDisclaimer": "这些数字仅为一般健康估算，并非诊断、处方，也不能替代合格临床医生或注册营养师的建议。",
        "profileDeleteAccount": "删除账户",
        "profileDeleteAccountConfirmTitle": "删除您的账户？",
        "profileDeleteAccountConfirmBody": "这将永久删除您的账户及所有数据，包括已保存的训练计划、饮食记录和聊天记录。此操作无法撤销。",
        "profileDeleteAccountPasswordPrompt": "请输入密码以确认。",
        "profileDeleteAccountPasswordLabel": "密码",
        "profileDeleteAccountButton": "删除我的账户",
    },
    "ja": {
        "errorDeleteAccount": "アカウントを削除できませんでした。もう一度お試しください。",
        "nutritionSourcesTitle": "これらの目標の計算方法",
        "nutritionSourcesBody": "1日のカロリーは、Mifflin–St Jeorの安静時エネルギー式に中程度の身体活動係数（約1.55）を用いて算出します。タンパク質は活動的な成人向けに体重1kgあたり約1.8gで推定します。脂質はカロリーの約25%とし、残りを炭水化物が埋めます——一般的な食事指導の範囲内です。",
        "nutritionSourcesDisclaimer": "これらの数値は一般的なウェルネスの目安にすぎません。診断や処方がなく、資格を持つ臨床医や管理栄養士の助言の代わりにもなりません。",
        "profileDeleteAccount": "アカウントを削除",
        "profileDeleteAccountConfirmTitle": "アカウントを削除しますか？",
        "profileDeleteAccountConfirmBody": "これにより、アカウントと保存済みルーティン、食事ログ、チャット履歴を含むすべてのデータが完全に削除されます。元に戻すことはできません。",
        "profileDeleteAccountPasswordPrompt": "確認のためパスワードを入力してください。",
        "profileDeleteAccountPasswordLabel": "パスワード",
        "profileDeleteAccountButton": "アカウントを削除する",
    },
    "ko": {
        "errorDeleteAccount": "계정을 삭제할 수 없습니다. 다시 시도해 주세요.",
        "nutritionSourcesTitle": "이 목표가 계산되는 방식",
        "nutritionSourcesBody": "일일 칼로리는 Mifflin–St Jeor 안정시 에너지 공식에 중간 신체 활동 계수(약 1.55)를 적용합니다. 단백질은 활동적인 성인 기준으로 체중 kg당 약 1.8g으로 추정합니다. 지방은 칼로리의 약 25%로 두고, 나머지는 탄수화물이 채웁니다 — 일반적인 식이 지침 범위 내입니다.",
        "nutritionSourcesDisclaimer": "이 수치는 일반적인 웰니스 추정일 뿐입니다. 진단이나 처방이 아니며, 자격을 갖춘 임상의 또는 등록 영양사의 조언을 대체하지 않습니다.",
        "profileDeleteAccount": "계정 삭제",
        "profileDeleteAccountConfirmTitle": "계정을 삭제할까요?",
        "profileDeleteAccountConfirmBody": "계정과 저장된 루틴, 식사 기록, 채팅 기록을 포함한 모든 데이터가 영구적으로 삭제됩니다. 되돌릴 수 없습니다.",
        "profileDeleteAccountPasswordPrompt": "확인을 위해 비밀번호를 입력하세요.",
        "profileDeleteAccountPasswordLabel": "비밀번호",
        "profileDeleteAccountButton": "내 계정 삭제",
    },
    "id": {
        "errorDeleteAccount": "Kami tidak dapat menghapus akun Anda. Silakan coba lagi.",
        "nutritionSourcesTitle": "Bagaimana target ini dihitung",
        "nutritionSourcesBody": "Kalori harian menggunakan persamaan energi istirahat Mifflin–St Jeor dengan faktor aktivitas fisik sedang (sekitar 1,55). Protein diperkirakan mendekati 1,8 g per kg berat badan untuk orang dewasa aktif. Lemak ditetapkan mendekati 25% kalori, dengan karbohidrat mengisi sisanya — dalam rentang panduan diet yang umum.",
        "nutritionSourcesDisclaimer": "Angka-angka ini hanya perkiraan kesejahteraan umum. Bukan diagnosis, resep, atau pengganti saran dari dokter atau ahli gizi yang berkualifikasi.",
        "profileDeleteAccount": "Hapus akun",
        "profileDeleteAccountConfirmTitle": "Hapus akun Anda?",
        "profileDeleteAccountConfirmBody": "Ini menghapus secara permanen akun dan semua data Anda, termasuk rutinitas tersimpan, catatan makanan, dan riwayat chat. Tindakan ini tidak dapat dibatalkan.",
        "profileDeleteAccountPasswordPrompt": "Masukkan kata sandi Anda untuk mengonfirmasi.",
        "profileDeleteAccountPasswordLabel": "Kata sandi",
        "profileDeleteAccountButton": "Hapus akun saya",
    },
    "th": {
        "errorDeleteAccount": "เราไม่สามารถลบบัญชีของคุณได้ โปรดลองอีกครั้ง",
        "nutritionSourcesTitle": "เป้าหมายเหล่านี้คำนวณอย่างไร",
        "nutritionSourcesBody": "แคลอรี่รายวันใช้สมการพลังงานขณะพัก Mifflin–St Jeor พร้อมปัจจัยกิจกรรมทางกายระดับปานกลาง (ประมาณ 1.55) โปรตีนประมาณใกล้ 1.8 กรัมต่อกก. น้ำหนักตัวสำหรับผู้ใหญ่ที่ออกกำลังกาย ไขมันตั้งไว้ใกล้ 25% ของแคลอรี่ และคาร์โบไฮเดรตเติมส่วนที่เหลือ — อยู่ในช่วงคำแนะนำด้านโภชนาการทั่วไป",
        "nutritionSourcesDisclaimer": "ตัวเลขเหล่านี้เป็นเพียงการประมาณเพื่อสุขภาพทั่วไป ไม่ใช่การวินิจฉัย การสั่งยา หรือทดแทนคำแนะนำจากแพทย์หรือนักโภชนาการที่ผ่านการรับรอง",
        "profileDeleteAccount": "ลบบัญชี",
        "profileDeleteAccountConfirmTitle": "ลบบัญชีของคุณหรือไม่?",
        "profileDeleteAccountConfirmBody": "การดำเนินการนี้จะลบบัญชีและข้อมูลทั้งหมดของคุณอย่างถาวร รวมถึงรูทีนที่บันทึกไว้ บันทึกมื้ออาหาร และประวัติแชท ไม่สามารถยกเลิกได้",
        "profileDeleteAccountPasswordPrompt": "ใส่รหัสผ่านเพื่อยืนยัน",
        "profileDeleteAccountPasswordLabel": "รหัสผ่าน",
        "profileDeleteAccountButton": "ลบบัญชีของฉัน",
    },
    "vi": {
        "errorDeleteAccount": "Chúng tôi không thể xóa tài khoản của bạn. Vui lòng thử lại.",
        "nutritionSourcesTitle": "Các mục tiêu này được tính như thế nào",
        "nutritionSourcesBody": "Calo hàng ngày dùng phương trình năng lượng nghỉ Mifflin–St Jeor với hệ số hoạt động thể chất vừa phải (khoảng 1,55). Protein ước tính gần 1,8 g mỗi kg cân nặng cho người trưởng thành năng động. Chất béo đặt gần 25% calo, phần còn lại là carbohydrate — trong các khoảng hướng dẫn dinh dưỡng phổ biến.",
        "nutritionSourcesDisclaimer": "Các con số này chỉ là ước tính sức khỏe tổng quát. Không phải chẩn đoán, đơn thuốc hay thay thế lời khuyên của bác sĩ hoặc chuyên gia dinh dưỡng đủ điều kiện.",
        "profileDeleteAccount": "Xóa tài khoản",
        "profileDeleteAccountConfirmTitle": "Xóa tài khoản của bạn?",
        "profileDeleteAccountConfirmBody": "Thao tác này xóa vĩnh viễn tài khoản và toàn bộ dữ liệu của bạn, bao gồm các lịch tập đã lưu, nhật ký bữa ăn và lịch sử chat. Không thể hoàn tác.",
        "profileDeleteAccountPasswordPrompt": "Nhập mật khẩu để xác nhận.",
        "profileDeleteAccountPasswordLabel": "Mật khẩu",
        "profileDeleteAccountButton": "Xóa tài khoản của tôi",
    },
}

L10N_DIR = os.path.join(
    os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "lib", "l10n"
)


def escape_json_string(value: str) -> str:
    return value.replace("\\", "\\\\").replace('"', '\\"')


def main() -> None:
    for locale, values in TRANSLATIONS.items():
        path = os.path.join(L10N_DIR, "app_%s.arb" % locale)
        with io.open(path, encoding="utf-8") as handle:
            text = handle.read()
            lines = text.splitlines(keepends=True)

        added = 0
        # Insert in dependency order so later anchors can find earlier inserts.
        for key, anchor in INSERTIONS:
            if any('"%s"' % key in line for line in lines):
                continue
            if key not in values:
                print("WARN %s: missing translation for %s" % (locale, key))
                continue
            index = next(
                (i for i, line in enumerate(lines) if '"%s"' % anchor in line),
                None,
            )
            if index is None:
                print("WARN %s: anchor %s not found for %s" % (locale, anchor, key))
                continue
            line = '  "%s": "%s",\n' % (key, escape_json_string(values[key]))
            lines.insert(index + 1, line)
            added += 1

        if added == 0:
            print("skip %s: already complete" % locale)
            continue

        with io.open(path, "w", encoding="utf-8", newline="\n") as handle:
            handle.writelines(lines)
        print("ok %s (+%d)" % (locale, added))


if __name__ == "__main__":
    main()
