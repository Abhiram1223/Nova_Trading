tableextension 50401 "Sales & Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50402; "Nova Deal No."; Code[20])
        {
            Caption = 'NOVA Deal No. ';
            DataClassification = CustomerContent;

        }

        field(50403; "NOVA RFQ No."; Code[20])
        {
            Caption = 'NOVA RFQ No.';
            DataClassification = CustomerContent;

        }
        field(50404; "NOVA Supplier Quote No."; Code[20])
        {
            Caption = 'NOVA Supplier Quote No.';
            DataClassification = CustomerContent;

        }
        field(50405; "NOVA Claim No."; Code[20])
        {
            Caption = 'NOVA Claim No.';
            DataClassification = CustomerContent;

        }
        field(50406; "NOVA Pricing Snapshot"; Code[20])
        {
            Caption = 'NOVA Pricing Snapshot No.';
            TableRelation = "No. Series";
        }
        field(50407; "NOVA Shipping Control No."; Code[20])
        {
            Caption = 'NOVA Shipping Control No.';
            TableRelation = "No. Series";
        }

        field(50408; "NOVA Commission No."; Code[20])
        {
            Caption = 'NOVA Commission Entry No.';
            TableRelation = "No. Series";
        }
    }
}
