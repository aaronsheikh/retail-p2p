using {retail.p2p as db} from '../db/schema';

service MasterDataService {
    entity Materials as projection on db.Materials;
    entity Vendors as projection on db.Vendors;
}