const Mailjet = require('node-mailjet');

// Utilisation de Mailjet.apiConnect ou Mailjet.connect selon l'export CommonJS
const mailjet = Mailjet.apiConnect 
  ? Mailjet.apiConnect(process.env.MAILJET_API_KEY, process.env.MAILJET_SECRET_KEY)
  : new Mailjet.Client({
      apiKey: process.env.MAILJET_API_KEY,
      apiSecret: process.env.MAILJET_SECRET_KEY,
    });

module.exports = mailjet;
