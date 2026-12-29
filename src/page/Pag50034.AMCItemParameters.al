page 50034 "AMC Item Parameters"
{
    ApplicationArea = All;
    Caption = 'Item Parameters';
    PageType = ListPart;
    SourceTable = "AMC Item Parameter";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Dimension Code"; Rec."Parameter Code")
                {
                    ToolTip = 'Specifies the value of the Dimension Code field.';
                }
                field("Language ID"; Rec."Language ID")
                {
                    ApplicationArea = All;
                }
                field("Language Name"; Rec."Language Name")
                {
                    ApplicationArea = All;
                }
                field("Dimension Text 1"; Rec."Text 1")
                {
                    ToolTip = 'Specifies the value of the Dimension Text 1 field.';
                }
                field("Dimension Text 2"; Rec."Text 2")
                {
                    ToolTip = 'Specifies the value of the Dimension Text 2 field.';
                }
            }
        }
    }
}
