# -*- coding: utf-8 -*-
import os
import shutil
import cv2
from PIL import Image

# Configuration
SOURCE_DIR = r'C:\Users\ADMIN\Desktop\gif exercises\BIBLIOTECA DE EJERCICIOS\1° BIBLIOTECA - GIFs PREMIUM DE EJERCICIOS'
DEST_DIR = r'C:\Users\ADMIN\Desktop\gif exercises\BIBLIOTECA DE EJERCICIOS\No_Equipment_Premium'

# Create destination directory if it doesn't exist
os.makedirs(DEST_DIR, exist_ok=True)

# Define the labels we want the model to choose between
LABELS = [
    'a person doing a bodyweight exercise without any equipment',
    'a person exercising using dumbbells or weights',
    'a person exercising using a barbell',
    'a person exercising using a machine or cable',
    'a person exercising using a resistance band',
    'a person exercising using a kettlebell',
    'a person exercising using a bench or box',
    'a person exercising using an ab wheel'
]

def extract_middle_frame(video_path):
    '''Extracts a single frame from the middle of the video using OpenCV.'''
    try:
        cap = cv2.VideoCapture(video_path)
        if not cap.isOpened():
            return None
        
        total_frames = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
        if total_frames == 0:
            cap.release()
            return None
            
        middle_frame_idx = total_frames // 2
        cap.set(cv2.CAP_PROP_POS_FRAMES, middle_frame_idx)
        ret, frame = cap.read()
        cap.release()
        
        if ret:
            frame_rgb = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
            return Image.fromarray(frame_rgb)
        return None
    except Exception as e:
        print(f'Error extracting frame from {video_path}: {e}', flush=True)
        return None

def process_videos():
    # Only import transformers when we actually run the function, 
    # to avoid crashing immediately if numpy is broken
    from transformers import pipeline
    
    print('Loading AI model (this might take a minute on first run)...', flush=True)
    classifier = pipeline('zero-shot-image-classification', model='openai/clip-vit-base-patch32', device=-1)

    video_files = [f for f in os.listdir(SOURCE_DIR) if f.lower().endswith('.mp4')]
    print(f'Found {len(video_files)} videos to process.', flush=True)
    
    # Load previously processed files to allow resuming
    processed_files = set()
    if os.path.exists(DEST_DIR):
        processed_files = set(os.listdir(DEST_DIR))
        
    for i, filename in enumerate(video_files):
        video_path = os.path.join(SOURCE_DIR, filename)
        
        if filename in processed_files:
            print(f'[{i+1}/{len(video_files)}] {filename} already processed (NO EQUIPMENT). Skipping.', flush=True)
            continue
            
        print(f'[{i+1}/{len(video_files)}] Analyzing {filename}...', end=' ', flush=True)
        
        # 1. Extract frame
        image = extract_middle_frame(video_path)
        if image is None:
            print('Failed to extract frame. Skipping.', flush=True)
            continue
            
        # 2. Classify image
        try:
            results = classifier(image, candidate_labels=LABELS)
            
            top_result = results[0]
            top_label = top_result['label']
            confidence = top_result['score']
            
            is_no_equipment = top_label == 'a person doing a bodyweight exercise without any equipment'
            
            if is_no_equipment:
                print(f'NO EQUIPMENT ({confidence:.1%} confidence)', flush=True)
                dest_path = os.path.join(DEST_DIR, filename)
                shutil.copy2(video_path, dest_path)
            else:
                equip_type = top_label.split('using ')[-1] if 'using' in top_label else 'equipment'
                print(f'Has {equip_type} ({confidence:.1%} confidence)', flush=True)
                
        except Exception as e:
            print(f'Error during classification: {e}', flush=True)

if __name__ == '__main__':
    process_videos()
    print(f'\nDone! Equipment-free videos copied to: {DEST_DIR}', flush=True)
