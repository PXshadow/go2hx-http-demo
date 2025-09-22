package go._internal.io;
import go._internal.errors.Errors;
@:interface typedef ByteScanner = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function unreadByte():go.Error;
    public dynamic function readByte():{ var _0 : go.GoUInt8; var _1 : go.Error; };
};
