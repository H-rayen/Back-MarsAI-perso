/**
 * Configuration de l'Upload via Multer et Scaleway S3
 * --------------------------------------------------
 * Ce middleware intercepte les fichiers envoyés par le formulaire,
 * les renomme et les envoie directement vers un bucket S3.
 */

const multer = require('multer');
const { v2: cloudinary } = require('cloudinary');
const { CloudinaryStorage } = require('multer-storage-cloudinary');


// Initialisation du client cloudinary
// Configuration de l'accès au stockage avec les variables d'environnement
const storage = new CloudinaryStorage({
  cloudinary: cloudinary,
  params: async (req, file) => {
    // Récupère le dossier cible ou utilise un dossier par défaut
    const folderPath = process.env.CLOUDINARY_FOLDER || 'grp_default';

    // Détection dynamique du type de média pour que Cloudinary accepte à la fois les vidéos et les images
    const isVideo = file.mimetype.startsWith('video');

    // Génère un nom unique (sans l'extension, Cloudinary la gère automatiquement)
    const publicId = Date.now() + '_' + file.originalname.split('.')[0].replace(/\s+/g, '_');

    return {
      folder: folderPath,
      public_id: publicId,
      // 'auto' est indispensable pour envoyer à la fois des images (png, jpg...) et des vidéos (mp4, mov...)
      resource_type: 'auto', 
      // Équivalent du 'public-read' de S3 : le fichier est accessible via son URL
      access_mode: 'public', 
    };
  },
});

// Configuration du stockage Multer-S3
const upload = multer({
  storage: storage,
    
   
  // Limites de sécurité
  limits: { 
    // Limite fixée à 300 Mo (300 * 1024 * 1024 octets)
    // Au dessus, Multer renverra une erreur "File too large"
    fileSize: 300 * 1024 * 1024 
  } 
});

module.exports = upload;