table 50037 "AMC Item Parameter"
{
    DataClassification = CustomerContent;
    Caption = 'Item Parameter';
    LookupPageId = "AMC Item Parameters";
    DrillDownPageId = "AMC Item Parameters";
    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Parameter Code"; Code[20])
        {
            Caption = 'Parameter Code';
            NotBlank = true;
            TableRelation = "AMC Parameter";

            trigger OnValidate()
            var
                Parameter: Record "AMC Parameter";
            begin
                if Parameter.Get("Parameter Code") then begin
                    "Text 1" := Parameter."Text 1";
                    "Text 2" := Parameter."Text 2";
                end;
            end;
        }
        field(4; "Text 1"; Text[500]) { }
        field(5; "Text 2"; Text[250]) { }
        field(6; "Language ID"; Integer)
        {
            Caption = 'Language ID';
            TableRelation = "Windows Language";
            InitValue = 1045; //Polish
        }
        field(7; "Language Name"; Text[80])
        {
            CalcFormula = lookup("Windows Language".Name where("Language ID" = field("Language ID")));
            Caption = 'Language Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Language ID", "Parameter Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

