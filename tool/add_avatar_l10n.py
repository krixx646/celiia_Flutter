"""Insert the chat voice + avatar strings into every app_*.arb.

Line-based on purpose: re-serialising the JSON would reflow all 18 files and
bury the new keys in an unreadable diff. Keys already present are left alone.
"""

import io
import os

ANCHOR = '"chatInputHint"'

ORDER = [
    "chatMicTooltip",
    "chatListening",
    "chatMicDenied",
    "chatSpeechUnavailable",
    "chatAvatarReady",
    "chatAvatarThinking",
    "chatAvatarSpeaking",
    "chatAvatarSemantics",
]

TRANSLATIONS = {
    "es": [
        "Mantén pulsado para hablar",
        "Escuchando…",
        "Se necesita acceso al micrófono para hablar con Celia.",
        "El reconocimiento de voz no está disponible en este dispositivo.",
        "Lista",
        "Pensando…",
        "Hablando…",
        "Avatar de Celia, {status}",
    ],
    "fr": [
        "Maintenez pour parler",
        "Écoute…",
        "L'accès au micro est nécessaire pour parler à Celia.",
        "La reconnaissance vocale n'est pas disponible sur cet appareil.",
        "Prête",
        "Réflexion…",
        "Elle parle…",
        "Avatar de Celia, {status}",
    ],
    "de": [
        "Zum Sprechen gedrückt halten",
        "Hört zu…",
        "Für Gespräche mit Celia wird Mikrofonzugriff benötigt.",
        "Spracherkennung ist auf diesem Gerät nicht verfügbar.",
        "Bereit",
        "Denkt nach…",
        "Spricht…",
        "Celia-Avatar, {status}",
    ],
    "it": [
        "Tieni premuto per parlare",
        "In ascolto…",
        "Serve l'accesso al microfono per parlare con Celia.",
        "Il riconoscimento vocale non è disponibile su questo dispositivo.",
        "Pronta",
        "Sta pensando…",
        "Sta parlando…",
        "Avatar di Celia, {status}",
    ],
    "nl": [
        "Houd ingedrukt om te praten",
        "Luistert…",
        "Toegang tot de microfoon is nodig om met Celia te praten.",
        "Spraakherkenning is niet beschikbaar op dit apparaat.",
        "Klaar",
        "Denkt na…",
        "Spreekt…",
        "Celia-avatar, {status}",
    ],
    "pl": [
        "Przytrzymaj, aby mówić",
        "Słucham…",
        "Dostęp do mikrofonu jest potrzebny, aby rozmawiać z Celią.",
        "Rozpoznawanie mowy nie jest dostępne na tym urządzeniu.",
        "Gotowa",
        "Myśli…",
        "Mówi…",
        "Awatar Celii, {status}",
    ],
    "pt": [
        "Mantenha pressionado para falar",
        "Ouvindo…",
        "É necessário acesso ao microfone para falar com a Celia.",
        "O reconhecimento de voz não está disponível neste dispositivo.",
        "Pronta",
        "Pensando…",
        "Falando…",
        "Avatar da Celia, {status}",
    ],
    "ru": [
        "Удерживайте, чтобы говорить",
        "Слушаю…",
        "Для разговора с Celia нужен доступ к микрофону.",
        "Распознавание речи недоступно на этом устройстве.",
        "Готова",
        "Думает…",
        "Говорит…",
        "Аватар Celia, {status}",
    ],
    "tr": [
        "Konuşmak için basılı tutun",
        "Dinliyor…",
        "Celia ile konuşmak için mikrofon erişimi gerekir.",
        "Bu cihazda konuşma tanıma kullanılamıyor.",
        "Hazır",
        "Düşünüyor…",
        "Konuşuyor…",
        "Celia avatarı, {status}",
    ],
    "ar": [
        "اضغط مع الاستمرار للتحدث",
        "تستمع…",
        "يلزم الوصول إلى الميكروفون للتحدث مع سيليا.",
        "التعرف على الكلام غير متاح على هذا الجهاز.",
        "جاهزة",
        "تفكّر…",
        "تتحدث…",
        "صورة سيليا الرمزية، {status}",
    ],
    "hi": [
        "बोलने के लिए दबाए रखें",
        "सुन रही है…",
        "सीलिया से बात करने के लिए माइक्रोफ़ोन की अनुमति चाहिए।",
        "इस डिवाइस पर वाक् पहचान उपलब्ध नहीं है।",
        "तैयार",
        "सोच रही है…",
        "बोल रही है…",
        "सीलिया अवतार, {status}",
    ],
    "zh": [
        "按住说话",
        "正在聆听…",
        "需要麦克风权限才能与 Celia 对话。",
        "此设备不支持语音识别。",
        "准备就绪",
        "思考中…",
        "说话中…",
        "Celia 虚拟形象，{status}",
    ],
    "ja": [
        "長押しで話す",
        "聞いています…",
        "Celia と話すにはマイクへのアクセスが必要です。",
        "この端末では音声認識を利用できません。",
        "待機中",
        "考え中…",
        "話しています…",
        "Celiaのアバター、{status}",
    ],
    "ko": [
        "길게 눌러 말하기",
        "듣는 중…",
        "Celia와 대화하려면 마이크 권한이 필요합니다.",
        "이 기기에서는 음성 인식을 사용할 수 없습니다.",
        "준비됨",
        "생각 중…",
        "말하는 중…",
        "Celia 아바타, {status}",
    ],
    "id": [
        "Tahan untuk berbicara",
        "Mendengarkan…",
        "Akses mikrofon diperlukan untuk berbicara dengan Celia.",
        "Pengenalan suara tidak tersedia di perangkat ini.",
        "Siap",
        "Berpikir…",
        "Berbicara…",
        "Avatar Celia, {status}",
    ],
    "th": [
        "กดค้างเพื่อพูด",
        "กำลังฟัง…",
        "ต้องอนุญาตให้เข้าถึงไมโครโฟนเพื่อพูดคุยกับ Celia",
        "อุปกรณ์นี้ไม่รองรับการรู้จำเสียงพูด",
        "พร้อม",
        "กำลังคิด…",
        "กำลังพูด…",
        "อวาตาร์ของ Celia, {status}",
    ],
    "vi": [
        "Giữ để nói",
        "Đang nghe…",
        "Cần quyền truy cập micrô để trò chuyện với Celia.",
        "Thiết bị này không hỗ trợ nhận dạng giọng nói.",
        "Sẵn sàng",
        "Đang nghĩ…",
        "Đang nói…",
        "Hình đại diện Celia, {status}",
    ],
}

L10N_DIR = os.path.join(
    os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "lib", "l10n"
)


def main():
    for locale, values in TRANSLATIONS.items():
        path = os.path.join(L10N_DIR, "app_%s.arb" % locale)
        with io.open(path, encoding="utf-8") as handle:
            lines = handle.readlines()

        pending = [
            (key, value)
            for key, value in zip(ORDER, values)
            if not any('"%s"' % key in line for line in lines)
        ]
        if not pending:
            print("skip %s: already present" % locale)
            continue

        index = next((i for i, line in enumerate(lines) if ANCHOR in line), None)
        if index is None:
            print("WARN %s: anchor %s not found" % (locale, ANCHOR))
            continue

        block = "".join('  "%s": "%s",\n' % (k, v) for k, v in pending)
        lines.insert(index + 1, block)
        with io.open(path, "w", encoding="utf-8", newline="\n") as handle:
            handle.writelines(lines)
        print("ok %s (+%d)" % (locale, len(pending)))


if __name__ == "__main__":
    main()
