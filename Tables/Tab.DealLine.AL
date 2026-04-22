table 50001 "NOVA Deal Line"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Deal ID"; Code[20])
        {
            TableRelation = "NOVA Deal Header"."Deal ID";
        }

        field(2; "Line No."; Integer)
        {

        }

        field(3; "Item No."; Code[20])
        {
            TableRelation = Item."No.";
        }

        field(4; "Item Description"; Text[100])
        {
            TableRelation = Item."Description";
        }

        field(5; "Quantity (KG)"; Decimal)
        {
            Caption = 'Quantity';
            trigger OnValidate()
            begin
                if "Quantity (KG)" <= 0 then
                    Error('Quantity must be greater than 0');
            end;
        }

        field(6; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Required';
            TableRelation = "Unit of Measure".Code;


        }

        field(7; "Selected Supplier No."; Code[20])
        {
            Editable = false;
            TableRelation = Vendor."No.";

            // trigger OnValidate()
            // begin
            //     if "Selected Supplier No." = '' then
            //         Error('Supplier must be selected');
            // end;


            trigger OnValidate()
            var
                VendorRec: Record Vendor;
            begin
                if VendorRec.Get("Selected Supplier No.") then
                    "Supplier Name" := VendorRec.Name
                else
                    "Supplier Name" := '';
            end;

            trigger OnLookup()
            var
                ItemVendor: Record "Item Vendor";
                VendorRec: Record Vendor;
                FilterTxt: Text;
            begin

                if "Item No." = '' then
                    Error('Select Item first');

                ItemVendor.SetRange("Item No.", "Item No.");

                if not ItemVendor.FindSet() then
                    Error('No vendors found for this item');

                FilterTxt := '';

                repeat
                    if FilterTxt = '' then
                        FilterTxt := ItemVendor."Vendor No."
                    else
                        FilterTxt += '|' + ItemVendor."Vendor No.";
                until ItemVendor.Next() = 0;

                VendorRec.Reset();
                VendorRec.SetFilter("No.", FilterTxt);

                // Correct lookup
                if Page.RunModal(Page::"Vendor List", VendorRec) = Action::LookupOK then
                    Validate("Selected Supplier No.", VendorRec."No.");

            end;

        }
        field(14; "Supplier Name"; Text[100])
        {
            Editable = false;
        }

        field(8; "Supplier Unit Cost"; Decimal)
        {
            Editable = false;
            trigger OnValidate()
            begin
                if "Supplier Unit Cost" < 0 then
                    Error('Cost cannot be negative');
            end;
        }

        field(9; "Logistics Cost"; Decimal)
        {
            Editable = false;
            trigger OnValidate()
            begin
                if "Logistics Cost" < 0 then
                    Error('Logistics cost cannot be negative');
            end;
        }

        field(10; "Markup %"; Decimal)
        {
            Editable = false;
            trigger OnValidate()
            begin
                if "Markup %" < 0 then
                    Error('Markup cannot be negative');
            end;
        }

        field(11; "Calculated Sales Price"; Decimal)
        {
            Editable = false;
        }

        field(12; "Batch/Lot No."; Text[50])
        {
            Editable = false;
        }

        field(13; "COA Received"; Boolean)
        {
            Editable = false;
        }
        field(15; "Quote No."; Code[20])
        {
            Caption = 'Quote No.';
            // Filter the lookup so you only see quotes for THIS Deal and THIS Item
            TableRelation = "NOVA Supplier Quote"."Quote No." where("Deal ID" = field("Deal ID"), "Product Code" = field("Item No."));
            trigger OnValidate()
            var
                SupplierQuote: Record "NOVA Supplier Quote";
            begin
                // When Quote No. is changed, pull all relevant data into this line
                if SupplierQuote.Get("Quote No.") then begin
                    // Use Validate so the Supplier Name logic in field 7 runs
                    Validate("Selected Supplier No.", SupplierQuote."Supplier No.");
                    Validate("Supplier Unit Cost", SupplierQuote."Unit Price");

                    // Add logic for other fields if needed
                    // "Batch/Lot No." := SupplierQuote."Batch No.";
                end else begin
                    // Clear fields if the Quote No. is removed
                    Validate("Selected Supplier No.", '');
                    "Supplier Unit Cost" := 0;
                end;
            end;

        }


    }

    keys
    {
        key(PK; "Deal ID", "Line No.")

        {
            Clustered = true;
        }
    }
    local procedure GetVendorFilter(ItemVendor: Record "Item Vendor"): Text
    var
        FilterTxt: Text;
    begin
        repeat
            if FilterTxt = '' then
                FilterTxt := ItemVendor."Vendor No."
            else
                FilterTxt := FilterTxt + '|' + ItemVendor."Vendor No.";
        until ItemVendor.Next() = 0;

        exit(FilterTxt);
    end;

    trigger OnModify()

    begin


        if xRec."COA Received" then
            Error('COA already received. Line cannot be modified.');
    end;



    local procedure DefaultValues()
    begin
        if "Unit of Measure Code" = '' then
            "Unit of Measure Code" := 'KG';
    end;
}