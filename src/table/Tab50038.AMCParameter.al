table 50038 "AMC Parameter"
{
    DataClassification = CustomerContent;
    LookupPageId = "AMC Parameters";
    DrillDownPageId = "AMC Parameters";

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(5; "Text 1"; Text[500])
        {
            Caption = 'Text 1';
        }
        field(9; "Text 2"; Text[250])
        {
            Caption = 'Text 2';
        }
    }

    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}

