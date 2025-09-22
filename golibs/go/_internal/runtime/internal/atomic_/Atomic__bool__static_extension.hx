package go._internal.runtime.internal.atomic_;
@:keep @:allow(go._internal.runtime.internal.atomic_.Atomic_.Bool__asInterface) class Bool__static_extension {
    @:keep
    @:tdfield
    static public function store( _b:go.Ref<go._internal.runtime.internal.atomic_.Atomic__bool_.Bool_>, _value:Bool):Void {
        @:recv var _b:go.Ref<go._internal.runtime.internal.atomic_.Atomic__bool_.Bool_> = _b;
        var _s = ((0 : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L176"
        if (_value) {
            _s = (1 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L179"
        (@:checkr _b ?? throw "null pointer dereference")._u.store(_s);
    }
    @:keep
    @:tdfield
    static public function load( _b:go.Ref<go._internal.runtime.internal.atomic_.Atomic__bool_.Bool_>):Bool {
        @:recv var _b:go.Ref<go._internal.runtime.internal.atomic_.Atomic__bool_.Bool_> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/types.go#L168"
        return (@:checkr _b ?? throw "null pointer dereference")._u.load() != ((0 : go.GoUInt8));
    }
}
