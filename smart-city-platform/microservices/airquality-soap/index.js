const soap = require('soap');
const express = require('express');
const fs = require('fs');

const app = express();
const port = 3002;

// Fonction utilitaire (Logique métier)
function calculateAQI(city) {
    city = city || "";
    let baseAQI = 50;

    // 1. VILLES POLLUÉES
    if (["El Kabaria", "Djebel Jelloud", "Bab Souika", "Sidi Hassine", "Tunis Centre"].includes(city)) {
        baseAQI = 145; 
    }
    // 2. VILLES PROPRES
    else if (["Carthage", "La Marsa", "Sidi Bou Said", "Le Kram"].includes(city)) {
        baseAQI = 30;
    }
    // 3. LE RESTE
    else {
        baseAQI = 75;
    }

    const finalAQI = baseAQI + Math.floor(Math.random() * 20) - 10;

    let statusText = "Bon (Pur)";
    if (finalAQI > 50) statusText = "Modéré";
    if (finalAQI > 100) statusText = "Mauvais (Pollué)";
    if (finalAQI > 150) statusText = "Dangereux";

    return { aqi: finalAQI, status: statusText };
}

const serviceObject = {
  AirQualityService: {
    AirQualityPort: {
      
      GetAQI: function(args) {
        console.log(` [SOAP] GetAQI appelé pour : ${args.city}`);
        const result = calculateAQI(args.city);
        return result;
      },

      CompareAQI: function(args) {
        console.log("============================================");
        console.log(" [SOAP] CompareAQI appelé !");
        console.log(" Args reçus :", JSON.stringify(args));

        try {
            // Vérification des arguments
            if (!args || !args.city1 || !args.city2) {
                console.error(" [SOAP] Erreur : Villes manquantes dans la requête");
                throw new Error("Les paramètres city1 et city2 sont requis");
            }

            const data1 = calculateAQI(args.city1);
            const data2 = calculateAQI(args.city2);
            
            console.log(` Calcul 1 (${args.city1}): ${data1.aqi}`);
            console.log(` Calcul 2 (${args.city2}): ${data2.aqi}`);

            const comparisonResult = {
                city1: { name: args.city1, ...data1 },
                city2: { name: args.city2, ...data2 },
                winner: data1.aqi < data2.aqi ? args.city1 : args.city2,
                diff: Math.abs(data1.aqi - data2.aqi)
            };

            const jsonResponse = JSON.stringify(comparisonResult);
            console.log(" Réponse renvoyée :", jsonResponse);

            return {
                result: jsonResponse
            };

        } catch (error) {
            console.error(" [SOAP] ERREUR INTERNE :", error.message);
            // On renvoie une erreur SOAP propre
            throw {
                Fault: {
                    Code: { Value: "Soap:Server", Subcode: { Value: "rpc:BadArguments" } },
                    Reason: { Text: "Processing Error: " + error.message }
                }
            };
        }
      }
    }
  }
};

try {
    const xml = fs.readFileSync('service.wsdl', 'utf8');
    app.listen(port, function() {
        console.log(` AirQuality Service (SOAP) en écoute sur le port ${port}`);
        soap.listen(app, '/wsdl', serviceObject, xml, function(){
            console.log(' Serveur SOAP initialisé avec succès.');
        });
    });
} catch (e) {
    console.error(" ERREUR FATALE au démarrage du SOAP :", e);
}
//http://localhost:3002/wsdl?wsdl