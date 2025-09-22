package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
class Scanner_asInterface {
    @:keep
    public dynamic function split(_split:go._internal.bufio.Bufio_splitfunc.SplitFunc):Void @:_0 __self__.value.split(_split);
    @:keep
    public dynamic function buffer(_buf:go.Slice<go.GoUInt8>, _max:go.GoInt):Void @:_0 __self__.value.buffer(_buf, _max);
    @:keep
    public dynamic function _setErr(_err:go.Error):Void @:_0 __self__.value._setErr(_err);
    @:keep
    public dynamic function _advance(_n:go.GoInt):Bool return @:_0 __self__.value._advance(_n);
    @:keep
    public dynamic function scan():Bool return @:_0 __self__.value.scan();
    @:keep
    public dynamic function text():go.GoString return @:_0 __self__.value.text();
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function err():go.Error return @:_0 __self__.value.err();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.bufio.Bufio_scannerpointer.ScannerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
