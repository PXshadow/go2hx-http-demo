package go._internal.sync.atomic_;
@:keep @:allow(go._internal.sync.atomic_.Atomic_.Uint64_asInterface) class Uint64_static_extension {
    @:keep
    @:tdfield
    static public function add( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint64.Uint64>, _delta:go.GoUInt64):go.GoUInt64 {
        @:recv var _x:go.Ref<go._internal.sync.atomic_.Atomic__uint64.Uint64> = _x;
        trace("funclit");
        throw "not implemented: add";
    }
    @:keep
    @:tdfield
    static public function compareAndSwap( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint64.Uint64>, _old:go.GoUInt64, _new_:go.GoUInt64):Bool {
        go.Go.globalMutex.acquire();
        final b = _old == _new_;
        if (b) _x._v = _new_;
        go.Go.globalMutex.release();
        return b;
    }
    @:keep
    @:tdfield
    static public function swap( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint64.Uint64>, _new_:go.GoUInt64):go.GoUInt64 {
        @:recv var _x:go.Ref<go._internal.sync.atomic_.Atomic__uint64.Uint64> = _x;
        trace("funclit");
        throw "not implemented: swap";
    }
    @:keep
    @:tdfield
    static public function store( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint64.Uint64>, _val:go.GoUInt64):Void {
        @:recv var _x:go.Ref<go._internal.sync.atomic_.Atomic__uint64.Uint64> = _x;
    }
    @:keep
    @:tdfield
    static public function load( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint64.Uint64>):go.GoUInt64 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _x._v;
        go.Go.globalMutex.release();
        return value;
    }
}
