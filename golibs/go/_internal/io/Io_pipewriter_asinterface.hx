package go._internal.io;
import go._internal.errors.Errors;
class PipeWriter_asInterface {
    @:keep
    public dynamic function closeWithError(_err:go.Error):go.Error return @:_0 __self__.value.closeWithError(_err);
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function write(_data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_data);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.io.Io_pipewriterpointer.PipeWriterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
