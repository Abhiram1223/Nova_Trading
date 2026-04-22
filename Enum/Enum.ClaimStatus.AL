enum 50608 ClaimStatus
{
    Extensible = true;

    value(0; Blank)
    {
    }
    value(1; Open)
    {
        Caption = 'Open';
    }
    value(2; InInvestigation)
    {
        Caption = 'In Investigation';
    }
    value(3; UnderNegotiation)
    {
        Caption = 'Under Negotiation';
    }
    value(4; Resolved)
    {
        Caption = 'Resolved';
    }
    value(5; Rejected)
    {
        Caption = 'Rejected';
    }
    value(6; Escalated)
    {
        Caption = 'Escalated';
    }

}