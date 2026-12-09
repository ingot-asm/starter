// ============================================================================
//  routes/web.s — Web Routes
//
//  Register your routes here. Each line names a controller and an action:
//  Route_get "/uri", Controller, action, "route.name"
//  Route parameters reach the action as (ptr, len) pairs: x0/x1, x2/x3, ...
//  on arm64; rdi/rsi, rdx/rcx, ... on x86-64. Run `make` after a change
//  (./ingot serve does it for you).
// ============================================================================
.include "ingot.inc"

ROUTES_BEGIN

Route_get "/",             WelcomeController, index, "welcome"
Route_get "/hello/{name}", WelcomeController, hello, "hello"

ROUTES_END
