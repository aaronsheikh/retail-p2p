namespace retail.p2p;
using { cuid, managed } from '@sap/cds/common';


@assert.unique : {Materials : [productNumber]}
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

@assert.unique : {Locations : [code]}
entity Locations : cuid, managed {
    code : String(10) not null @mandatory;
    name : String(100) not null @mandatory;
    type : String(20) not null @mandatory @assert.range enum { Store; Warehouse; DC; };
}

@assert.unique : {Stock : [material, location]}
entity Stock : cuid, managed {
    material : Association to Materials not null @mandatory;
    location : Association to Locations not null @mandatory;
    quantity : Integer not null @mandatory @assert.range: [0, _];
    reorderPoint : Integer not null @mandatory @assert.range: [0, _];
}