package go._internal.io;
import go._internal.errors.Errors;
@:interface typedef RuneScanner = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function unreadRune():go.Error;
    public dynamic function readRune():{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; };
};
