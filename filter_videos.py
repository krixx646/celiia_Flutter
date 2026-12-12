import cv2
import os
import shutil
from PIL import Image
from transformers import pipeline
import torch

# Configuration
SOURCE_DIR = r"C:\Users\ADMIN\Desktop\gif exercises\BIBLIOTECA DE EJERCICIOS\1° BIBLIOTECA - GIFs PREMIUM DE EJERCICIOS"
DEST_DIR = r"C:\Users\ADMIN\Desktop\gif exercises\BIBLIOTECA DE EJERCICIOS\NO_EQUIPMENT"

# The labels we want the model to choose from
# We use zero-shot classification to detect if equipment is being used
LABELS = [
    "person doing bodyweight exercise without equipment",
    "person exercising with dumbbells",
    "person exercising with a barbell",
    "person exercising with kettlebell",
    "person using a gym machine",
    "person using resistance bands",
    "person using a weight plate"
]

def extract_middle_frame(video_path):
    """Extracts the middle frame of a video using OpenCV."""
    cap = cv2.VideoCapture(video_path)
    if not cap.isOpened():
        print(f"Error opening video: {video_path}")
        return None
        
    # Get total number of frames
    total_frames = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
    
    # Set frame position to the middle
    middle_frame_idx = total_frames // 2
    cap.set(cv2.CAP_PROP_POS_FRAMES, middle_frame_idx)
    
    ret, frame = cap.read()
    cap.release()
    
    if not ret:
        print(f"Error reading frame from video: {video_path}")
        return None
        
    # Convert from BGR (OpenCV format) to RGB (PIL format)
    frame_rgb = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
    return Image.fromarray(frame_rgb)

def main():
    print("Loading AI model... (This may take a minute on the first run as it downloads the model)")
    # Using CLIP for zero-shot image classification. It's lightweight and works well for this.
    device = 0 if torch.cuda.is_available() else -1 # Use GPU if available
    classifier = pipeline("zero-shot-image-classification", model="openai/clip-vit-base-patch32", device=device)
    
    os.makedirs(DEST_DIR, exist_ok=True)
    
    video_files = [f for f in os.listdir(SOURCE_DIR) if f.lower().endswith('.mp4')]
    print(f"Found {len(video_files)} MP4 files to process.")
    
    for i, filename in enumerate(video_files):
        video_path = os.path.join(SOURCE_DIR, filename)
        print(f"[{i+1}/{len(video_files)}] Analyzing {filename}...")
        
        frame = extract_middle_frame(video_path)
        if frame is None:
            continue
            
        # Run classification
        results = classifier(frame, candidate_labels=LABELS)
        
        # results is a list of dicts sorted by highest score
        top_result = results[0]
        top_label = top_result['label']
        score = top_result['score']
        
        print(f"  -> Predicted: '{top_label}' (Confidence: {score:.2f})")
        
        # If the top prediction is bodyweight exercise, move/copy it
        if top_label == "person doing bodyweight exercise without equipment":
            dest_path = os.path.join(DEST_DIR, filename)
            # Using copy2 to preserve metadata. Change to shutil.move if you want to move instead.
            shutil.copy2(video_path, dest_path)
            print(f"  -> [COPIED] {filename} to {DEST_DIR}")

if __name__ == "__main__":
    main()
