package go._internal.sync.atomic_;
@:keep @:allow(go._internal.sync.atomic_.Atomic_.Value_asInterface) class Value_static_extension {
    @:keep
    @:tdfield
    static public function compareAndSwap( _v:go.Ref<go._internal.sync.atomic_.Atomic__value.Value>, _old:go.AnyInterface, _new_:go.AnyInterface):Bool {
        @:recv var _v:go.Ref<go._internal.sync.atomic_.Atomic__value.Value> = _v;
        trace("funclit");
        throw "not implemented: compareAndSwap";
    }
    @:keep
    @:tdfield
    static public function swap( _v:go.Ref<go._internal.sync.atomic_.Atomic__value.Value>, _new_:go.AnyInterface):go.AnyInterface {
        @:recv var _v:go.Ref<go._internal.sync.atomic_.Atomic__value.Value> = _v;
        trace("funclit");
        throw "not implemented: swap";
    }
    @:keep
    @:tdfield
    static public function store( _v:go.Ref<go._internal.sync.atomic_.Atomic__value.Value>, _val:go.AnyInterface):Void {
        go.Go.globalMutex.acquire();
        @:privateAccess _v._v = _val;
        go.Go.globalMutex.release();
    }
    @:keep
    @:tdfield
    static public function load( _v:go.Ref<go._internal.sync.atomic_.Atomic__value.Value>):go.AnyInterface {
        return @:privateAccess _v._v;
    }
}
