/*
 * common.cds
 * ---------------------------------------------------------------------
 * Single source of truth for reusable artifacts of the Vacation &
 * Traveller Management application:
 *   - code lists (entities extending sap.common.CodeList)
 *   - reusable association types that point to those code lists
 *
 * Business entities live in schema.cds, which imports this file.
 * Field titles are i18n keys, resolved from db/i18n/*.properties.
 */
namespace anubhav.claude;

using { sap } from '@sap/cds/common';

// ---------- Code lists ----------

// Home, Office, Permanent, Temporary
entity AddressTypes : sap.common.CodeList {
  key code : String(1) @title: '{i18n>AddressTypeCode}';
}

// Active, Inactive, Suspended
entity TravellerStatus : sap.common.CodeList {
  key code : String(1) @title: '{i18n>TravellerStatusCode}';
}

// ADMIN, TRAVELLER, AGENT
entity Roles : sap.common.CodeList {
  key code : String(10) @title: '{i18n>RoleCode}';
}

// ---------- Types ----------

type AddressType : Association to AddressTypes;
type Status      : Association to TravellerStatus;
type Role        : Association to Roles;
