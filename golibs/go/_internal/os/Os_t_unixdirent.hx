package go._internal.os;
@:structInit @:using(go._internal.os.Os_t_unixdirent_static_extension.T_unixDirent_static_extension) @:using(go._internal.os.Os_t_unixdirent_static_extension.T_unixDirent_static_extension) class T_unixDirent {
    public var _parent : go.GoString = "";
    public var _name : go.GoString = "";
    public var _typ : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
    public var _info : go._internal.io.fs.Fs_fileinfo.FileInfo = (null : go._internal.io.fs.Fs_fileinfo.FileInfo);
    public function new(?_parent:go.GoString, ?_name:go.GoString, ?_typ:go._internal.io.fs.Fs_filemode.FileMode, ?_info:go._internal.io.fs.Fs_fileinfo.FileInfo) {
        if (_parent != null) this._parent = _parent;
        if (_name != null) this._name = _name;
        if (_typ != null) this._typ = _typ;
        if (_info != null) this._info = _info;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_parent", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_typ", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_filemodedotfilemode.__type__godot_internaldotiodotfsdotFs_filemodedotFileMode }, optional : false }, { name : "_info", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_fileinfodotfileinfo.__type__godot_internaldotiodotfsdotFs_fileinfodotFileInfo }, optional : false }])));
    public function __copy__() {
        return new T_unixDirent(_parent, _name, _typ, _info);
    }
}
