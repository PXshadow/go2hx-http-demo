package go._internal.os;
@:keep @:allow(go._internal.os.Os.T_dirFS_asInterface) class T_dirFS_static_extension {
    @:keep
    @:tdfield
    static public function _join( _dir:go._internal.os.Os_t_dirfs.T_dirFS, _name:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } throw "T_dirFS:os._join is not yet implemented";
    @:keep
    @:tdfield
    static public function stat( _dir:go._internal.os.Os_t_dirfs.T_dirFS, _name:go.GoString):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } {
        #if (sys || hxnodejs) {
            if (!sys.FileSystem.exists(_dir)) return { _0 : null, _1 : go._internal.errors.Errors_new_.new_("readFile " + _dir + ": no such file or directory") };
        } #else null #end;
        return { _0 : go.Go.asInterface(new go._internal.os.Os_t_filestat.T_fileStat(_dir)), _1 : null };
    }
    @:keep
    @:tdfield
    static public function readDir( _dir:go._internal.os.Os_t_dirfs.T_dirFS, _name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } {
        final fullname = haxe.io.Path.join([_dir, _name]);
        return go._internal.os.Os_readdir.readDir(fullname);
    }
    @:keep
    @:tdfield
    static public function readFile( _dir:go._internal.os.Os_t_dirfs.T_dirFS, _name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } throw "T_dirFS:os.readFile is not yet implemented";
    @:keep
    @:tdfield
    static public function open( _dir:go._internal.os.Os_t_dirfs.T_dirFS, _name:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; } {
        final fullname = haxe.io.Path.join([_dir, _name]);
        final obj = go._internal.os.Os_open.open(fullname);
        return { _0 : go.Go.asInterface(obj._0), _1 : obj._1 };
    }
}
