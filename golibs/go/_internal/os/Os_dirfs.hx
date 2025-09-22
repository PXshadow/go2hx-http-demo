package go._internal.os;
function dirFS(_dir:go.GoString):go._internal.io.fs.Fs_fs.FS {
        return go.Go.asInterface((_dir : go._internal.os.Os_t_dirfs.T_dirFS));
    }
