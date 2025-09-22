package go._internal.os;
@:structInit @:using(go._internal.os.Os_t_filestat_static_extension.T_fileStat_static_extension) @:using(go._internal.os.Os_t_filestat_static_extension.T_fileStat_static_extension) class T_fileStat {
    public var _name : go.GoString = "";
    public var _size : go.GoInt64 = 0;
    public var _mode : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
    public var _modTime : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var _sys : go._internal.syscall.Syscall_stat_t.Stat_t = ({} : go._internal.syscall.Syscall_stat_t.Stat_t);
    public function new(?_name:go.GoString, ?_size:go.GoInt64, ?_mode:go._internal.io.fs.Fs_filemode.FileMode, ?_modTime:go._internal.time.Time_time.Time, ?_sys:go._internal.syscall.Syscall_stat_t.Stat_t) {
        if (_name != null) this._name = _name;
        if (_size != null) this._size = _size;
        if (_mode != null) this._mode = _mode;
        if (_modTime != null) this._modTime = _modTime;
        if (_sys != null) this._sys = _sys;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_size", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_mode", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_filemodedotfilemode.__type__godot_internaldotiodotfsdotFs_filemodedotFileMode }, optional : false }, { name : "_modTime", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "_sys", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_stat_tdotstat_t.__type__godot_internaldotsyscalldotSyscall_stat_tdotStat_t }, optional : false }])));
    public function __copy__() {
        return new T_fileStat(_name, _size, _mode, _modTime, _sys);
    }
}
