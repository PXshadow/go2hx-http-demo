package go._internal.sync.atomic_;
@:structInit @:using(go._internal.sync.atomic_.Atomic__value_static_extension.Value_static_extension) @:using(go._internal.sync.atomic_.Atomic__value_static_extension.Value_static_extension) class Value {
    public var _v : go.AnyInterface = (null : go.AnyInterface);
    public function new(?_v:go.AnyInterface) {
        if (_v != null) this._v = _v;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_v", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }])));
    public function __copy__() {
        return new Value(_v);
    }
}
