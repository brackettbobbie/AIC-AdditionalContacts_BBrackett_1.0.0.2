table 50106 "Contact Type"
{
    DataClassification = CustomerContent;
    LookupPageId = "Contact Types";

    fields
    {
        field(1; "Code"; Code[20])
        {
        }
        field(2; Description; Text[50])
        {
        }
        field(3; "System Type"; Boolean)
        {
            InitValue = false;
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
