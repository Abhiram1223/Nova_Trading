table 50005 "NOVA Pricing Snapshot"
{
    Caption = 'NOVA Pricing Snapshot';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Snapshot No."; Code[20])
        {
            Caption = 'Snapshot No.';
        }

        field(2; "Deal ID"; Code[20])
        {
            Caption = 'Deal ID';
            TableRelation = "NOVA Deal Header"."Deal ID";
            ValidateTableRelation = true;
        }

        field(3; "Snapshot Date"; Date)
        {
            Caption = 'Snapshot Date';
        }

        field(4; "Supplier Unit Cost"; Decimal)
        {
            Caption = 'Supplier Unit Cost';
        }

        field(5; "Total Logistics Cost"; Decimal)
        {
            Caption = 'Total Logistics Cost';
        }

        field(6; "Markup %"; Integer)
        {
            Caption = 'Markup %';
            trigger OnValidate()
            begin
                if ("Markup %" < 0) or ("Markup %" > 100) then
                    Error('Markup % must be between 0 and 100');

            end;
        }

        field(7; "Payment-term Interest %"; Integer)
        {
            Caption = 'Payment-term Interest %';
            trigger OnValidate()
            begin
                if ("Payment-term Interest %" < 0) or ("Payment-term Interest %" > 100) then
                    Error('Payment-term Interest % must be between 0 and 100');

            end;
        }

        field(8; "Misc Cost"; Decimal)
        {
            Caption = 'Misc Cost';
        }

        field(9; "Customer Sales Price"; Decimal)
        {
            Caption = 'Customer Sales Price';
        }

        field(10; "Net Profitability"; Decimal)
        {
            Caption = 'Net Profitability';
        }

        field(11; "Margin %"; Decimal)
        {
            Caption = 'Margin %';
        }

        field(12; "Approval Status"; Enum "NOVA Approval Status")
        {
            Caption = 'Approval Status';
        }

        field(13; "Approver ID"; Code[50])
        {
            TableRelation = User."User Name";

        }

        // Added for No Series
        field(14; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(15; "Supplier Curr. Code"; Code[10])
        {
            Caption = 'Supplier Currency';
            TableRelation = Currency;
        }
        // In Table "NOVA Pricing Snapshot"
        // field(16; "Deal Line No."; Integer)
        // {
        //     Caption = 'Deal Line No.';
        //     // This creates a filtered lookup: only show lines belonging to THIS Deal ID
        //     TableRelation = "NOVA Deal Line"."Line No." where("Deal ID" = field("Deal ID"));
        // }
        // field(17; "Item Description"; Integer)
        // {
        //     Caption = 'Prdocut';
        //     // This creates a filtered lookup: only show lines belonging to THIS Deal ID
        //     TableRelation = "NOVA Deal Line"."Line No." where("Deal ID" = field("Deal ID"));
        // }

        field(16; "Product Code"; Code[20])
        {
            Caption = 'Product Code';
            TableRelation = Item."No.";
            ValidateTableRelation = false;
        }

        field(17; "Product Description"; Text[100])
        {
            Caption = 'Product Description';
        }

    }

    keys
    {
        key(PK; "Snapshot No.")
        {
            Clustered = true;
        }

        key(Deal; "Deal ID") { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Snapshot No.", "Deal ID")
        {
        }
    }

    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeries: Codeunit "No. Series";


    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";
        LastNOVAPricingSnapshot: Code[20];
    begin

        if "Snapshot No." = '' then begin

            SalesSetup.Get();

            "No. Series" := SalesSetup."NOVA Pricing Snapshot";

            "Snapshot No." :=
                NoSeries.GetNextNo("No. Series", Today());

        end;
        DefaultValues();



    end;

    local procedure DefaultValues()
    begin
        if "Snapshot Date" = 0D then
            "Snapshot Date" := Today();

        if Rec."Approval Status" = Rec."Approval Status"::Approved then begin
            if Rec."Approver ID" = '' then
                Rec."Approver ID" := UserId;
        end;
    end;
    // Inside Table "NOVA Pricing Snapshot"
    procedure CalculateSalesPrice()
    var
        BaseCost: Decimal;
        AfterMarkup: Decimal;
    begin
        // Step 1: Sum raw costs
        BaseCost := "Supplier Unit Cost" + "Total Logistics Cost" + "Misc Cost";

        // Step 2: Apply Markup %
        AfterMarkup := BaseCost * (1 + "Markup %" / 100);

        // Step 3: Apply Payment Interest and save to Customer Sales Price
        "Customer Sales Price" := AfterMarkup * (1 + "Payment-term Interest %" / 100);
    end;



}
