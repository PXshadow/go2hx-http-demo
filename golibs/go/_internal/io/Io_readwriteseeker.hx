package go._internal.io;
import go._internal.errors.Errors;
@:interface typedef ReadWriteSeeker = go.StructType & {
    public dynamic function read(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
    public dynamic function write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
    public dynamic function seek(_0:go.GoInt64, _1:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; };
};
