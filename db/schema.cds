namespace retail.p2p;
using { cuid, managed } from '@sap/cds/common';

entity Materials : cuid, managed {
    productNumber : String(10) not null @mandatory;
    description : String(100) not null;
    unit : String(10) @mandatory;
    standardPrice : Decimal(9,2);
}

entity Vendors : cuid, managed {
    name : String(100) not null @mandatory;
    email : String(100) not null @mandatory;
    city : String(50);
    phone : String(20) not null @mandatory;
}