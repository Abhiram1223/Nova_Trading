// 
pageextension 50502 "NOVA Deal Doc Details Ext" extends "Document Attachment Details"
{
    layout
    {
        addafter("Attached Date")
        {
            field("Deal ID"; Rec."No.")
            {
                ApplicationArea = All;
                Caption = 'Deal ID';
                Editable = false;
                ToolTip = 'Specifies the Deal ID this attachment belongs to';
                Enabled = false;                    // Prevents filtering on this column
            }
            // field("Table ID"; Rec."Table ID")
            // {
            //     ApplicationArea = All;
            //     Editable = false;
            //     Caption = 'Table ID';
            // }
            // field("NOVA Document Type"; Rec."NOVA Document Type")
            // {
            //     ApplicationArea = All;
            // }

            // field("Table Name"; GetFriendlyTableName(Rec."Table ID"))
            // {
            //     ApplicationArea = All;
            //     Editable = false;
            //     Caption = 'Table Name';
            // }
            // field("Source Table Type"; Rec."Source Table Type")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Source';
            //     Editable = false;
            // }
        }
    }

    trigger OnOpenPage()
    begin
        LockDealIDFilter();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        LockDealIDFilter();
    end;

    trigger OnAfterGetRecord()
    begin
        LockDealIDFilter();
    end;

    // Lock the Deal ID filter
    local procedure LockDealIDFilter()
    begin
        if Rec."No." <> '' then
            Rec.SetRange("No.", Rec."No.");
    end;

    // ✅ Improved - Shows friendly names
    local procedure GetFriendlyTableName(TableID: Integer): Text
    begin
        case TableID of
            Database::"NOVA Deal Header":
                exit('NOVA Deal');

            Database::"NOVA RFQ Header":
                exit('NOVA RFQ');

            Database::"NOVA Supplier Quote":
                exit('Supplier Quote');

            Database::"NOVA Shipping Control":
                exit('Shipping Control');

            Database::"NOVA Claim Entry":
                exit('Claim Entry');

            Database::"NOVA Pricing Snapshot":
                exit('Pricing Snapshot');


            else
                exit(GetTableName(TableID));   // Fallback to technical name
        end;
    end;

    local procedure SetVisibility()
    begin
        IsRFQPage := Rec."Table ID" = Database::"NOVA RFQ Header";
    end;

    local procedure GetTableName(TableID: Integer): Text
    var
        AllObjWithCaption: Record AllObjWithCaption;
    begin
        if AllObjWithCaption.Get(AllObjWithCaption."Object Type"::Table, TableID) then
            exit(AllObjWithCaption."Object Caption");
        exit('');
    end;

    var
        IsRFQPage: Boolean;
}