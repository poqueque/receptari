const {onDocumentCreated} = require("firebase-functions/v2/firestore");
const {initializeApp} = require("firebase-admin/app");
const {getMessaging} = require("firebase-admin/messaging");

initializeApp();

exports.notifyNewRecipe = onDocumentCreated(
    {document: "recipes/{recipeId}", region: "europe-southwest1"},
    async (event) => {
      const recipe = event.data.data();
      await getMessaging().send({
        topic: "new_recipe_messages",
        notification: {title: "Nova recepta", body: recipe.title},
        data: {recipeId: event.params.recipeId},
      });
    },
);
