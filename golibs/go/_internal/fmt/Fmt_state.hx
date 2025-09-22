package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
@:interface typedef State = go.StructType & {
    /**
        * Write is the function to call to emit formatted output to be printed.
        
        
    **/
    @:interfacetypeffun
    public dynamic function write(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
    /**
        * Width returns the value of the width option and whether it has been set.
        
        
    **/
    @:interfacetypeffun
    public dynamic function width():{ var _0 : go.GoInt; var _1 : Bool; };
    /**
        * Precision returns the value of the precision option and whether it has been set.
        
        
    **/
    @:interfacetypeffun
    public dynamic function precision():{ var _0 : go.GoInt; var _1 : Bool; };
    /**
        * Flag reports whether the flag c, a character, has been set.
        
        
    **/
    @:interfacetypeffun
    public dynamic function flag(_c:go.GoInt):Bool;
};
