page 50163 "NOVA Deal Line API"
{
    PageType = API;
    SourceTable = "NOVA Deal Line";

    APIPublisher = 'nova';
    APIGroup = 'integration';
    APIVersion = 'v1.0';

    EntityName = 'DealLine';
    EntitySetName = 'DealLines';

    DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(dealId; Rec."Deal ID") { }
                field(lineNo; Rec."Line No.") { }
                field(itemNo; Rec."Item No.") { }
                field(itemDescription; Rec."Item Description") { }
                field(quantityKg; Rec."Quantity (KG)") { }
                field(unitOfMeasure; Rec."Unit of Measure Code") { }
                field(supplierNo; Rec."Selected Supplier No.") { }
                field(supplierUnitCost; Rec."Supplier Unit Cost") { }
                field(logisticsCost; Rec."Logistics Cost") { }
                field(markupPercent; Rec."Markup %") { }
                field(calculatedSalesPrice; Rec."Calculated Sales Price") { }
                field(batchNo; Rec."Batch/Lot No.") { }
                field(coaReceived; Rec."COA Received") { }
            }
        }
    }
}