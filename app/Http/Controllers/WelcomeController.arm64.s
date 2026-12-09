// ============================================================================
//  App\Http\Controllers\WelcomeController
// ============================================================================
.include "ingot.inc"

// GET / — return view('welcome')
FN _WelcomeController_index
    ENTER
    VIEW "welcome"
    LEAVE

// GET /hello/{name} — return view('hello', ['name' => $name])
//   x0/x1 = the {name} parameter (ptr, len)
FN _WelcomeController_hello
    ENTER
    mov x2, x1
    mov x1, x0
    LSTR x0, "name"
    bl _view_with
    VIEW "hello"
    LEAVE
