codeunit 50103 "Contact Type Management"
{
    procedure InitializeContactTypes()
    var
        ContactType: Record "Contact Type";
    begin
        if not ContactType.IsEmpty then exit;
        InsertContactType('PRIMARY', 'Primary Contact', true);
        InsertContactType('QUALITYCTRL', 'Quality Control', true);
    end;
    local procedure InsertContactType(Code: Code[20]; Description: Text[50]; SystemType: Boolean)
    var
        ContactType: Record "Contact Type";
    begin
        ContactType.Init();
        ContactType.Validate(Code, Code);
        ContactType.Validate(Description, Description);
        ContactType.Validate("System Type", SystemType);
        ContactType.Insert();
    end;
}
