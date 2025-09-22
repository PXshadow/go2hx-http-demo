package go._internal.os;
function lstat(_name:go.GoString):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } {
        #if (sys || hxnodejs) {
            if (!sys.FileSystem.exists(_name)) return { _0 : null, _1 : go._internal.errors.Errors_new_.new_("readFile " + _name + ": no such file or directory") };
        } #else null #end;
        return { _0 : go.Go.asInterface(new go._internal.os.Os_t_filestat.T_fileStat(_name)), _1 : null };
    }
