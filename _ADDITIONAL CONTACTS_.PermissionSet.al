permissionset 50102 "ADDITIONAL CONTACTS"
{
    Assignable = true;
    Caption = 'Additional Contacts';
    Permissions = table "Additional Contact"=X,
        tabledata "Additional Contact"=RIMD,
        table "Contact Type"=X,
        tabledata "Contact Type"=RIMD,
        page "Additional Contacts"=X,
        page "Contact Types"=X,
        page "Additional Contacts FactBox"=X,
        codeunit "Contact Type Management"=X,
        codeunit "Additional Contacts Install"=X;
}
