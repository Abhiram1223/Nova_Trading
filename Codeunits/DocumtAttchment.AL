codeunit 50201 "NOVA Attachment Handler"
{

    // 1. When saving a new attachment → Store correct values

    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", 'OnAfterInitFieldsFromRecRef', '', false, false)]
    local procedure OnAfterInitFieldsFromRecRefHandler(var DocumentAttachment: Record "Document Attachment"; RecRef: RecordRef)
    var
        FieldRef: FieldRef;
    begin
        case RecRef.Number() of

            Database::"NOVA Deal Header":
                begin
                    DocumentAttachment."Table ID" := Database::"NOVA Deal Header";
                    FieldRef := RecRef.Field(1);
                    // DocumentAttachment."Source Table Type" := "NOVA Attachment Source Type"::"NOVA Deal";                   // Field 1 = "Deal ID"
                    DocumentAttachment."No." := Format(FieldRef.Value());
                end;

            Database::"NOVA RFQ Header":
                begin
                    DocumentAttachment."Table ID" := Database::"NOVA RFQ Header";
                    // DocumentAttachment."Source Table Type" := "NOVA Attachment Source Type"::"NOVA RFQ";
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment."No." := Format(FieldRef.Value());
                end;

            Database::"NOVA Shipping Control":
                begin
                    DocumentAttachment."Table ID" := Database::"NOVA Shipping Control";
                    // DocumentAttachment."Source Table Type" := "NOVA Attachment Source Type"::"Shipping Control";
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment."No." := Format(FieldRef.Value());
                end;
            Database::"NOVA Claim Entry":
                begin
                    DocumentAttachment."Table ID" := Database::"NOVA Claim Entry";
                    // DocumentAttachment."Source Table Type" := "NOVA Attachment Source Type"::"Claim Entry";
                    // ...
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment."No." := Format(FieldRef.Value());
                end;
            Database::"NOVA Pricing Snapshot":
                begin
                    DocumentAttachment."Table ID" := Database::"NOVA Pricing Snapshot";
                    // DocumentAttachment."Source Table Type" := "NOVA Attachment Source Type"::"Pricing Snapshot";
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment."No." := Format(FieldRef.Value());
                end;
            Database::"NOVA Supplier Quote":
                begin
                    DocumentAttachment."Table ID" := Database::"NOVA Supplier Quote";
                    // DocumentAttachment."Source Table Type" := "NOVA Attachment Source Type"::"Supplier Quote";
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment."No." := Format(FieldRef.Value());
                end;

        // Add other tables here as needed...
        end;
    end;


    // 2. MOST IMPORTANT: Filter correctly when "Show Details" is clicked

    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Details", 'OnAfterOpenForRecRef', '', false, false)]
    local procedure OnAfterOpenForRecRefHandler(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        FieldRef: FieldRef;
    begin
        // Only handle our custom tables
        case RecRef.Number() of

            Database::"NOVA Deal Header":
                begin
                    // This is the key part you asked for
                    DocumentAttachment.SetRange("Table ID", Database::"NOVA Deal Header");

                    FieldRef := RecRef.Field(1);                    // Field 1 = "Deal ID" in NOVA Deal Header
                    DocumentAttachment.SetRange("No.", Format(FieldRef.Value()));

                end;

            Database::"NOVA RFQ Header":
                begin
                    DocumentAttachment.SetRange("Table ID", Database::"NOVA RFQ Header");
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment.SetRange("No.", Format(FieldRef.Value()));
                end;

            Database::"NOVA Shipping Control":
                begin
                    DocumentAttachment.SetRange("Table ID", Database::"NOVA Shipping Control");
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment.SetRange("No.", Format(FieldRef.Value()));
                end;
            Database::"NOVA Pricing Snapshot":
                begin
                    DocumentAttachment.SetRange("Table ID", Database::"NOVA Pricing Snapshot");
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment.SetRange("No.", Format(FieldRef.Value()));
                end;
            Database::"NOVA Claim Entry":
                begin
                    DocumentAttachment.SetRange("Table ID", Database::"NOVA Claim Entry");
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment.SetRange("No.", Format(FieldRef.Value()));
                end;
            Database::"NOVA Supplier Quote":
                begin
                    DocumentAttachment.SetRange("Table ID", Database::"NOVA Supplier Quote");
                    FieldRef := RecRef.Field(1);
                    DocumentAttachment.SetRange("No.", Format(FieldRef.Value()));
                end;

        end;
    end;


    // 3. FactBox Handler - Use fully qualified name to avoid ambiguity

    [EventSubscriber(ObjectType::Page, Page::"Doc. Attachment List Factbox",
        'OnAfterGetRecRefFail', '', false, false)]
    local procedure OnAfterGetRecRefFailHandler(var Sender: Page "Doc. Attachment List Factbox";
        DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        Deal: Record "NOVA Deal Header";
    begin
        if DocumentAttachment."Table ID" = Database::"NOVA Deal Header" then
            if Deal.Get(DocumentAttachment."No.") then
                RecRef.GetTable(Deal);
    end;
}
