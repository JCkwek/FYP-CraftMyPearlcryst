const { S3Client, PutObjectCommand, DeleteObjectCommand } = require('@aws-sdk/client-s3');
const path = require('path');

const r2Client = new S3Client({
    region: 'auto',
    endpoint: `https://${process.env.CLOUDFLARE_ACCOUNT_ID}.r2.cloudflarestorage.com`,
    credentials: {
        accessKeyId: process.env.R2_ACCESS_KEY_ID,
        secretAccessKey: process.env.R2_SECRET_ACCESS_KEY,
    },
});

const getPublicBaseUrl = () => (process.env.R2_PUBLIC_URL || '').replace(/\/+$/, '');

// Upload a buffer (from Multer memoryStorage or AI generator) to a folder in R2
const uploadBufferToR2 = async (buffer, { folder = 'uploads', originalName = 'file.jpg', mimeType = 'image/jpeg' }) => {
    const ext = path.extname(originalName) || (mimeType === 'image/png' ? '.png' : '.jpg');
    const key = `${folder}/${Date.now()}_${Math.round(Math.random() * 1e6)}${ext}`;

    await r2Client.send(
        new PutObjectCommand({
            Bucket: process.env.R2_BUCKET_NAME,
            Key: key,
            Body: buffer,
            ContentType: mimeType,
        })
    );

    return `${getPublicBaseUrl()}/${key}`;
};

// Delete an existing R2 image by its public URL (safely ignores legacy /uploads/ paths)
const deleteFromR2 = async (imageUrl) => {
    const baseUrl = getPublicBaseUrl();
    if (!imageUrl || !baseUrl || !imageUrl.startsWith(baseUrl)) return;

    const key = imageUrl.replace(`${baseUrl}/`, '');
    try {
        await r2Client.send(
            new DeleteObjectCommand({
                Bucket: process.env.R2_BUCKET_NAME,
                Key: key,
            })
        );
    } catch (err) {
        console.error('Failed to delete old image from R2:', err.message);
    }
};

module.exports = { uploadBufferToR2, deleteFromR2 };