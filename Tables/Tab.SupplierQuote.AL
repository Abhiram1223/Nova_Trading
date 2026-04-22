table 50003 "NOVA Supplier Quote"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Quote No."; Code[36]) { }

        field(2; "Deal ID"; Code[20])
        {
            TableRelation = "NOVA Deal Header"."Deal ID";

        }

        field(3; "Line No."; Integer)
        {


        }

        field(4; "Supplier No."; Code[20])
        {
            TableRelation = Vendor."No.";

            trigger OnValidate()
            var
                VendorRec: Record Vendor;
            begin
                if VendorRec.Get("Supplier No.") then
                    "Supplier Name" := VendorRec.Name;
            end;
        }

        field(5; "Supplier Name"; Text[100])
        {
            Editable = false;
        }

        field(6; "Unit Price"; Decimal) { }

        field(7; "Unit of Measure"; Code[10])
        {
            Caption = 'Supplier Unit Of Measure';
            TableRelation = "Unit of Measure".Code;
        }

        field(8; "Validity Date"; Date) { }

        field(9; "Lead Time (Days)"; Integer) { }

        field(10; MOQ; Decimal) { }

        field(11; "Packaging Type"; Text[50]) { }

        field(12; Incoterm; Code[10])
        {
            TableRelation = "Shipment Method".Code;

        }

        field(13; "Payment Terms"; Code[10])
        {
            TableRelation = "Payment Terms".Code;
        }

        field(14; Notes; Text[1280]) { }

        field(15; Selected; Boolean) { }
        // {

        //     trigger OnValidate()
        //     var
        //         SupplierQuote: Record "NOVA Supplier Quote";
        //         DealLine: Record "NOVA Deal Line";
        //     begin
        //         if Rec.Selected then begin
        //             // 1. Deselect any other quotes for the same Product in this Deal
        //             SupplierQuote.Reset();
        //             SupplierQuote.SetRange("Deal ID", Rec."Deal ID");
        //             SupplierQuote.SetRange("Product Code", Rec."Product Code");
        //             SupplierQuote.SetFilter("Quote No.", '<>%1', Rec."Quote No.");

        //             if SupplierQuote.FindSet() then begin
        //                 repeat
        //                     SupplierQuote.Selected := false;
        //                     SupplierQuote.Modify();
        //                 until SupplierQuote.Next() = 0;


        //                 // 2. Update the corresponding Deal Line
        //                 // DealLine.Reset();
        //                 // DealLine.SetRange("Deal ID", Rec."Deal ID");
        //                 // DealLine.SetRange("Item No.", Rec."Product Code");
        //                 // DealLine.SetRange("Item Description", Rec."Product Description");
        //                 if DealLine.Get(Rec."Deal ID", Rec."Line No.") then begin

        //                     DealLine.Validate("Selected Supplier No.", Rec."Supplier No.");
        //                     DealLine.Validate("Supplier Unit Cost", Rec."Unit Price");
        //                     DealLine.Validate("Quote No.", Rec."Quote No.");
        //                     DealLine.Modify(true);

        //                 end else
        //                     Error('Deal Line not found.');

        //             end;
        //         end;
        //     end;

        // // If the line isn't found, it might be because the Deal Line 
        // // wasn't saved yet. This error alerts the user.
        // // Error('No Deal Line found for Product %1. Please refresh the Deal Page.', Rec."Product Code");



        // // trigger OnValidate()
        // // var
        // //     Deal: Record "NOVA Deal Header";
        // //     RFQ: Record "NOVA RFQ Header";
        // // begin
        // //     if Selected then begin

        // //         // Get Deal
        // //         if Deal.Get("Deal ID") then begin

        // //             // Get RFQ from Deal
        // //             if RFQ.Get(Deal."RFQ No.") then begin
        // //                 RFQ."Selected Supplier No." := "Supplier No.";
        // //                 RFQ.Modify();
        // //             end;
        // //         end;
        // //     end;
        // // end;


        field(16; "Quote Document URL"; Text[250]) { }

        field(17; "Received Date"; Date) { }



        field(18; "Product Code"; Code[20])
        {
            Caption = 'Product Code';
            TableRelation = Item."No.";
            // We set this to false because the item must come from the Deal Lines, 
            // not the general Item table necessarily.
            ValidateTableRelation = false;
        }

        field(19; "Product Description"; Text[100])
        {
            Caption = 'Product Description';
        }
        field(20; "AI Process"; Boolean)
        {
            Caption = 'AI Process';
        }

        // field(20; "Quote Document"; Media)
        // {
        //     Caption = 'Quote Document';
        //     DataClassification = CustomerContent;

        // }
        // field(21; "File Name"; Text[100])
        // {
        //     Caption = 'File Name';
        // }
    }

    keys
    {
        key(PK; "Quote No.") { Clustered = true; }
        key(Key2; "Deal ID", "Line No.") { }
        key(Key3; "Deal ID", Selected) { }
    }
    trigger OnInsert()
    var

        NoSeries: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";
        LastRFQNo: Code[20];
    begin

        if "Quote No." = '' then begin
            SalesSetup.Get();
            "Quote No." := SalesSetup."NOVA Supplier Quote No.";
            "Quote No." := NoSeries.GetNextNo("Quote No.", Today());
        end;

        DefaultValues();
    end;

    local procedure DefaultValues()
    begin
        if Incoterm = '' then
            Incoterm := 'CFR';
    end;






}