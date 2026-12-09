# ============================================================================
#  App\Http\Controllers\WelcomeController
# ============================================================================
.include "ingot.inc"

# GET / — return view('welcome')
FN _WelcomeController_index
    ENTER
    VIEW "welcome"
    LEAVE

# GET /hello/{name} — return view('hello', ['name' => $name])
#   rdi/rsi = the {name} parameter (ptr, len)
FN _WelcomeController_hello
    ENTER
    mov rdx, rsi
    mov rsi, rdi
    LSTR rdi, "name"
    call _view_with
    VIEW "hello"
    LEAVE
