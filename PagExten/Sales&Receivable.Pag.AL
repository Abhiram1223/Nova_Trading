pageextension 50501 "Sales & Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast("Number Series")
        {


            field("Nova Deal No."; Rec."NOVA Deal No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number series for NOVA Deal ID.';
                TableRelation = "No. Series";
            }

            field("Nova RFQ No."; Rec."NOVA RFQ No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number series for NOVA RFQ.';
                TableRelation = "No. Series";
            }
            field("Nova Supplier Quote No."; Rec."NOVA Supplier Quote No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number series for NOVA RFQ.';
                TableRelation = "No. Series";
            }
            field("Nova Claim No."; Rec."NOVA Claim No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number series for NOVA RFQ.';
                TableRelation = "No. Series";
            }
            field("Nova Pricing Snapshot"; Rec."NOVA Pricing Snapshot")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number series for NOVA Snapshot.';
                TableRelation = "No. Series";
            }
            field("NOVA Shipping Control No."; Rec."NOVA Commission No.")
            {
                ApplicationArea = All;
                TableRelation = "No. Series";
            }


        }




    }
}
