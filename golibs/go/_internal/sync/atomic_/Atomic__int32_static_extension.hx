package go._internal.sync.atomic_;
@:keep @:allow(go._internal.sync.atomic_.Atomic_.Int32_asInterface) class Int32_static_extension {
    @:keep
    @:tdfield
    static public function add( _x:go.Ref<go._internal.sync.atomic_.Atomic__int32.Int32>, _delta:go.GoInt32):go.GoInt32 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _x._v += _delta;
        go.Go.globalMutex.release();
        return value;
    }
    @:keep
    @:tdfield
    static public function compareAndSwap( _x:go.Ref<go._internal.sync.atomic_.Atomic__int32.Int32>, _old:go.GoInt32, _new_:go.GoInt32):Bool {
        go.Go.globalMutex.acquire();
        final b = _old == _new_;
        if (b) _x._v = _new_;
        go.Go.globalMutex.release();
        return b;
    }
    @:keep
    @:tdfield
    static public function swap( _x:go.Ref<go._internal.sync.atomic_.Atomic__int32.Int32>, _new_:go.GoInt32):go.GoInt32 {
        @:recv var _x:go.Ref<go._internal.sync.atomic_.Atomic__int32.Int32> = _x;
        trace("funclit");
        throw "not implemented: swap";
    }
    @:keep
    @:tdfield
    static public function store( _x:go.Ref<go._internal.sync.atomic_.Atomic__int32.Int32>, _val:go.GoInt32):Void {
        go.Go.globalMutex.acquire();
        _x._v = _val;
        go.Go.globalMutex.release();
    }
    @:keep
    @:tdfield
    static public function load( _x:go.Ref<go._internal.sync.atomic_.Atomic__int32.Int32>):go.GoInt32 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _x._v;
        go.Go.globalMutex.release();
        return value;
    }
}
