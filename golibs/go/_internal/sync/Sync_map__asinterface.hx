package go._internal.sync;
class Map__asInterface {
    @:keep
    public dynamic function _dirtyLocked():Void @:_0 __self__.value._dirtyLocked();
    @:keep
    public dynamic function _missLocked():Void @:_0 __self__.value._missLocked();
    @:keep
    public dynamic function range(_f:(go.AnyInterface, go.AnyInterface) -> Bool):Void @:_0 __self__.value.range(_f);
    @:keep
    public dynamic function compareAndDelete(_key:go.AnyInterface, _old:go.AnyInterface):Bool return @:_0 __self__.value.compareAndDelete(_key, _old);
    @:keep
    public dynamic function compareAndSwap(_key:go.AnyInterface, _old:go.AnyInterface, _new_:go.AnyInterface):Bool return @:_0 __self__.value.compareAndSwap(_key, _old, _new_);
    @:keep
    public dynamic function swap(_key:go.AnyInterface, _value:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value.swap(_key, _value);
    @:keep
    public dynamic function delete(_key:go.AnyInterface):Void @:_0 __self__.value.delete(_key);
    @:keep
    public dynamic function loadAndDelete(_key:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value.loadAndDelete(_key);
    @:keep
    public dynamic function loadOrStore(_key:go.AnyInterface, _value:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value.loadOrStore(_key, _value);
    @:keep
    public dynamic function store(_key:go.AnyInterface, _value:go.AnyInterface):Void @:_0 __self__.value.store(_key, _value);
    @:keep
    public dynamic function load(_key:go.AnyInterface):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value.load(_key);
    @:keep
    public dynamic function _loadReadOnly():go._internal.sync.Sync_t_readonly.T_readOnly return @:_0 __self__.value._loadReadOnly();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_map_pointer.Map_Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
