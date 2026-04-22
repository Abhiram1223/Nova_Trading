table 50006 "NOVA Shipping Control"
{
    Caption = 'NOVA Shipping Control';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Shipping Control No."; Code[20])
        {
            Caption = 'Shipping Control No.';
        }

        field(2; "Deal ID"; Code[20])
        {
            Caption = 'Deal ID';
            TableRelation = "NOVA Deal Header"."Deal ID";

            trigger OnValidate()
            var
                DealRec: Record "NOVA Deal Header";
            begin
                if DealRec.Get("Deal ID") then begin
                    // Example logic (optional)
                    // "Shipment No." := 'SHIP-' + "Deal ID";
                end;
            end;
        }

        field(3; "Shipment No."; Text[50]) { }

        field(4; ETD; Date) { }
        field(5; ETA; Date) { }

        field(6; "Draft BL Received"; Boolean)
        {
            trigger OnValidate()
            begin
                UpdateShipmentStatus();
            end;
        }

        field(7; "Draft BL Shipper"; Text[100]) { }
        field(8; "Draft BL Consignee"; Text[100]) { }
        field(9; "Draft BL Notify Party"; Text[100]) { }

        field(10; "Final BL Received"; Boolean)
        {
            trigger OnValidate()
            begin
                UpdateShipmentStatus();
            end;
        }

        field(11; "Final BL Shipper"; Text[100]) { }
        field(12; "Final BL Consignee"; Text[100]) { }
        field(13; "Final BL Notify Party"; Text[100]) { }

        field(14; "Switch BL Applied"; Boolean) { }

        field(15; "BL Draft URL"; Text[250]) { }
        field(16; "BL Final URL"; Text[250]) { }

        field(17; "COA Received"; Boolean)
        {
            trigger OnValidate()

            var
                Confirmed: Boolean;
            begin
                if "COA Received" then begin

                    Confirmed :=
                        Confirm(
                            'Are you sure you want to confirm? After confirmation it cannot be edited.',
                            false);

                    if not Confirmed then begin
                        "COA Received" := false;
                        exit;
                    end;

                    //  Set status
                    "Shipment Status" := "Shipment Status"::DocumentsComplete;
                end;

            end;
        }

        field(18; "Shipment Status"; Enum "NOVA Shipment Status")
        {
            Editable = true;
            trigger OnValidate()
            var
                Confirmed: Boolean;
            begin
                if "Shipment Status" = "Shipment Status"::DocumentsComplete then begin

                    Confirmed :=
                        Confirm(
                            'Are you sure you want to confirm? After confirmation it cannot be edited.',
                            false);

                    if not Confirmed then begin
                        //  revert to previous value (no error)
                        "Shipment Status" := xRec."Shipment Status";
                        exit;
                    end;

                    // Optional success message
                    Message('Shipment successfully completed.');
                end;
            end;
        }

        field(19; Notes; Text[2048])
        {
            Caption = 'Notes';

        }
    }


    keys
    {
        key(PK; "Shipping Control No.")
        {
            Clustered = true;
        }

        key(Deal; "Deal ID") { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Shipping Control No.", "Deal ID", "Shipment No.") { }
    }
    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";
        LastShippingControlNo: Code[20];
    begin

        if "Shipping Control No." = '' then begin

            SalesSetup.Get();

            "Shipping Control No." :=
                NoSeries.GetNextNo(SalesSetup."NOVA Shipping Control No.", Today());

        end;
        // DefaultValues();


    end;

    trigger OnModify()
    begin
        // Prevent modification after completion
        if xRec."Shipment Status" = xRec."Shipment Status"::DocumentsComplete then
            Message('Shipment already completed. You cannot modify this record.');

        // Validation before completing
        if "Shipment Status" = "Shipment Status"::DocumentsComplete then begin
            TestField("Final BL Received", true);
            TestField("COA Received", true);

        end;
    end;



    procedure UpdateShipmentStatus()
    begin
        if not "Draft BL Received" then
            "Shipment Status" := "Shipment Status"::Draft
        else if "Draft BL Received" and not "Final BL Received" then
            "Shipment Status" := "Shipment Status"::Booked
        else if "Final BL Received" and not "COA Received" then
            "Shipment Status" := "Shipment Status"::Shipped
        else if "COA Received" then
            "Shipment Status" := "Shipment Status"::DocumentsComplete;
    end;
}