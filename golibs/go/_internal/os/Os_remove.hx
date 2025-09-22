package go._internal.os;
function remove(_name:go.GoString):go.Error {
        #if (sys || hxnodejs) {
            final path = _name;
            try {
                if (sys.FileSystem.isDirectory(path)) {
                    sys.FileSystem.deleteDirectory(path);
                } else {
                    sys.FileSystem.deleteFile(path);
                };
            } catch(e) {
                return go._internal.errors.Errors_new_.new_(e.details());
            };
        } #else null #end;
        return null;
    }
