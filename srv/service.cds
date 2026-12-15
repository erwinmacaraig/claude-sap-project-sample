using anubhav.claude as db from '../db/schema';

service TravelService {
  entity Travellers      as projection on db.Travellers;
  entity Destinations    as projection on db.Destinations;
  entity Contacts        as projection on db.Contacts;
  entity Vacations       as projection on db.Vacations;

  @readonly entity AddressTypes    as projection on db.AddressTypes;
  @readonly entity TravellerStatus as projection on db.TravellerStatus;
}
