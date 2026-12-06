const { AiJewelryComponent, AiGeneratedResult } = require('../models');
const { Op } = require('sequelize');
const { InferenceClient } = require('@huggingface/inference');
const fs = require('fs');
const path = require('path');
const { GoogleGenAI } = require('@google/genai');

const getComponentsByStep = async (step, requirementName) => {
    const whereClause = { 
        step: parseInt(step) 
    };
    if (requirementName) {
        whereClause[Op.or] = [
            { requirement: requirementName },
            { requirement: null }
        ];
    }else if (parseInt(step) > 1) {
        // If it's step 2+ and no requirement is sent, it might be an error 
        // or we only want universal items.
        whereClause.requirement = null;
    }
    
    return await AiJewelryComponent.findAll({
        where: whereClause,
        order: [['name', 'ASC']]
    });
};

// Builds a detailed AI image generation prompt based on selected jewelry components
// const buildPromptFromSelections = async (selectionIds, length =null, spacerInterval = null) => {
//     // Ensure IDs match the DB column type (integers)
//     const cleanIds = (Array.isArray(selectionIds) ? selectionIds : [])
//         .map(id => Number(id))
//         .filter(id => !Number.isNaN(id));
//     // Fetch all selected jewelry components from database
//     const components = await AiJewelryComponent.findAll({
//         where: { component_id: cleanIds },
//         order: [['step', 'ASC']]
//     });

//     // Identify core jewelry structure based on predefined design steps
//     const jewelryType = components.find(c => c.step === 1)?.name || 'jewelry';
//     const mainMaterial = components.find(c => c.step === 2)?.name || '';
//     const variantComponent = components.find(c => c.step === 3);
//     const spacerComponent = components.find(c => c.step === 5);
//     const colorValue = (variantComponent?.prompt_fragment || variantComponent?.name || '').toLowerCase();
//     const materialDisplay = colorValue.includes(mainMaterial.toLowerCase()) ? '' : mainMaterial;
//     let spacerDescription = '';
//     if (spacerComponent &&spacerComponent.name !== 'No Spacer'){
//         const interval = Number(spacerInterval);
//         if (!Number.isInteger(interval) || interval < 1 || interval > 20) {
//             throw new Error("Invalid spacer interval"); 
//         }

//         spacerDescription =
//             `${spacerComponent.prompt_fragment}, placed evenly after every ${spacerInterval} beads`;
//     }

//     const otherDetails = [
//         ...components
//             .filter(c => [4,6,7].includes(c.step))
//             .map(c => {
//                 if (c.name === 'No Pendant') return null;
//                 return c.prompt_fragment || c.name;
//             }),
//         spacerDescription
//     ]
//     .filter(Boolean)
//     .join(', ');

//     const lengthContext = length ? `${length} inch length` : '';
//     const materialMapping = ['Pearl', 'Crystal', 'Stone', 'Beaded'];

   
//     let pieceDescription = "";
//     if (materialMapping.includes(mainMaterial)) {
//         pieceDescription = ` ${colorValue} ${mainMaterial}, where every single bead is a consistent ${colorValue} hue`;
//     }

//     const materialPhrase = pieceDescription ? `made of ${pieceDescription}` : '';
//     const detailsPhrase = otherDetails ? `It features ${otherDetails}.` : '';
//     const lengthPhrase = length ? `Length is ${length} inches.` : '';
//     // Final AI image prompt combining all attributes into a photography-style description
//     const masterPrompt = `
//     A macro studio product photograph of a luxury handcrafted ${jewelryType} ${materialPhrase} with consistent high-end craftsmanship and symmetrical arrangement.
//     ${detailsPhrase} ${lengthPhrase}
//     If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow.
//     Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style.
//     Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.
//     `
//     .replace(/\s+/g, ' ')
//     .trim();

//     return masterPrompt;
// };
const buildPromptFromSelections = async (selectionIds, length = null, spacerInterval = null) => {
    const cleanIds = (Array.isArray(selectionIds) ? selectionIds : [])
        .map(id => Number(id))
        .filter(id => !Number.isNaN(id));

    const components = await AiJewelryComponent.findAll({
        where: {
            component_id: {
                [Op.in]: cleanIds
            }
        },
        order: [['step', 'ASC']]
    });

    console.log("Matched Components:", components.map(c => ({
        id: c.component_id,
        step: c.step,
        name: c.name,
        fragment: c.prompt_fragment
    })));

    const getText = (comp) => (comp?.prompt_fragment?.trim() || comp?.name?.trim() || '');

    const jewelryType = components.find(c => c.step === 1)?.name || 'jewelry';
    const mainMaterial = components.find(c => c.step === 2)?.name || '';
    const variantComponent = components.find(c => c.step === 3);
    const spacerComponent = components.find(c => c.step === 5);

    const colorValue = getText(variantComponent).toLowerCase();

    let spacerDescription = '';
    if (spacerComponent && spacerComponent.name !== 'No Spacer') {
        const interval = Number(spacerInterval);
        if (!Number.isInteger(interval) || interval < 1 || interval > 20) {
            throw new Error("Invalid spacer interval");
        }
        spacerDescription = `${getText(spacerComponent)}, placed evenly after every ${spacerInterval} beads`;
    }

    const otherDetails = [
        ...components
            .filter(c => [4, 6, 7].includes(c.step))
            .map(c => {
                if (c.name === 'No Pendant') return null;
                return getText(c);
            }),
        spacerDescription
    ]
    .filter(Boolean)
    .join(', ');

    let pieceDescription = '';
    if (mainMaterial && colorValue) {
        pieceDescription = `made of ${colorValue} ${mainMaterial}, where every single bead is a consistent ${colorValue} hue`;
    } else if (mainMaterial) {
        pieceDescription = `made of ${mainMaterial}`;
    } else if (colorValue) {
        pieceDescription = `in a ${colorValue} finish`;
    }

    const detailsSentence = otherDetails ? `It features ${otherDetails}.` : '';
    const lengthSentence = length ? `Length is ${length} inches.` : '';

    const masterPrompt = `
    A macro studio product photograph of a luxury handcrafted ${jewelryType} ${pieceDescription} with consistent high-end craftsmanship and symmetrical arrangement.
    ${detailsSentence} ${lengthSentence}
    If a pendant is present, it is the focal point of the design and is centered naturally within the necklace flow.
    Soft diffused studio lighting, ultra realistic product photography, sharp focus, 8k detail, professional jewelry catalog style.
    Clean white neutral studio background. Minimalist composition. No text, no watermark, no logos, no branding, no letters, no signatures.
    `
    .replace(/\s+/g, ' ')
    .trim();

    return masterPrompt;
};

const getLengthConstraints = (baseType, necklaceStyleName = null) => {
    if (baseType === 'Bracelet') {
        return { default: 6, min: 5, max: 9, unit: 'inch' };
    }

    const necklaceMap = {
        'Choker': { default: 14, min: 13, max: 16 },
        'Princess': { default: 18, min: 17, max: 20 },
        'Matinee': { default: 22, min: 20, max: 24 }
    };

    return necklaceMap[necklaceStyleName] || { default: 18, min: 16, max: 24, unit: 'inch' };
};

// Generates an AI jewelry image from selected components and stores the result (via Hugging Face)
const generateJewelryImage = async ({
    selectionIds,
    length,
    spacerInterval,
    userId
}) => {
    // Build a structured AI prompt from selected jewelry components
    const prompt = await buildPromptFromSelections(
        selectionIds,
        length,
        spacerInterval
    );
    console.log("Generated Prompt:", prompt);

    // Swap active provider here (each returns { buffer, ext }):
    const { buffer: imageBuffer, ext } = await generateWithCloudflare(prompt);
    // const { buffer: imageBuffer, ext } = await generateWithHuggingFace(prompt);
    // const { buffer: imageBuffer, ext } = await generateWithGemini(prompt);

    // Generate unique filename using timestamp
    const filename = `ai_${Date.now()}.${ext}`;
    const uploadDir = path.join(
        __dirname,
        '../uploads/ai_generated'
    );

    if (!fs.existsSync(uploadDir)) {
        fs.mkdirSync(uploadDir, {
            recursive: true
        });
    }

    // Save generated image to filesystem
    fs.writeFileSync(
        path.join(uploadDir, filename),
        imageBuffer
    );

    const publicUrl = `/uploads/ai_generated/${filename}`;

    // Store generation result in database for history/tracking
    const newResult = await AiGeneratedResult.create({
        full_prompt: prompt,
        image_url: publicUrl,
        selections: selectionIds,
        total_price: 0.00,
        user_id: userId
    });

    return {
        success: true,
        imageUrl: publicUrl,
        resultId: newResult.result_id
    };
};

// Generate image with Hugging Face
const generateWithHuggingFace = async (prompt) => {
    const client = new InferenceClient(
        process.env.HF_TOKEN.trim()
    );

    const imageBlob = await client.textToImage({
        model: 'black-forest-labs/FLUX.1-schnell',
        // model: 'stabilityai/stable-diffusion-3.5-large-large',
        inputs: prompt,
        parameters: {
            num_inference_steps: 4
        }
    });

    const arrayBuffer = await imageBlob.arrayBuffer();
    return {
        buffer: Buffer.from(arrayBuffer),
        ext: 'png'
    };
};

//generate image with Gemini
const generateWithGemini = async (prompt) => {
    const ai = new GoogleGenAI({
        apiKey: process.env.GEMINI_API_KEY
    });

    const response = await ai.models.generateContent({
        model: 'gemini-2.5-flash-image',
        contents: prompt,
        config: {
            responseModalities: ['IMAGE']
        }
    });

    const imagePart = response.candidates?.[0]?.content?.parts?.find(
        part => part.inlineData
    );

    if (!imagePart) {
        throw new Error('No image returned from Gemini');
    }

    return {
        buffer: Buffer.from(imagePart.inlineData.data, 'base64'),
        ext: 'png'
    };
};

//generate using Cloudflare Workers AI
const generateWithCloudflare = async (prompt) => {
    const accountId = process.env.CLOUDFLARE_ACCOUNT_ID;
    const apiToken = process.env.CLOUDFLARE_API_TOKEN;

    const response = await fetch(
        `https://api.cloudflare.com/client/v4/accounts/${accountId}/ai/run/@cf/black-forest-labs/flux-1-schnell`,
        {
            method: 'POST',
            headers: {
                'Authorization': `Bearer ${apiToken}`,
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                prompt,
                steps: 4
            })
        }
    );

    if (!response.ok) {
        const errText = await response.text();
        throw new Error(`Cloudflare AI error (${response.status}): ${errText}`);
    }

    const data = await response.json();
    if (!data?.result?.image) {
        throw new Error('No image returned from Cloudflare AI');
    }
    // Cloudflare returns Base64 JPEG in data.result.image
    return {
        buffer: Buffer.from(data.result.image, 'base64'),
        ext: 'jpg'
    };
};

//admin
const getAllComponents = async () => {
    return await AiJewelryComponent.findAll({
        order: [
            ['step', 'ASC'],
            ['name', 'ASC']
        ]
    });
};
const getAllRequirements = async () => {
    const requirements = await AiJewelryComponent.findAll({
        attributes: ['requirement'],
        where: {
            requirement: {
                [Op.ne]: null
            }
        },
        group: ['requirement'],
        order: [['requirement', 'ASC']]
    });

    return requirements.map(r => r.requirement);
};

const updateComponent = async (componentId, data) => {
    const component = await AiJewelryComponent.findByPk(componentId);

    if (!component) {
        throw new Error('Component not found');
    }

    await component.update({
        name: data.name,
        step: data.step,
        category: data.category,
        requirement: data.requirement || null,
        prompt_fragment: data.prompt_fragment,
        image_preview: data.image_preview || component.image_preview
    });

    return component;
};

const createComponent = async (data) => {
    return await AiJewelryComponent.create({
        name: data.name,
        step: data.step,
        category: data.category,
        requirement: data.requirement || null,
        prompt_fragment: data.prompt_fragment,
        image_preview: data.image_preview || null
    });
};

const deleteComponent = async (componentId) => {
    const component = await AiJewelryComponent.findByPk(componentId);
    if (!component) {
        throw new Error('Component not found');
    }
    await component.destroy();
};

module.exports = {
    getComponentsByStep,
    buildPromptFromSelections,
    getLengthConstraints,
    generateJewelryImage,
    getAllComponents,
    getAllRequirements,
    updateComponent,
    createComponent,
    deleteComponent
};