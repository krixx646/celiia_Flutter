import os
import cv2

source_dir = r"C:\Users\ADMIN\Desktop\gif exercises\BIBLIOTECA DE EJERCICIOS\No_Equipment_Premium"
out_dir = r"C:\Users\ADMIN\Desktop\gif exercises\BIBLIOTECA DE EJERCICIOS\No_Equipment_Premium\frames"

os.makedirs(out_dir, exist_ok=True)

for file in os.listdir(source_dir):
    if file.endswith(".mp4"):
        path = os.path.join(source_dir, file)
        cap = cv2.VideoCapture(path)
        if cap.isOpened():
            total_frames = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
            cap.set(cv2.CAP_PROP_POS_FRAMES, total_frames // 2)
            ret, frame = cap.read()
            if ret:
                out_path = os.path.join(out_dir, file.replace(".mp4", ".jpg"))
                cv2.imwrite(out_path, frame)
        cap.release()
print("Done extracting frames.")
