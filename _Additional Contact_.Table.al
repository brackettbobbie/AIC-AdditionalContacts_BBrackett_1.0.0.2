table 50102 "Additional Contact"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Source Type"; Option)
        {
            OptionMembers = Customer, Vendor;
        }
        field(3; "Source No."; Code[20])
        {
            TableRelation = if("Source Type"=const(Customer))Customer
            else if("Source Type"=const(Vendor))Vendor;
        }
        field(4; "Contact Type Code"; Code[20])
        {
            TableRelation = "Contact Type";
        }
        field(5; "Contact Name"; Text[100])
        {
        }
        field(6; "E-Mail"; Text[80])
        {
        }
        field(7; "Phone No."; Text[30])
        {
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(SK; "Source Type", "Source No.", "Contact Type Code")
        {
        }
    }
}
