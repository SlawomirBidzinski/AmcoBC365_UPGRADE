page 50014 "AMC Forecast Planning Subpage"
{
    ApplicationArea = All;
    Caption = 'Forecast Planning Lines';
    PageType = ListPart;
    SourceTable = "AMC Forecast Planning Line";
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(Filters)
            {
                Caption = 'Filters';
                field(LowItemLevel; LowItemLevel)
                {
                    Caption = 'Show Low Levels';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        FilterLowItems();
                        CurrPage.Update(false);
                    end;
                }
                field(NoZeroForecast; NoZeroForecast)
                {
                    Caption = 'Show No Zero Forecast';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        FilterNoZeroForecast();
                        CurrPage.Update(false);
                    end;
                }
            }
            repeater(General)
            {
                FreezeColumn = "Item Description";
                field("Forecast Code"; Rec."Forecast Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                    Editable = false;
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                    Visible = false;
                    Editable = false;
                }
                field("Week No."; Rec."Week No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Production BOM"; Rec."Production BOM")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("No Print Forecat Item"; Rec."No Print Forecat Item")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Inventory <> M.KJ"; Rec."Inventory <> M.KJ")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Inventory / Location"; Rec."Inventory / Location")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Max Stock Item"; Rec."Max Stock Item")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Pack Unit of Measure"; Rec."Pack Unit of Measure")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Forecast Remarks"; Rec."Forecast Remarks")
                {
                    ApplicationArea = All;
                }
                field("Items on M.GL"; Rec."Items on M.GL")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Reorder Point"; Rec."Reorder Point")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Reorder Policy"; Rec."Reorder Policy")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Reorder Quantity"; Rec."Reorder Quantity")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Production Lot"; Rec."Production Lot")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Production Order Forecast Qty"; Rec."Production Order Forecast Qty")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Production Order Release Qty."; Rec."Production Order Release Qty.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Product Safety Stock"; Rec."Product Safety Stock")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Alergeny; Rec.Alergeny)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Monday; Rec.Monday)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Tuesday; Rec.Tuesday)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Wednesday; Rec.Wednesday)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Thursday; Rec.Thursday)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Friday; Rec.Friday)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Saturday; Rec.Saturday)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Sunday; Rec.Sunday)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Prev. Forecast Qty"; Rec."Prev. Forecast Qty")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Week Forecast Qty"; Rec."Week Forecast Qty")
                {
                    ToolTip = 'Specifies the value of the Ilość Prognozy Tygodniowa field.', Comment = '%';
                    Editable = false;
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
    local procedure FilterLowItems()
    begin
        if LowItemLevel then
            If Rec.FindSet() then
                repeat
                    if Rec."Items on M.GL" < Rec."Reorder Point" then
                        Rec.Mark(True);
                until Rec.Next() = 0;
        Rec.MarkedOnly(LowItemLevel);
    end;

    local procedure FilterNoZeroForecast()
    begin
        if NoZeroForecast then
            Rec.SetFilter("Week Forecast Qty", '<>0')
        else
            Rec.SetRange("Week Forecast Qty");
    end;

    var
        NoZeroForecast, LowItemLevel : Boolean;
}
