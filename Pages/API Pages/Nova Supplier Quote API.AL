page 50164 "NOVA Supplier Quote API"
{
    PageType = API;
    SourceTable = "NOVA Supplier Quote";

    APIPublisher = 'nova';
    APIGroup = 'supplier';
    APIVersion = 'v1.0';

    EntityName = 'supplierQuote';
    EntitySetName = 'supplierQuotes';

    DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { }
                field(quoteNo; Rec."Quote No.") { }
                field(dealId; Rec."Deal ID") { }
                field(lineNo; Rec."Line No.") { }

                field(supplierNo; Rec."Supplier No.") { }
                field(supplierName; Rec."Supplier Name") { }

                field(unitPrice; Rec."Unit Price") { }
                field(unitOfMeasure; Rec."Unit of Measure") { }
                field(moq; Rec.MOQ) { }

                field(validityDate; Rec."Validity Date") { }
                field(leadTime; Rec."Lead Time (Days)") { }
                field(incoterm; Rec.Incoterm) { }
                field(paymentTerms; Rec."Payment Terms") { }

                field(packagingType; Rec."Packaging Type") { }
                field(notes; Rec.Notes) { }

                field(receivedDate; Rec."Received Date") { }
                field(selected; Rec.Selected) { }

                field(aiProcess; Rec."AI Process") { } // IMPORTANT
            }
        }
    }
}