package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.internal.abi.Abi.IntArgRegBitmap_asInterface) class IntArgRegBitmap_static_extension {
    @:keep
    @:tdfield
    static public function get( _b:go.Ref<go._internal.internal.abi.Abi_intargregbitmap.IntArgRegBitmap>, _i:go.GoInt):Bool {
        @:recv var _b:go.Ref<go._internal.internal.abi.Abi_intargregbitmap.IntArgRegBitmap> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/abi.go#L101"
        return (_b[(_i / (8 : go.GoInt) : go.GoInt)] & (((1 : go.GoUInt8) << ((_i % (8 : go.GoInt) : go.GoInt)) : go.GoUInt8)) : go.GoUInt8) != ((0 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function set( _b:go.Ref<go._internal.internal.abi.Abi_intargregbitmap.IntArgRegBitmap>, _i:go.GoInt):Void {
        @:recv var _b:go.Ref<go._internal.internal.abi.Abi_intargregbitmap.IntArgRegBitmap> = _b;
        _b[(_i / (8 : go.GoInt) : go.GoInt)] = (_b[(_i / (8 : go.GoInt) : go.GoInt)] | (((1 : go.GoUInt8) << ((_i % (8 : go.GoInt) : go.GoInt)) : go.GoUInt8)) : go.GoUInt8);
    }
}
