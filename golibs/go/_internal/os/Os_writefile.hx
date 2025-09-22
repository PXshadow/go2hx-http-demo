package go._internal.os;
function writeFile(_name:go.GoString, _data:go.Slice<go.GoUInt8>, _perm:go._internal.io.fs.Fs_filemode.FileMode):go.Error {
        return #if (sys || hxnodejs) {
            if (!sys.FileSystem.exists(_name)) {
                return go._internal.errors.Errors_new_.new_("writeFile " + _name + ": no such file or directory");
            } else {
                try {
                    sys.io.File.saveBytes(_name, _data.toBytes());
                    return null;
                } catch(e) {
                    return null;
                };
            };
        } #else null #end;
    }
