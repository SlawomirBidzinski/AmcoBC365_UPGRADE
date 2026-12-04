pageextension 50023 "AMC Item List" extends "Item List"
{
    actions
    {
        addlast(Reports)
        {
            action(AMCPrintNiceLabel)
            {
                Caption = 'Print Nice Label';
                ApplicationArea = All;

                trigger OnAction()
                var
                    NiceLabelMgmt: Codeunit "AMC NiceLabel Mgmt.";
                begin
                    Clear(NiceLabelMgmt);
                    NiceLabelMgmt.PrintItemLabel(Rec."No.", 2);
                end;
            }
        }
    }
}