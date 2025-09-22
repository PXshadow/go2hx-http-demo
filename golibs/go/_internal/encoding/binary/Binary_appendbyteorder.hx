package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:interface typedef AppendByteOrder = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function appendUint16(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt16):go.Slice<go.GoUInt8>;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function appendUint32(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt32):go.Slice<go.GoUInt8>;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function appendUint64(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt64):go.Slice<go.GoUInt8>;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function string():go.GoString;
};
