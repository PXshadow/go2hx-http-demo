package go._internal.os;
function mkdir(_name:go.GoString, _perm:go._internal.io.fs.Fs_filemode.FileMode):go.Error {
        #if (sys || hxnodejs) try {
            sys.FileSystem.createDirectory(_name);
            return null;
        } catch(e) {
            return go._internal.errors.Errors_new_.new_("mkdir failed");
        } #else null #end;
    }
