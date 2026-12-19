namespace retail.p2p;
using { cuid, managed } from '@sap/cds/common';

entity Materials : cuid, managed {
    productNumber : String(10) not null @mandatory;
    description : String(100) not null @mandatory;
    unit : String(10) not null @mandatory;
    standardPrice : Decimal(9,2) not null @mandatory;
}

entity Vendors : cuid, managed {
    name : String(100) not null @mandatory;
    email : String(100) not null @mandatory;
    city : String(50);
    phone : String(20) not null @mandatory;
}