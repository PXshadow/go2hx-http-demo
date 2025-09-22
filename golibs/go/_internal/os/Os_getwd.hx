package go._internal.os;
function getwd():{ var _0 : go.GoString; var _1 : go.Error; } {
        return #if (sys || hxnodejs) {
            try {
                return { _0 : std.Sys.getCwd(), _1 : null };
            } catch(e) {
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(e.details()) };
            };
        } #else null #end;
    }
