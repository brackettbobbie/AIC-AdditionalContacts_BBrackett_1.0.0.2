page 50113 "Contact Types"
{
    PageType = List;
    SourceTable = "Contact Type";
    Caption = 'Contact Types';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
