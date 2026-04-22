page 50162 "NOVA RFQ API"
{
    PageType = API;
    SourceTable = "NOVA RFQ Header";

    APIPublisher = 'nova';
    APIGroup = 'integration';
    APIVersion = 'v1.0';

    EntityName = 'RFQ';
    EntitySetName = 'RFQ';

    DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(rfqNo; Rec."RFQ No.") { }
                field(rfqSource; Rec."RFQ Source") { }
                field(dealId; Rec."Deal ID") { }
                // field(LineNo; Rec."Line No.") { }
                // field(lineNo; Rec."Line No.") { }
                field(rfqDescription; Rec."RFQ Description") { }
                field(rfqCreatedDateTime; Rec."RFQ Created Date") { }
                field(rfqCreatedBy; Rec."RFQ Created By") { }
                field(status; Rec.Status) { }
                // field(supplierCount; Rec."Supplier Count") { }
                field(rfqDueDate; Rec."RFQ Due Date") { }
                field(selectedSupplierNo; Rec."Selected Supplier No.") { }
                field(sharePointFolder; Rec."SharePoint RFQ Folder") { }
                field(closedDate; Rec."Closed Date") { }

            }
        }
    }
}