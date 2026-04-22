table 50000 "NOVA Deal Header"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Deal ID"; Code[20])
        {
            DataClassification = CustomerContent;

        }

        field(2; "Deal Type"; Enum "NOVA Deal Type")
        {
            trigger OnValidate()
            begin
                if Format("Deal Type") = '' then
                    Error('Deal Type must be selected');
            end;
        }

        field(3; "Sell-to Customer No."; Code[20])
        {
            TableRelation = Customer."No.";

            trigger OnValidate()
            var
                Cust: Record Customer;
            begin
                if Cust.Get("Sell-to Customer No.") then
                    "Sell-to Customer Name" := Cust.Name;
            end;
        }

        field(4; "Sell-to Customer Name"; Text[100]) { }

        field(5; "Currency Code"; Code[10])
        {
            TableRelation = Currency.Code;

            trigger OnValidate()
            begin
                if "Currency Code" = '' then
                    Error('Choose Currency');
            end;
        }

        field(6; "Payment Terms Code"; Code[10])
        {
            TableRelation = "Payment Terms".Code;

            trigger OnValidate()
            begin
                if "Payment Terms Code" = '' then
                    Error('Choose Payment Terms');
            end;
        }

        field(7; Status; Enum "NOVA Deal Status")
        {
            Caption = 'Deal Status';
            trigger OnValidate()
            var
                Confirmed: Boolean;
                RFQHeader: Record "NOVA RFQ Header";
                DealLine: Record "NOVA Deal Line";

            begin


                // 1. Check if we are trying to change a Terminal Status (Closed or Lost)
                if (xRec.Status = xRec.Status::Closed) or (xRec.Status = xRec.Status::Lost) then
                    Error('The Deal is in a terminal state (%1) and cannot be changed.', xRec.Status);

                // 2. Check if we are trying to move backward from Confirmed or higher
                if xRec.Status.AsInteger() >= xRec.Status::Confirmed.AsInteger() then begin
                    if Status.AsInteger() < Status::Confirmed.AsInteger() then
                        Error('Once a Deal has been Confirmed, you cannot revert to %1.', Status);
                end;

                // 3. Logic for Terminal Status Transition (as discussed previously)
                HandleRFQStatusUpdate();


                //  1. BLOCK: Prevent changes if the deal is already Closed
                if xRec.Status = xRec.Status::Closed then
                    Message('Deal is already Closed. Status cannot be changed.');

                //  LOGIC: Only run if the status is actually changing
                if xRec.Status <> Status then begin

                    // 3. UI: Ask for confirmation for major status transitions
                    if (Status = Status::Approved) or
                       (Status = Status::Confirmed) or
                       (Status = Status::InExecution) or
                       (Status = Status::Shipped) or
                       (Status = Status::Invoiced) or
                       (Status = Status::Closed) then begin

                        Confirmed := Confirm(
                            StrSubstNo(
                                'Are you sure you want to change the status from %1 to %2?',
                                Format(xRec.Status),
                                Format(Status)
                            ),
                            false);

                        //  Cancel if NO
                        if not Confirmed then
                            Error('Status change cancelled.');
                    end;
                    // 4. AUTOMATION: Logic specifically for "Confirmed" status
                    if (Status = Status::Confirmed) then begin

                        // A. Update the linked RFQ Header to "In Progress"
                        if ("RFQ No." <> '') then begin
                            if RFQHeader.Get("RFQ No.") then begin
                                RFQHeader.Validate(Status, RFQHeader.Status::InProgress);
                                RFQHeader.Modify(true);
                                Message('RFQ Status set to In progress');
                            end;
                        end;
                        // B. Loop through Lines to handle any backend updates/locking
                        DealLine.SetRange("Deal ID", Rec."Deal ID");
                        if DealLine.FindSet() then begin
                            repeat
                                // If you have a Line Status field, update it here:
                                // DealLine.Validate("Line Status", DealLine."Line Status"::InProgress);
                                DealLine.Modify(true);
                            until DealLine.Next() = 0;
                        end;
                    end;
                    if (Status = status::InExecution) or (Status = status::Shipped) or (Status = status::Invoiced) then begin

                        // A. Update the linked RFQ Header to "In Progress"
                        if ("RFQ No." <> '') then begin
                            if RFQHeader.Get("RFQ No.") then begin
                                RFQHeader.Validate(Status, RFQHeader.Status::InProgress);
                                RFQHeader.Modify(true);

                            end;
                        end;
                        // B. Loop through Lines to handle any backend updates/locking
                        DealLine.SetRange("Deal ID", Rec."Deal ID");
                        if DealLine.FindSet() then begin
                            repeat
                                // If you have a Line Status field, update it here:
                                // DealLine.Validate("Line Status", DealLine."Line Status"::InProgress);
                                DealLine.Modify(true);
                            until DealLine.Next() = 0;
                        end;
                    end;
                    // 5. If Deal is "Successfully Closed" (9) -> RFQ becomes "Won" (2)
                    if Status = Status::Closed then begin
                        if ("RFQ No." <> '') and RFQHeader.Get("RFQ No.") then begin
                            RFQHeader.Validate(Status, RFQHeader.Status::Won);
                            Message('RFQ Status set to Won');
                            RFQHeader.Modify(true);
                        end;
                    end;

                    // 6. If Deal is "Lost/Rejected" (10) -> RFQ becomes "Lost" (3)
                    if Status = Status::Lost then begin
                        if ("RFQ No." <> '') and RFQHeader.Get("RFQ No.") then begin
                            RFQHeader.Validate(Status, RFQHeader.Status::Lost);
                            Message('RFQ Status set to Lost');
                            RFQHeader.Modify(true);
                        end;
                    end;

                end;
            end;
        }

        field(8; Incoterm; Code[10])
        {
            TableRelation = "Shipment Method".Code;

            trigger OnValidate()
            begin
                if Incoterm = '' then
                    Error('Choose Shipment / Incoterm');
            end;
        }
        field(9; "Destination Port/City"; Text[50])
        {
            TableRelation = "Post Code".Code;
        }

        field(10; "Total Volume (KG)"; Decimal) { }

        field(11; "Pricing Snapshot No."; Code[20]) { }

        field(12; "Credit Approval Status"; Enum "NOVA Credit Status")
        {
            Caption = 'Credit Approval Status';
        }

        field(13; "Credit Limit at Confirmation"; Decimal)
        {
            trigger OnValidate()
            begin
                if "Credit Limit at Confirmation" < 0 then
                    Error('Credit Limit cannot be negative');
            end;
        }

        field(14; "Created Date/Time"; DateTime) { }

        field(15; "Created By"; Code[50]) { }

        field(16; "SharePoint Folder URL"; Text[250]) { }

        field(17; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(18; "RFQ No."; Code[20])
        {
            Caption = 'RFQ No.';
            TableRelation = "NOVA RFQ Header"."RFQ No.";

        }
    }

    keys
    {
        key(PK; "Deal ID")
        {
            Clustered = true;
        }

        key(Key2; Status, "Deal Type") { }

        key(Key3; "Sell-to Customer No.", Status) { }
    }

    trigger OnInsert()
    var

        NoSeries: CodeUnit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";
        LastDealID: Code[20];
    begin

        if "Deal ID" = '' then begin
            SalesSetup.Get();
            "Deal ID" := SalesSetup."Nova Deal No.";
            "Deal ID" := NoSeries.GetNextNo("Deal ID", Today());
        end;

        DefaultValues();
    end;

    // -------- Default Currency = USD --------

    local procedure DefaultValues()
    begin
        if "Currency Code" = '' then
            "Currency Code" := 'USD';

        // -------- Default Incoterm --------
        if Incoterm = '' then
            Incoterm := 'CFR';

        // -------- Created Date Time --------
        if "Created Date/Time" = 0DT then
            "Created Date/Time" := CurrentDateTime;

        // -------- Created By --------
        if "Created By" = '' then
            "Created By" := UserId;
    end;

    local procedure HandleRFQStatusUpdate()
    var
        RFQHeader: Record "NOVA RFQ Header";
    begin
        if ("RFQ No." = '') then exit;
        if not RFQHeader.Get("RFQ No.") then exit;

        case Status of
            Status::Closed:
                begin
                    RFQHeader.Validate(Status, RFQHeader.Status::Won);
                    RFQHeader.Modify(true);
                end;
            Status::Lost:
                begin
                    RFQHeader.Validate(Status, RFQHeader.Status::Lost);
                    RFQHeader.Modify(true);
                end;
        end;
    end;


}