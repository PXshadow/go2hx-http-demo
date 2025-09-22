package go._internal.sync;
class T_entry_asInterface {
    @:keep
    public dynamic function _tryExpungeLocked():Bool return @:_0 __self__.value._tryExpungeLocked();
    @:keep
    public dynamic function _trySwap(_i:go.Pointer<go.AnyInterface>):{ var _0 : go.Pointer<go.AnyInterface>; var _1 : Bool; } return @:_0 __self__.value._trySwap(_i);
    @:keep
    public dynamic function _delete():{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value._delete();
    @:keep
    public dynamic function _tryLoadOrStore(_i:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; var _2 : Bool; } return @:_0 __self__.value._tryLoadOrStore(_i);
    @:keep
    public dynamic function _swapLocked(_i:go.Pointer<go.AnyInterface>):go.Pointer<go.AnyInterface> return @:_0 __self__.value._swapLocked(_i);
    @:keep
    public dynamic function _unexpungeLocked():Bool return @:_0 __self__.value._unexpungeLocked();
    @:keep
    public dynamic function _tryCompareAndSwap(_old:go.AnyInterface, _new_:go.AnyInterface):Bool return @:_0 __self__.value._tryCompareAndSwap(_old, _new_);
    @:keep
    public dynamic function _load():{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value._load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_t_entrypointer.T_entryPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
