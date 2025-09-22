package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:interface typedef ByteOrder = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function uint16(_0:go.Slice<go.GoUInt8>):go.GoUInt16;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function uint32(_0:go.Slice<go.GoUInt8>):go.GoUInt32;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function uint64(_0:go.Slice<go.GoUInt8>):go.GoUInt64;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function putUint16(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt16):Void;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function putUint32(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt32):Void;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function putUint64(_0:go.Slice<go.GoUInt8>, _1:go.GoUInt64):Void;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function string():go.GoString;
};
