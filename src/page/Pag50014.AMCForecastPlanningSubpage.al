page 50014 "AMC Forecast Planning Subpage"
{
    ApplicationArea = All;
    Caption = 'Forecast Planning Lines';
    PageType = ListPart;
    SourceTable = "AMC Forecast Planning Line";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Forecast Code"; Rec."Forecast Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Week No."; Rec."Week No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                }
                field("Production BOM"; Rec."Production BOM")
                {
                    ApplicationArea = All;
                }
                field("No Print Forecat Item"; Rec."No Print Forecat Item")
                {
                    ApplicationArea = All;
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                }
                field("Inventory <> M.KJ"; Rec."Inventory <> M.KJ")
                {
                    ApplicationArea = All;
                }
                field("Inventory / Location"; Rec."Inventory / Location")
                {
                    ApplicationArea = All;
                }
                field("Max Stock Item"; Rec."Max Stock Item")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Pack Unit of Measure"; Rec."Pack Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field("Forecast Remarks"; Rec."Forecast Remarks")
                {
                    ApplicationArea = All;
                }
                field("Reorder Point"; Rec."Reorder Point")
                {
                    ApplicationArea = All;
                }
                field("Reorder Policy"; Rec."Reorder Policy")
                {
                    ApplicationArea = All;
                }
                field("Reorder Quantity"; Rec."Reorder Quantity")
                {
                    ApplicationArea = All;
                }
                field("Production Lot"; Rec."Production Lot")
                {
                    ApplicationArea = All;
                }
                field("Production Order Forecast Qty"; Rec."Production Order Forecast Qty")
                {
                    ApplicationArea = All;
                }
                field("Production Order Release Qty."; Rec."Production Order Release Qty.")
                {
                    ApplicationArea = All;
                }
                field("Product Safety Stock"; Rec."Product Safety Stock")
                {
                    ApplicationArea = All;
                }
                field(Alergeny; Rec.Alergeny)
                {
                    ApplicationArea = All;
                }
                field(Monday; Rec.Monday)
                {
                    ApplicationArea = All;
                }
                field(Tuesday; Rec.Tuesday)
                {
                    ApplicationArea = All;
                }
                field(Wednesday; Rec.Wednesday)
                {
                    ApplicationArea = All;
                }
                field(Thursday; Rec.Thursday)
                {
                    ApplicationArea = All;
                }
                field(Friday; Rec.Friday)
                {
                    ApplicationArea = All;
                }
                field(Saturday; Rec.Saturday)
                {
                    ApplicationArea = All;
                }
                field(Sunday; Rec.Sunday)
                {
                    ApplicationArea = All;
                }
                field("Prev. Forecast Qty"; Rec."Prev. Forecast Qty")
                {
                    ApplicationArea = All;
                }
                field("Week Forecast Qty"; Rec."Week Forecast Qty")
                {
                    ToolTip = 'Specifies the value of the Ilość Prognozy Tygodniowa field.', Comment = '%';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Print)
            {
                ApplicationArea = All;
                Caption = 'Print';

                trigger OnAction()
                var
                    ForecastPlanningList: Report "AMC Forecast Planning List";
                    Filter_Pn: Text[50];
                    Filter_Wt: Text[50];
                    Filter_Sr: Text[50];
                    Filter_Cz: Text[50];
                    Filter_Pt: Text[50];
                    SetDay: Enum "AMC Day of Week";
                begin
                    Filter_Pn := Rec.GETFILTER(Monday);
                    Filter_Wt := Rec.GETFILTER(Tuesday);
                    Filter_Sr := Rec.GETFILTER(Wednesday);
                    Filter_Cz := Rec.GETFILTER(Thursday);
                    Filter_Pt := Rec.GETFILTER(Friday);

                    IF Filter_Pn <> '' THEN
                        SetDay := SetDay::Pn
                    ELSE
                        IF Filter_Wt <> '' THEN
                            SetDay := SetDay::Wt
                        ELSE
                            IF Filter_Sr <> '' THEN
                                SetDay := SetDay::Sr
                            ELSE
                                IF Filter_Cz <> '' THEN
                                    SetDay := SetDay::Cz
                                ELSE
                                    IF Filter_Pt <> '' THEN
                                        SetDay := SetDay::Pt
                                    ELSE
                                        SetDay := SetDay::" ";

                    ForecastPlanningList.SetInitDate(Rec.Year, Rec."Week No.", SetDay);
                    ForecastPlanningList.RUN();
                end;
            }
        }
    }
}
