page 50165 "NOVA Doc Attachment API"
{
    PageType = API;
    Caption = 'novaDocAttachmentApi';
    APIPublisher = 'nova';
    APIGroup = 'automation';
    APIVersion = 'v2.0';
    EntityName = 'supplierQuoteAttachment';
    EntitySetName = 'supplierQuoteAttachments';
    SourceTable = "Document Attachment";
    DelayedInsert = true;
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                }
                // field(tableId; Rec."Table ID")
                // {
                //     Caption = 'Table ID';
                // }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(fileName; Rec."File Name")
                {
                    Caption = 'File Name';
                }
                field(fileExtension; Rec."File Extension")
                {
                    Caption = 'File Extension';
                }
                // This is your custom field for filtering in Power Automate
                // field(novaDocumentType; Rec."NOVA Document Type")
                // {
                //     Caption = 'Document Type';
                // }
                // SystemCreatedAt is useful for sorting to get the latest file
                field(createdAt; Rec.SystemCreatedAt)
                {
                    Caption = 'Created At';
                }
            }
        }
    }
}