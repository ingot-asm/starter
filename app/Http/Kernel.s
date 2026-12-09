// ============================================================================
//  app/Http/Kernel.s — the global middleware stack, run in order on every
//  request before routing. Add your own middleware functions to the list.
// ============================================================================
.include "ingot.inc"

SECTION_CONST
.p2align 3
.globl _app_middleware
_app_middleware:
    .quad _PreventRequestsDuringMaintenance
    .quad _RedirectTrailingSlash
    .quad 0
