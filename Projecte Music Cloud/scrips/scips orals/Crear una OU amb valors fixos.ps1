# Fase 1
# 1 Comande principal
#   New-ADOrganizationalUnit -Name ..... -Path .....
# 2 dades varibles o fixas
#   variables: Name, Path
#   fixes:no hi ha 
# 3 Crear el fitxer de dades
#   name;path
# 4 Posar les dades hem el ordre correcta
#   name;patch
#   musicloud; dc=musiccloud,dc=local
#   usuaris; ou=musicloud,dc=musiccloud,dc=local
# 5 Problemas que pot pasar
#   5.1 Que ja se agui creat la un ou
#   5.2 Que no estigin en el ordre correcta les ou
#   5.3 Que esta mal escrit el path del fitxer de dades
#   5.4 Que la ruta de on es gurda lo que ha fet no sigui correcta
# 6 com feria per soluciona els errors
#   6.1 Que ja se agui creat la un ou = si ja esta pasa de ella
#   6.2 Que no estigin en el ordre correcta les ou = continuar amb la següent
#   6.3 Que esta mal escrit el path = cancel·la
#   6.4 Si esta malament la ruta del fitxer de lo que ha fet = cancela

#Fase 2
$Dades = Import-Csv "fitxer dades ou.csv" -Delimiter ";"
foreach ($ou in $Dades) {
    $nom = $ou.nom
    $Path = $ou.Path
    New-ADOrganizationalUnit -Name $nom -Path $Path
}


