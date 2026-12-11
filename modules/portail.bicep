// Fichier modules/portail.bicep, module réutilisable
@allowed(['S1'])
param sku string = 'S1'
param nom string
param tags object

// Créer le plan Standard, premier niveau doté d'emplacements
resource plan 'Microsoft.Web/serverfarms@2024-11-01' = {
  name: 'asp-${nom}'
  location: 'francecentral'
  tags: tags
  sku: { name: sku }
}

// Créer l'application et son emplacement de préproduction
resource app 'Microsoft.Web/sites@2024-11-01' = {
  name: nom
  location: 'francecentral'
  tags: tags
  identity: { type: 'SystemAssigned' }
  properties: { serverFarmId: plan.id, httpsOnly: true }
}
resource staging 'Microsoft.Web/sites/slots@2024-11-01' = {
  parent: app
  name: 'staging'
  location: 'francecentral'
  tags: tags
  identity: { type: 'SystemAssigned' }
  properties: { serverFarmId: plan.id, httpsOnly: true }
}

// Garder ce paramètre attaché à son emplacement
resource collants 'Microsoft.Web/sites/config@2022-09-01' = {
  parent: app
  name: 'slotConfigNames'
  properties: { appSettingNames: ['ASPNETCORE_ENVIRONMENT'] }
}
