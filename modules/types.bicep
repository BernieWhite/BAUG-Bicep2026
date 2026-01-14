// Define custom types that will be reused in other modules.

@export()
type assignmentType = {
  @sys.minLength(36)
  @sys.maxLength(36)
  @description('The GUID of the principal to assign.')
  principalId: string

  @description('A description for the assignment.')
  description: string?

  @description('The type of principal.')
  principalType: 'ServicePrincipal' | 'Group' | 'User' | 'ForeignGroup' | 'Device'

  @description('''
  The a name or GUID for the role to assign. Common role assignments include:
  
  - `Owner`
  - `Contributor`
  - `Reader`
  - `User Access Administrator`
  - `Storage Account Contributor`
  - `Storage Account Key Operator Service Role`
  - `Storage Blob Data Contributor`
  - `Storage Blob Data Owner`
  - `Storage Blob Data Reader`
  - `Storage File Data SMB Share Contributor`
  - `Storage File Data SMB Share Elevated Contributor`
  - `Storage File Data SMB Share Reader`

  ''')
  role: string
}
