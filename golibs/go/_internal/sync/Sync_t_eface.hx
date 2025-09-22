package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_eface_static_extension.T_eface_static_extension) @:using(go._internal.sync.Sync_t_eface_static_extension.T_eface_static_extension) class T_eface {
    public var _typ : go._internal.unsafe.Unsafe.UnsafePointer = @:default_value_kind null;
    public var _val : go._internal.unsafe.Unsafe.UnsafePointer = @:default_value_kind null;
    public function new(?_typ:go._internal.unsafe.Unsafe.UnsafePointer, ?_val:go._internal.unsafe.Unsafe.UnsafePointer) {
        if (_typ != null) this._typ = _typ;
        if (_val != null) this._val = _val;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_typ", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, optional : false }, { name : "_val", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, optional : false }])));
    public function __copy__() {
        return new T_eface(_typ, _val);
    }
}
