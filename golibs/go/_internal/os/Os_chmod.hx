package go._internal.os;
function chmod(_name:go.GoString, _mode:go._internal.io.fs.Fs_filemode.FileMode):go.Error {
        #if (sys || hxnodejs) {
            final perm:Int = _mode;
            final name = _name;
            if (Sys.command('chmod $perm $name') == 0) {
                return null;
            } else {
                return go._internal.errors.Errors_new_.new_("chmod failed");
            };
        } #else null #end;
        return go._internal.errors.Errors_new_.new_("chmod not supported on this target");
    }
