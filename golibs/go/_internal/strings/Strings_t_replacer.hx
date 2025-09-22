package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:interface typedef T_replacer = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function replace(_s:go.GoString):go.GoString;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function writeString(_w:go._internal.io.Io_writer.Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; };
};
