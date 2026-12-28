page 50015 "AMC Dimension Value Transl."
{
    ApplicationArea = All;
    Caption = 'AMC Dimension Value Transl.';
    PageType = List;
    SourceTable = "AMC Dimension Value Transl.";
    UsageCategory = Administration;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Dimension Code"; Rec."Dimension Code")
                {
                    ToolTip = 'Specifies the value of the Dimension Code field.', Comment = '%';
                }
                field("Dimension Value Code"; Rec."Dimension Value Code")
                {
                    ToolTip = 'Specifies the value of the Dimension Value Code field.', Comment = '%';
                }
                field("Language ID"; Rec."Language ID")
                {
                    ToolTip = 'Specifies the value of the Language ID field.', Comment = '%';
                }
                field("Language Name"; Rec."Language Name")
                {
                    ToolTip = 'Specifies the value of the Language Name field.', Comment = '%';
                }
                field("Printer Text 1"; Rec."Printer Text 1")
                {
                    ToolTip = 'Specifies the value of the Printer Text field.', Comment = '%';
                }
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies the value of the Type field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field("Printer Text 2"; Rec."Printer Text 2")
                {
                    ToolTip = 'Specifies the value of the Tekst dla drukarki 2 field.', Comment = '%';
                }
            }
        }
    }
}
