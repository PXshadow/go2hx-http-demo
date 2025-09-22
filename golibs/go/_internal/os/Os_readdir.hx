package go._internal.os;
function readDir(_name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } {
        #if (js && !hxnodejs) {
            throw "readDir not supported on this target";
        } #else null #end;
        #if (sys || hxnodejs) {
            final name = _name;
            final paths = sys.FileSystem.readDirectory(name);
            final dirs = new go.Slice<go._internal.os.Os_direntry.DirEntry>(paths.length, paths.length);
            for (i in 0 ... paths.length) {
                dirs[i] = cast go.Go.asInterface(new go._internal.os.Os_t_filestat.T_fileStat(paths[i]));
            };
            return { _0 : dirs, _1 : null };
        } #else null #end;
    }
