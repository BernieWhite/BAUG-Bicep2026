// Custom import/ export examples.

import { storageAccountName } from '../modules/func.bicep'

module storage 'br/public:avm/res/storage/storage-account:0.31.0' = {
  params: {
    name: storageAccountName(subscription().subscriptionId, resourceGroup().name, 'dev', 1)
  }
}
