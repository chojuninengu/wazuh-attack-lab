rule EICAR_Test_File
{
    meta:
        description = "Standard EICAR anti-virus test file (benign)"
        author = "wazuh-attack-lab"
    strings:
        $eicar = "X5O!P%@AP[4\\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"
    condition:
        $eicar
}
