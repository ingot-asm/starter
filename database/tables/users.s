// ============================================================================
//  database/tables/users.s — the users the session guard can log in
//  (the app's user provider: USER_PROVIDER, see "The app contract" in
//  ingot.inc). Empty: add rows of id, name, email, set the count, and add
//  one password per row to user_passwords. Ids are 1-based row numbers.
// ============================================================================
.include "ingot.inc"

SECTION_CSTRING
uf_id:    .asciz "id"
uf_name:  .asciz "name"
uf_email: .asciz "email"

SECTION_CONST
.p2align 3
_user_fields:
    .quad uf_id, uf_name, uf_email

users_table:
    .quad 0, USER_FIELDS, _user_fields, user_passwords
user_passwords:

USER_PROVIDER users_table, user_passwords
