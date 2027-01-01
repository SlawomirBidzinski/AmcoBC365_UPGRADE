report 50011 "AMC Print Prod. Order Nice Lbl"
{
    Caption = 'Print Prod. Order Nice Lbl';
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem(ProductionOrder; "Production Order")
        {
            DataItemTableView = sorting("No.", Status);
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            var
                NiceLabelMgmt: Codeunit "AMC NiceLabel Mgmt.";
            begin
                Clear(NiceLabelMgmt);
                NiceLabelMgmt.PrintPOLabel(ProductionOrder);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                }
            }
        }
    }
}
