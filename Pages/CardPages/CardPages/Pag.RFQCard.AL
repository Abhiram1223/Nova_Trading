page 50122 "NOVA RFQ Card"
{
    PageType = Card;
    SourceTable = "NOVA RFQ Header";
    Caption = 'RFQ Card';
    ApplicationArea = All;
    DelayedInsert = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("RFQ No."; Rec."RFQ No.") { ApplicationArea = All; Editable = False; }
                field("RFQ Source"; Rec."RFQ Source") { ApplicationArea = All; ShowMandatory = true; Editable = IsEditable; }
                field("Deal ID"; Rec."Deal ID")
                {
                    ApplicationArea = All;
                    Editable = False;
                    DrillDown = true;

                    trigger OnDrillDown()
                    var
                        Deal: Record "NOVA Deal Header";
                    begin
                        if Deal.Get(Rec."Deal ID") then
                            Page.Run(Page::"NOVA Deal Card", Deal);
                    end;
                }
                field("RFQ Description"; Rec."RFQ Description") { ApplicationArea = All; Editable = IsEditable; MultiLine = true; }
            }
            // part(RFQLines; "NOVA RFQ Line Subpage")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "RFQ No." = FIELD("RFQ No.");
            // }
            group("Creation Info")
            {
                field("RFQ Created Date"; Rec."RFQ Created Date") { ApplicationArea = All; Editable = false; }
                field("RFQ Created By"; Rec."RFQ Created By") { ApplicationArea = All; Editable = false; }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = False;
                    // message  when status is changed and field locking
                    // Editable = IsEditable;
                    // trigger OnValidate()
                    // begin
                    //     // Show warning before lock
                    //     if Rec.Status in [Rec.Status::Won, Rec.Status::Lost] then
                    //         Message('This record has been %1', Rec.Status);

                    //     // Apply locking logic immediately
                    // SetEditable();
                    //     CurrPage.Update();
                    // end;


                }
            }

            // group("Supplier Info")
            // {
            //     // field("Supplier Count"; Rec."Supplier Count") { ApplicationArea = All; ShowMandatory = true; Editable = IsEditable; }
            //     field("Item Description"; Rec."Item Description") { ApplicationArea = All; }
            //     field("Selected Supplier No."; Rec."Selected Supplier No.") { ApplicationArea = All; ShowMandatory = true; Editable = IsEditable; }

            // }

            group("Dates")
            {
                field("RFQ Due Date"; Rec."RFQ Due Date") { ApplicationArea = All; ShowMandatory = true; Editable = IsEditable; }
                field("Closed Date"; Rec."Closed Date") { ApplicationArea = All; Editable = IsEditable; }
            }

            // group("Integration")
            // {
            //     field("SharePoint RFQ Folder"; Rec."SharePoint RFQ Folder")
            //     {
            //         ApplicationArea = All;
            //     }


            // }
            part(DealLines; "NOVA Deal Line Subpage")
            {
                Caption = 'Product Lines';
                SubPageLink = "Deal ID" = field("Deal ID");
                Editable = IsEditable;

            }

        }


        area(factboxes)
        {
            part("Deal Attachments"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Document Attachments';
                SubPageLink = "Table ID" = CONST(Database::"NOVA Deal Header"),
                      "No." = FIELD("Deal ID");
            }


        }



    }

    actions
    {
        area(Processing)
        {
            action("Generate Deal & RFQ Summary")
            {
                Caption = 'Mail RFQ summary to Suppliers';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Report;

                trigger OnAction()
                var
                    //Deal: Record "NOVA Deal Header";
                    NOVARFQHeader: Record "NOVA RFQ Header";
                    DealRFQReport: Report "NOVA Deal RFQ Summary";
                    TempBlob: Codeunit "Temp Blob";
                    OutStr: OutStream;
                    InStr: InStream;
                    EmailMessage: Codeunit "Email Message";
                    Email: Codeunit Email;
                    Recipients: List of [Text];
                begin
                    //  Step 1: Get related Deal
                    // if not NOVARFQHeader.Get(Rec."Deal ID") then
                    //     Error('Deal not found for Deal ID %1', Rec."Deal ID");

                    //  Step 2: Set filter to Deal
                    NOVARFQHeader.Reset();
                    NOVARFQHeader.SetRange("Deal ID", Rec."Deal ID");
                    DealRFQReport.SetTableView(NOVARFQHeader);

                    //  Step 3: Generate Word
                    TempBlob.CreateOutStream(OutStr);
                    DealRFQReport.SaveAs('', ReportFormat::Word, OutStr);
                    TempBlob.CreateInStream(InStr);

                    //  Step 4: Email (TEST)
                    Recipients.Add('development@nova-ingredients.com');

                    if Recipients.Count() = 0 then
                        Error('No recipient email address specified.');

                    EmailMessage.Create(
                        Recipients,
                        StrSubstNo('Deal Summary - %1', NOVARFQHeader."Deal ID"),
                        'Please find attached the Deal and RFQ summary document.<br><br>This is a test email.',
                        true
                    );

                    EmailMessage.AddAttachment(
                        StrSubstNo('Deal_%1_Summary.docx', NOVARFQHeader."Deal ID"),
                        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
                        InStr
                    );
                    Email.Send(EmailMessage);
                    Message('Deal & RFQ Summary has been sent successfully.');
                end;
            }

        }
    }

    var
        IsEditable: Boolean;

    // local procedure SetEditable()
    // begin
    //     // // 1. Always allow editing for brand new/empty records
    //     // if Rec."RFQ No." = '' then begin
    //     //     IsEditable := true;
    //     //     exit;
    //     // end;

    //     // 2. LOCK logic: Only "Open" is editable. 
    //     // InProgress, Won, and Lost will set IsEditable to FALSE.
    //     if Rec.Status = Rec.Status::Open then
    //         IsEditable := true
    //     else
    //         IsEditable := false;
    // end;
    //     trigger OnAfterGetRecord()
    // begin
    //     SetEditable();

    //     // Pass the RFQ Card's editable state to the subpage 
    //     // so it knows whether to lock the lines or not.
    //     CurrPage.DealLines.Page.SetRFQMode(true);
    // end;

    // trigger OnAfterGetRecord()
    // begin
    //     SetEditable();
    //     CurrPage.DealLines.Page.SetRFQMode(true);// to hide some deal line fields in RFQ CARD PAGE
    // end;




    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // Always allow editing when creating a new record
        IsEditable := true;
    end;




    local procedure SetEditable()
    begin
        // If this is a new record, keep editable
        if Rec.IsTemporary or (Rec."RFQ No." = '') then begin
            IsEditable := true;
            exit;
        end;

        // Allow editing for active statuses
        if (Rec.Status = Rec.Status::Open)
        then begin
            IsEditable := true;
            exit;
        end;

        // Lock when RFQ is finalized
        if (Rec.Status = Rec.Status::InProgress) or (Rec.Status = Rec.Status::Won) or
           (Rec.Status = Rec.Status::Lost) then
            IsEditable := false
        else
            IsEditable := true;
    end;

}