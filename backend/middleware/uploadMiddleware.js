const multer = require('multer');
const path = require('path');

// Use memory storage so files can be uploaded directly to Cloudflare R2
const storage = multer.memoryStorage();

// Setup upload parameters and file type filters
const upload = multer({ 
    storage: storage,
    limits: { fileSize: 1024 * 1024 * 5 }, // 5MB Limit
    fileFilter: (req, file, cb) => {
        const filetypes = /jpeg|jpg|png/;
        const extname = filetypes.test(path.extname(file.originalname).toLowerCase());
        const mimetype = filetypes.test(file.mimetype);

        if (mimetype && extname) {
            return cb(null, true);
        } else {
            cb(new Error('Only images (.jpg, .jpeg, .png) are allowed!'));
        }
    }
});

module.exports = upload;