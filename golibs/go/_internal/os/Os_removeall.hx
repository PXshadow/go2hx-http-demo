package go._internal.os;
function removeAll(_path:go.GoString):go.Error {
        var deleteRecursively:String -> Void = null;
        deleteRecursively = function(path:String) {
            #if (sys || hxnodejs) {
                if (sys.FileSystem.exists(path)) {
                    if (sys.FileSystem.isDirectory(path)) {
                        var entries = sys.FileSystem.readDirectory(path);
                        for (entry in entries) {
                            if (sys.FileSystem.isDirectory(path + '/' + entry)) {
                                deleteRecursively(path + '/' + entry);
                                sys.FileSystem.deleteDirectory(path + '/' + entry);
                            } else {
                                sys.FileSystem.deleteFile(path + '/' + entry);
                            };
                        };
                    } else {
                        sys.FileSystem.deleteFile(path);
                    };
                };
            } #else null #end;
        };
        #if (sys || hxnodejs) {
            try {
                if (!sys.FileSystem.exists(_path)) return go._internal.errors.Errors_new_.new_("file not found");
                if (sys.FileSystem.isDirectory(_path)) {
                    deleteRecursively(_path);
                    sys.FileSystem.deleteDirectory(_path);
                } else {
                    sys.FileSystem.deleteFile(_path);
                };
            } catch(e) {
                return go._internal.errors.Errors_new_.new_(e.details());
            };
        } #else null #end;
        return null;
    }
