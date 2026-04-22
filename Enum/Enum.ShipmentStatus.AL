enum 50610 "NOVA Shipment Status"
{
    Extensible = true;

    value(0; Draft)
    {
        Caption = 'Draft';
    }

    value(1; Booked)
    {
        Caption = 'Booked';
    }

    value(2; Shipped)
    {
        Caption = 'Shipped';
    }

    value(3; InTransit)
    {
        Caption = 'In Transit';
    }

    value(4; Arrived)
    {
        Caption = 'Arrived';
    }

    value(5; DocumentsComplete)
    {
        Caption = 'Documents Complete';
    }
}