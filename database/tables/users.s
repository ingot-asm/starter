// ============================================================================
//  database/tables/users.s — the users the session guard can log in
//  (the framework's auth user provider; see "The app contract" in
//  ingot.inc). Empty: add rows of id, name, email, and one password per
//  row in _user_passwords. Ids are 1-based row numbers.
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

.globl _User_table, _user_passwords
_User_table:
    .quad 0, USER_FIELDS, _user_fields, _user_passwords
_user_passwords:
