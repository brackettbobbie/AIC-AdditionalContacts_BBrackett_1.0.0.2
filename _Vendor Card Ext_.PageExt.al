pageextension 50139 "Vendor Card Ext" extends "Vendor Card"
{
    layout
    {
        addfirst(factboxes)
        {
            part("Additional Contacts FactBox"; "Additional Contacts FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Source Type"=const(Vendor), "Source No."=field("No.");
            }
        }
    }
    actions
    {
        addlast(navigation)
        {
            action(AdditionalContacts)
            {
                ApplicationArea = All;
                Caption = 'Additional Contacts';
                Image = ContactPerson;
                RunObject = Page "Additional Contacts";
                RunPageLink = "Source Type"=const(Vendor), "Source No."=FIELD("No.");
            }
        }
    }
}
