package go._internal.internal.godebug;
class T_runtimeStderr_asInterface {
    @:keep
    public dynamic function write(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_b);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.godebug.Godebug_t_runtimestderrpointer.T_runtimeStderrPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
