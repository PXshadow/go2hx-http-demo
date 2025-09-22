package go._internal.io;
import go._internal.errors.Errors;
class T_pipe_asInterface {
    @:keep
    public dynamic function _writeCloseError():go.Error return @:_0 __self__.value._writeCloseError();
    @:keep
    public dynamic function _readCloseError():go.Error return @:_0 __self__.value._readCloseError();
    @:keep
    public dynamic function _closeWrite(_err:go.Error):go.Error return @:_0 __self__.value._closeWrite(_err);
    @:keep
    public dynamic function _write(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._write(_b);
    @:keep
    public dynamic function _closeRead(_err:go.Error):go.Error return @:_0 __self__.value._closeRead(_err);
    @:keep
    public dynamic function _read(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._read(_b);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.io.Io_t_pipepointer.T_pipePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
