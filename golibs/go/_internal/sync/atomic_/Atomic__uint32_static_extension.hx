package go._internal.sync.atomic_;
@:keep @:allow(go._internal.sync.atomic_.Atomic_.Uint32_asInterface) class Uint32_static_extension {
    @:keep
    @:tdfield
    static public function add( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint32.Uint32>, _delta:go.GoUInt32):go.GoUInt32 {
        @:recv var _x:go.Ref<go._internal.sync.atomic_.Atomic__uint32.Uint32> = _x;
        trace("funclit");
        throw "not implemented: add";
    }
    @:keep
    @:tdfield
    static public function compareAndSwap( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint32.Uint32>, _old:go.GoUInt32, _new_:go.GoUInt32):Bool {
        go.Go.globalMutex.acquire();
        final b = _old == _new_;
        if (b) _x._v = _new_;
        go.Go.globalMutex.release();
        return b;
    }
    @:keep
    @:tdfield
    static public function swap( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint32.Uint32>, _new_:go.GoUInt32):go.GoUInt32 {
        @:recv var _x:go.Ref<go._internal.sync.atomic_.Atomic__uint32.Uint32> = _x;
        trace("funclit");
        throw "not implemented: swap";
    }
    @:keep
    @:tdfield
    static public function store( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint32.Uint32>, _val:go.GoUInt32):Void {
        @:recv var _x:go.Ref<go._internal.sync.atomic_.Atomic__uint32.Uint32> = _x;
    }
    @:keep
    @:tdfield
    static public function load( _x:go.Ref<go._internal.sync.atomic_.Atomic__uint32.Uint32>):go.GoUInt32 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _x._v;
        go.Go.globalMutex.release();
        return value;
    }
}
