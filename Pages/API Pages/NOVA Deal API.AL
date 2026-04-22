page 50161 "NOVA Deal API"
{
    PageType = API;
    SourceTable = "NOVA Deal Header";

    APIPublisher = 'nova';
    APIGroup = 'integration';
    APIVersion = 'v1.0';

    EntityName = 'Deal';
    EntitySetName = 'Deal';

    DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(dealId; Rec."Deal ID") { }
                field(dealType; Rec."Deal Type") { }
                field(customerNo; Rec."Sell-to Customer No.") { }
                field(customerName; Rec."Sell-to Customer Name") { }
                field(currencyCode; Rec."Currency Code") { }
                field(status; Rec.Status) { }
                field(incoterm; Rec.Incoterm) { }
                field(createdDateTime; Rec."Created Date/Time") { }
                field(createdBy; Rec."Created By") { }
                field(sharePointUrl; Rec."SharePoint Folder URL") { }
            }
        }
    }
}