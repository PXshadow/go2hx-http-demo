package go._internal.os;
@:keep @:allow(go._internal.os.Os.T_fileStat_asInterface) class T_fileStat_static_extension {
    @:keep
    @:tdfield
    static public function sys( _fs:go.Ref<go._internal.os.Os_t_filestat.T_fileStat>):go.AnyInterface throw "T_fileStat:os.sys is not yet implemented";
    @:keep
    @:tdfield
    static public function modTime( _fs:go.Ref<go._internal.os.Os_t_filestat.T_fileStat>):go._internal.time.Time_time.Time {
        return go._internal.time.Time_now.now();
    }
    @:keep
    @:tdfield
    static public function mode( _fs:go.Ref<go._internal.os.Os_t_filestat.T_fileStat>):go._internal.io.fs.Fs_filemode.FileMode {
        #if (sys || hxnodejs) {
            return std.sys.FileSystem.stat(_fs._name).mode;
        } #else null #end;
        return 0;
    }
    @:keep
    @:tdfield
    static public function size( _fs:go.Ref<go._internal.os.Os_t_filestat.T_fileStat>):go.GoInt64 {
        #if (sys || hxnodejs) {
            return std.sys.FileSystem.stat(_fs._name).size;
        } #else null #end;
        return 0;
    }
    @:keep
    @:tdfield
    static public function isDir( _fs:go.Ref<go._internal.os.Os_t_filestat.T_fileStat>):Bool {
        #if (sys || hxnodejs) {
            return std.sys.FileSystem.isDirectory(_fs._name);
        } #else null #end;
        return false;
    }
    @:keep
    @:tdfield
    static public function name( _fs:go.Ref<go._internal.os.Os_t_filestat.T_fileStat>):go.GoString {
        return _fs._name;
    }
}
