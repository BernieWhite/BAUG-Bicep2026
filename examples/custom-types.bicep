// Custom types example.

module storage '../modules/storage/v1/main.bicep' = {
  params: {
    cors: []
    assignments: [
      {
        principalId: '00000000-0000-0000-0000-000000000000'
        principalType: 'ServicePrincipal'
        role: 'Owner'
      }
    ]
  }
}
