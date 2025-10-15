pageextension 50138 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addfirst(factboxes)
        {
            part("Additional Contacts FactBox"; "Additional Contacts FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Source Type"=const(Customer), "Source No."=field("No.");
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
                RunPageLink = "Source Type"=const(Customer), "Source No."=FIELD("No.");
            }
        }
    }
}
