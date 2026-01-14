// Define reusable functions that can be used across modules.

@minValue(0)
@maxValue(999)
type storageAccountNameIndex = int

@export()
func storageAccountName(subscriptionId string, resourceGroup string, env string, index storageAccountNameIndex) string =>
  format(
    'st{prefix}{env}{index}',
    uniqueString(toLower(subscriptionId), toLower(resourceGroup)),
    toLower(env),
    padLeft(index, 3, '0')
  )
