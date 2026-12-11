// Fichier main.bicep, appel du module
param nom string
param tags object

// Appeler le module du portail
module portail 'modules/portail.bicep' = {
  name: 'portail'
  params: { nom: nom, tags: tags }
}
