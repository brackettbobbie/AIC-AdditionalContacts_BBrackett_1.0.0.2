page 50112 "Additional Contacts"
{
    PageType = List;
    SourceTable = "Additional Contact";
    Caption = 'Additional Contacts';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Contact Type Code"; Rec."Contact Type Code")
                {
                    ApplicationArea = All;
                }
                field("Contact Name"; Rec."Contact Name")
                {
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Navigation)
        {
            action(ManageContactTypes)
            {
                ApplicationArea = All;
                Caption = 'Manage Contact Types';
                Image = ListPage;
                RunObject = Page "Contact Types";
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Source Type":=Rec.GetRangeMin("Source Type");
        Rec."Source No.":=Rec.GetFilter("Source No.");
    end;
}
