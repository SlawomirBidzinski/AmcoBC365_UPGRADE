page 50015 "AMC Parameters"
{
    ApplicationArea = All;
    Caption = 'Parameters';
    PageType = List;
    SourceTable = "AMC Parameter";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Code; Rec.Code)
                {
                }
                field("Text 1"; Rec."Text 1")
                {
                }
                field("Text 2"; Rec."Text 2")
                {
                }
            }
        }
    }
}
