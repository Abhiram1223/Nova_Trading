table 50007 "NOVA Commission Entry"
{
    Caption = 'NOVA Commission Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Code[20])
        {
            Caption = 'Entry No.';
            Editable = false;
        }

        field(2; "Deal ID"; Code[20])
        {
            Caption = 'Deal ID';
            TableRelation = "NOVA Deal Header"."Deal ID";
        }

        field(3; "Commission Base Amount"; Decimal)
        {
            Caption = 'Commission Base Amount';

            trigger OnValidate()
            begin
                Rec.CalcCommissionAmount(); //  auto update when base changes
            end;
        }

        field(4; "NOVA Share %"; Decimal)
        {
            Caption = 'NOVA Share %';
            InitValue = 70;

            trigger OnValidate()
            begin
                Rec.CalcCommissionAmount(); //  auto update when % changes
            end;
        }

        field(5; "Commission Amount"; Decimal)
        {
            Caption = 'Commission Amount';
            Editable = false;
        }

        field(6; "Commission Invoice No."; Code[20])
        {
            Caption = 'Commission Invoice No.';
            TableRelation = "Sales Invoice Header"."No.";
        }

        field(7; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }

        field(8; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Calculated,Invoiced,Paid;

            trigger OnValidate()
            var
                Confirmed: Boolean;
            begin
                // When changing to Paid
                if Status = Status::Paid then begin

                    Confirmed := Confirm(
                        'Are you sure you want to mark this as Paid? This action cannot be undone.',
                        false
                    );

                    if not Confirmed then begin
                        Status := xRec.Status; // revert back
                        exit;
                    end;

                    // Validation before allowing Paid
                    if "Posting Date" = 0D then
                        Error('Posting Date must be filled before marking as Paid.');

                end;
            end;
        }

        field(9; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
        }

        field(10; "Created By"; Code[50])
        {
            Caption = 'Created By';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

    //  AUTO NUMBER GENERATION
    trigger OnInsert()
    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        if "Entry No." = '' then begin
            SalesSetup.Get();
            SalesSetup.TestField("NOVA Commission No.");

            "Entry No." := NoSeriesMgt.GetNextNo(
                SalesSetup."NOVA Commission No.",
                WorkDate(),
                true
            );
        end;

        "Created Date" := Today();
        "Created By" := UserId();
    end;

    //  MAIN CALCULATION LOGIC
    procedure CalcCommissionAmount()
    begin
        "Commission Amount" :=
            ("Commission Base Amount" * "NOVA Share %") / 100;
    end;
}

