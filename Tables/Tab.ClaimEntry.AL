table 50004 "NOVA Claim Entry"
{
    Caption = 'NOVA Claim Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Claim No."; Code[20])
        {

        }

        field(2; "Deal ID"; Code[20])
        {
            TableRelation = "NOVA Deal Header"."Deal ID";

        }

        field(3; "Line No."; Integer) { }

        field(4; "Claim Type"; Enum "ClaimType")
        {

        }

        field(5; "Raised By"; Enum "ClaimRaisedBy")
        {

        }

        field(6; "Raised Date"; Date) { }

        field(7; Description; Text[250]) { }

        field(8; "Deal Line No."; Integer)
        {
            TableRelation = "NOVA Deal Line"."Line No." WHERE("Deal ID" = FIELD("Deal ID"));
        }

        field(9; "Shipping Control No."; Code[20]) { }

        field(10; "Claim Amount (USD)"; Decimal) { }

        field(11; "Claim Currency"; Code[10])
        {
            TableRelation = Currency.Code;
        }

        field(12; "Evidence Document URL"; Text[250]) { }

        field(13; Status; Enum "ClaimStatus")
        {


            trigger OnValidate()
            begin
                if Rec.Status = Rec.Status::Resolved then begin
                    if not Confirm(
                        'This claim will be marked as Resolved.' +
                        'The record will be closed and no further changes will be allowed.' +
                        'Do you want to continue?',
                        false
                    ) then
                        Error('Operation cancelled by user.');

                    Message('The claim is now resolved and will be closed.');
                end;
            end;
        }

        field(14; "Resolution Date"; Date) { }

        field(15; "Resolution Notes"; Text[2048]) { }

        field(16; "Responsible Person"; Code[50])
        {
            TableRelation = User."User Name";
        }

        field(17; "Settlement Amount (USD)"; Decimal) { }

        field(18; "Impact on Profitability"; Decimal) { }

        field(19; Closed; Boolean) { }
    }

    keys
    {
        key(PK; "Claim No.")
        {
            Clustered = true;
        }

        key(Key2; "Deal ID", Status) { }
        key(Key3; "Deal ID", "Claim Type") { }
    }
    trigger OnInsert()
    var

        NoSeries: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";
        LastClaimNo: Code[20];
    begin

        if "Claim No." = '' then begin
            SalesSetup.Get();
            "Claim No." := SalesSetup."NOVA Claim No.";
            "Claim No." := NoSeries.GetNextNo("Claim No.", Today());
        end;

        DefaultValues();
    end;

    local procedure DefaultValues()
    begin
        //  Default values
        if "Raised Date" = 0D then
            "Raised Date" := Today();
    end;

    trigger OnModify()
    begin
        // Auto close handling
        if (Status = Status::Resolved) or (Status = Status::Rejected) then begin
            Closed := true;

            if "Resolution Date" = 0D then
                "Resolution Date" := Today();
        end else begin
            Closed := false;
            "Resolution Date" := 0D;
        end;
    end;
}