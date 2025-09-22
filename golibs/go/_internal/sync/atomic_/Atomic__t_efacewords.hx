package go._internal.sync.atomic_;
@:structInit @:using(go._internal.sync.atomic_.Atomic__t_efacewords_static_extension.T_efaceWords_static_extension) @:using(go._internal.sync.atomic_.Atomic__t_efacewords_static_extension.T_efaceWords_static_extension) class T_efaceWords {
    public var _typ : go._internal.unsafe.Unsafe.UnsafePointer = @:default_value_kind null;
    public var _data : go._internal.unsafe.Unsafe.UnsafePointer = @:default_value_kind null;
    public function new(?_typ:go._internal.unsafe.Unsafe.UnsafePointer, ?_data:go._internal.unsafe.Unsafe.UnsafePointer) {
        if (_typ != null) this._typ = _typ;
        if (_data != null) this._data = _data;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_typ", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, optional : false }, { name : "_data", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, optional : false }])));
    public function __copy__() {
        return new T_efaceWords(_typ, _data);
    }
}
