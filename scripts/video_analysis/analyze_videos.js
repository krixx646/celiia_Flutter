const fs = require('fs');
const path = require('path');
const { GoogleGenAI } = require('@google/genai');

// We'll use the API key from the environment
const ai = new GoogleGenAI({});

const SOURCE_DIR = "C:\\Users\\ADMIN\\Desktop\\gif exercises\\BIBLIOTECA DE EJERCICIOS\\1° BIBLIOTECA - GIFs PREMIUM DE EJERCICIOS";
const NO_EQUIPMENT_DIR = "C:\\Users\\ADMIN\\Desktop\\gif exercises\\BIBLIOTECA DE EJERCICIOS\\No_Equipment_Premium";
const STATE_FILE = path.join(__dirname, 'analysis_state.json');

// Ensure output directory exists
if (!fs.existsSync(NO_EQUIPMENT_DIR)) {
    fs.mkdirSync(NO_EQUIPMENT_DIR, { recursive: true });
}

// Load or initialize state
let state = {};
if (fs.existsSync(STATE_FILE)) {
    state = JSON.parse(fs.readFileSync(STATE_FILE, 'utf8'));
}

async function analyzeVideo(filePath) {
    const fileName = path.basename(filePath);
    
    if (state[fileName]) {
        console.log(`Skipping ${fileName} (already analyzed: ${state[fileName].hasEquipment ? 'Has Equipment' : 'No Equipment'})`);
        return state[fileName];
    }

    console.log(`Uploading ${fileName} for analysis...`);
    
    try {
        // 1. Upload the file
        const uploadResult = await ai.files.upload({
            file: filePath,
            mimeType: 'video/mp4',
        });
        
        console.log(`Uploaded as ${uploadResult.name}. Waiting for processing...`);
        
        // 2. Wait for file to be processed (videos need processing)
        let fileInfo = await ai.files.get({ name: uploadResult.name });
        while (fileInfo.state === 'PROCESSING') {
            await new Promise(resolve => setTimeout(resolve, 3000));
            fileInfo = await ai.files.get({ name: uploadResult.name });
        }
        
        if (fileInfo.state === 'FAILED') {
            throw new Error(`Video processing failed for ${fileName}`);
        }
        
        console.log(`Processing complete. Analyzing with Gemini...`);

        // 3. Analyze with Gemini 1.5 Pro (best for video)
        const prompt = `
        Watch this short exercise video carefully.
        
        Does the person in the video use ANY fitness equipment? 
        
        Equipment includes: dumbbells, barbells, kettlebells, resistance bands, pull-up bars, benches, machines, stability balls, medicine balls, ab wheels, etc.
        
        Things that are NOT considered equipment for this purpose: a standard yoga mat on the floor, normal workout clothes/shoes.
        
        Respond with ONLY a JSON object in this exact format:
        {
            "hasEquipment": true/false,
            "equipmentName": "name of equipment if present, or null",
            "exerciseName": "a short, descriptive name for the exercise (e.g. 'Pushups', 'Dumbbell Curls', 'Jumping Jacks')"
        }
        `;

        const response = await ai.models.generateContent({
            model: 'gemini-2.5-pro',
            contents: [
                uploadResult,
                prompt
            ],
            config: {
                responseMimeType: "application/json",
            }
        });

        const resultText = response.text;
        const result = JSON.parse(resultText);
        
        // 4. Save state
        state[fileName] = {
            hasEquipment: result.hasEquipment,
            equipmentName: result.equipmentName,
            exerciseName: result.exerciseName,
            analyzedAt: new Date().toISOString()
        };
        
        fs.writeFileSync(STATE_FILE, JSON.stringify(state, null, 2));
        
        console.log(`Result for ${fileName}: ${result.hasEquipment ? 'Has Equipment' : 'No Equipment'} - ${result.exerciseName}`);
        
        // 5. Move/Copy if no equipment
        if (!result.hasEquipment) {
            // Clean up the exercise name for a filename
            const cleanName = result.exerciseName.replace(/[^a-z0-9]/gi, '_').toLowerCase();
            const newFileName = `${cleanName}_${fileName}`;
            const destPath = path.join(NO_EQUIPMENT_DIR, newFileName);
            
            console.log(`Copying to ${destPath}`);
            fs.copyFileSync(filePath, destPath);
        }
        
        // 6. Clean up the uploaded file to save space
        await ai.files.delete({ name: uploadResult.name });
        
        return state[fileName];

    } catch (error) {
        console.error(`Error analyzing ${fileName}:`, error);
        return null;
    }
}

async function main() {
    const files = fs.readdirSync(SOURCE_DIR).filter(f => f.endsWith('.mp4'));
    console.log(`Found ${files.length} MP4 files to process.`);
    
    // Process in small batches or sequentially to avoid rate limits
    for (const file of files) {
        const filePath = path.join(SOURCE_DIR, file);
        await analyzeVideo(filePath);
        // Small delay between requests
        await new Promise(resolve => setTimeout(resolve, 2000));
    }
    
    console.log("Analysis complete!");
}

main().catch(console.error);