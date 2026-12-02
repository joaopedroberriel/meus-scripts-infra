# Localiza Unidades Organizacionais (OUs) no AD LOCAL pelo nome (busca parcial) e retorna o caminho completo (DistinguishedName) de cada uma

param(
    [Parameter(Mandatory=$true, HelpMessage="Insira o nome (ou parte do nome) da OU a ser localizada")]
    [string]$Name
)

Get-ADOrganizationalUnit -Filter "Name -like '*$Name*'" |
    Select-Object Name, DistinguishedName