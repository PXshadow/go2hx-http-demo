package go._internal.os;
@:structInit @:using(go._internal.os.Os_t_rawconn_static_extension.T_rawConn_static_extension) @:using(go._internal.os.Os_t_rawconn_static_extension.T_rawConn_static_extension) class T_rawConn {
    public var _file : go.Ref<go._internal.os.Os_file.File> = (null : go.Ref<go._internal.os.Os_file.File>);
    public function new(?_file:go.Ref<go._internal.os.Os_file.File>) {
        if (_file != null) this._file = _file;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_file", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile }) }, optional : false }])));
    public function __copy__() {
        return new T_rawConn(_file);
    }
}
