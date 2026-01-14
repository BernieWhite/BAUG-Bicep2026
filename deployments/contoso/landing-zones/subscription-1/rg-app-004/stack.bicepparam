// Deploying using stacks.

var subscriptionId = readEnvVar('AZURE_SUBSCRIPTION_ID')
var resourceGroup = readEnvVar('AZURE_RESOURCE_GROUP')
var env = readEnvVar('DEPLOY_ENVIRONMENT')

using 'main.bicep' with {
  mode: 'stack'
  scope: '/subscriptions/${subscriptionId}/resourceGroups/${resourceGroup}'
  actionOnUnmanage: {
    resources: 'delete'
  }
  denySettings: {
    mode: 'denyDelete'
  }
}

param environment = env
param name = 'baugapp'
