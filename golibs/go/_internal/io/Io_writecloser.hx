package go._internal.io;
import go._internal.errors.Errors;
@:interface typedef WriteCloser = go.StructType & {
    public dynamic function write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
    public dynamic function close():go.Error;
};
