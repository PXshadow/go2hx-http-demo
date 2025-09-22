package go._internal.runtime.internal.atomic_;
class Uint32_asInterface {
    @:keep
    public dynamic function add(_delta:go.GoInt32):go.GoUInt32 return @:_0 __self__.value.add(_delta);
    @:keep
    public dynamic function or(_value:go.GoUInt32):Void @:_0 __self__.value.or(_value);
    @:keep
    public dynamic function and(_value:go.GoUInt32):Void @:_0 __self__.value.and(_value);
    @:keep
    public dynamic function swap(_value:go.GoUInt32):go.GoUInt32 return @:_0 __self__.value.swap(_value);
    @:keep
    public dynamic function compareAndSwapRelease(_old:go.GoUInt32, _new_:go.GoUInt32):Bool return @:_0 __self__.value.compareAndSwapRelease(_old, _new_);
    @:keep
    public dynamic function compareAndSwap(_old:go.GoUInt32, _new_:go.GoUInt32):Bool return @:_0 __self__.value.compareAndSwap(_old, _new_);
    @:keep
    public dynamic function storeRelease(_value:go.GoUInt32):Void @:_0 __self__.value.storeRelease(_value);
    @:keep
    public dynamic function store(_value:go.GoUInt32):Void @:_0 __self__.value.store(_value);
    @:keep
    public dynamic function loadAcquire():go.GoUInt32 return @:_0 __self__.value.loadAcquire();
    @:keep
    public dynamic function load():go.GoUInt32 return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.internal.atomic_.Atomic__uint32pointer.Uint32Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
