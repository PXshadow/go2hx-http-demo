package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
class Location_asInterface {
    @:keep
    public dynamic function _lookupName(_name:go.GoString, _unix:go.GoInt64):{ var _0 : go.GoInt; var _1 : Bool; } return @:_0 __self__.value._lookupName(_name, _unix);
    @:keep
    public dynamic function _firstZoneUsed():Bool return @:_0 __self__.value._firstZoneUsed();
    @:keep
    public dynamic function _lookupFirstZone():go.GoInt return @:_0 __self__.value._lookupFirstZone();
    @:keep
    public dynamic function _lookup(_sec:go.GoInt64):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoInt64; var _3 : go.GoInt64; var _4 : Bool; } return @:_0 __self__.value._lookup(_sec);
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function _get():go.Ref<go._internal.time.Time_location.Location> return @:_0 __self__.value._get();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.time.Time_locationpointer.LocationPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
