// ============================================================================
//  app/Http/Kernel.s — the global middleware stack, run in order on every
//  request before routing. Add your own: MIDDLEWARE _YourMiddleware — an
//  int fn() that returns 0 to pass the request on, non-zero when it wrote
//  the response itself.
// ============================================================================
.include "ingot.inc"

MIDDLEWARE _http_PreventRequestsDuringMaintenance
MIDDLEWARE _http_RedirectTrailingSlash
