table 50002 "NOVA RFQ Header"
{
    Caption = 'NOVA RFQ Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "RFQ No."; Code[50])
        {
            Caption = 'RFQ No.';
            DataClassification = CustomerContent;
        }

        field(2; "RFQ Source"; Enum "RFQ Source")
        {
            Caption = 'RFQ Source';
        }

        field(3; "Deal ID"; Code[20])
        {
            Caption = 'Deal ID';
            TableRelation = "NOVA Deal Header"."Deal ID";
        }

        field(4; "RFQ Description"; Text[250]) { }

        field(5; "RFQ Created Date"; DateTime) { }

        field(6; "RFQ Created By"; Code[50]) { }

        field(7; Status; Enum "RFQ Status")
        {
            Caption = 'Status';

            trigger OnValidate()
            var
                Confirmed: Boolean;
            begin
                //  Prevent changing after final status
                // if (xRec.Status = xRec.Status::Won) or (xRec.Status = xRec.Status::Lost) then
                //     Error('RFQ is already closed. Status cannot be changed.');

                //  Handle closing logic
                if (Rec.Status = Status::Won) or (Rec.Status = Status::Lost) then begin

                    Confirmed := Confirm('Are you sure you want to close the associated RFQ and set its status to %1?',
                        // 'Are you sure you want to close this RFQ? This will lock the record.',
                        false, Rec.Status);

                    //  User clicked NO → cancel
                    if not Confirmed then
                        Error('Status change cancelled');

                    //  Set Closed Date
                    if "Closed Date" = 0D then
                        "Closed Date" := Today();
                end;
            end;
        }

        field(8; "Supplier Count"; Integer)
        {
            Caption = 'Product';
            BlankZero = True;


        }


        field(9; "RFQ Due Date"; Date) { }

        field(10; "Selected Supplier No."; Code[20])
        {
            TableRelation = Vendor."No.";
        }

        field(11; "SharePoint RFQ Folder"; Text[250])
        {
            Caption = 'SharePoint RFQ Folder';
            DataClassification = CustomerContent;
        }

        field(12; "Closed Date"; Date)
        {
            Caption = 'Closed Date';
        }
        // field(13; "Attachment"; Blob)
        // {
        //     SubType = Memo;
        //     Caption = 'Attachment';

        // }
        // field(14; "Line No."; Integer)
        // {
        //     TableRelation = "NOVA Deal Line";
        //     Caption = 'Line No.';

        // }


    }

    keys
    {
        key(PK; "RFQ No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var

        NoSeries: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";
        LastRFQNo: Code[20];
    begin

        if "RFQ No." = '' then begin
            SalesSetup.Get();
            "RFQ No." := SalesSetup."NOVA RFQ No.";
            "RFQ No." := NoSeries.GetNextNo("RFQ No.", Today());
        end;

        DefaultValues();

    end;


    local procedure DefaultValues()
    var
        Deal: Record "NOVA Deal Header";
    begin
        if "RFQ Created Date" = 0DT then
            "RFQ Created Date" := CurrentDateTime();

        if "RFQ Created By" = '' then
            "RFQ Created By" := UserId;



        // ===============================
        //  CREATE DEAL AUTOMATICALLY
        // ===============================

        if "Deal ID" = '' then begin
            Deal.Init();

            Deal."Deal Type" := Deal."Deal Type"::Blank;
            Deal."Currency Code" := 'USD';
            Deal.Incoterm := 'CFR';

            Deal."RFQ No." := "RFQ No.";

            Deal.Insert(true);

            "Deal ID" := Deal."Deal ID";
        end;
    end;


    //  BACKEND SAFETY (API / Power Automate)
    trigger OnModify()
    begin
        // Only run when status changes
        if xRec.Status <> Status then begin
            if (Status = Status::Won) or (Status = Status::Lost) then begin
                if "Closed Date" = 0D then
                    "Closed Date" := Today();
            end;
        end;
    end;
}