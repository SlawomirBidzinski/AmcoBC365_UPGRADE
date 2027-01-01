report 50012 "AMC Print ILE Nice Lbl"
{
    Caption = 'Print Item Ledg. Entry Nice Lbl';
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem(ItemLedgerEntry; "Item Ledger Entry")
        {
            DataItemTableView = sorting("Entry No.");
            RequestFilterFields = "Entry No.", "Item No.";

            trigger OnAfterGetRecord()
            var
                NiceLabelMgmt: Codeunit "AMC NiceLabel Mgmt.";
            begin
                Clear(NiceLabelMgmt);
                NiceLabelMgmt.PrintILELabel(ItemLedgerEntry);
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
