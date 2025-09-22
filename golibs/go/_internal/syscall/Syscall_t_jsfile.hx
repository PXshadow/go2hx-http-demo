package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_t_jsfile_static_extension.T_jsFile_static_extension) @:using(go._internal.syscall.Syscall_t_jsfile_static_extension.T_jsFile_static_extension) class T_jsFile {
    public var _path : go.GoString = "";
    public var _entries : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _dirIdx : go.GoInt = 0;
    public var _pos : go.GoInt64 = 0;
    public var _seeked : Bool = false;
    public function new(?_path:go.GoString, ?_entries:go.Slice<go.GoString>, ?_dirIdx:go.GoInt, ?_pos:go.GoInt64, ?_seeked:Bool) {
        if (_path != null) this._path = _path;
        if (_entries != null) this._entries = _entries;
        if (_dirIdx != null) this._dirIdx = _dirIdx;
        if (_pos != null) this._pos = _pos;
        if (_seeked != null) this._seeked = _seeked;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_path", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_entries", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }, { name : "_dirIdx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_pos", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_seeked", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_jsFile(_path, _entries, _dirIdx, _pos, _seeked);
    }
}
