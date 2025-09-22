package go._internal.os;
function chdir(_dir:go.GoString):go.Error {
        #if (sys || hxnodejs) {
            Sys.setCwd(_dir);
            return null;
        } #else null #end;
        return go._internal.errors.Errors_new_.new_("chdir not supported on this target");
    }
