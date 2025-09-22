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
@:interface typedef ScanState = go.StructType & {
    /**
        * ReadRune reads the next rune (Unicode code point) from the input.
        * If invoked during Scanln, Fscanln, or Sscanln, ReadRune() will
        * return EOF after returning the first '\n' or when reading beyond
        * the specified width.
        
        
    **/
    @:interfacetypeffun
    public dynamic function readRune():{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; };
    /**
        * UnreadRune causes the next call to ReadRune to return the same rune.
        
        
    **/
    @:interfacetypeffun
    public dynamic function unreadRune():go.Error;
    /**
        * SkipSpace skips space in the input. Newlines are treated appropriately
        * for the operation being performed; see the package documentation
        * for more information.
        
        
    **/
    @:interfacetypeffun
    public dynamic function skipSpace():Void;
    /**
        * Token skips space in the input if skipSpace is true, then returns the
        * run of Unicode code points c satisfying f(c).  If f is nil,
        * !unicode.IsSpace(c) is used; that is, the token will hold non-space
        * characters. Newlines are treated appropriately for the operation being
        * performed; see the package documentation for more information.
        * The returned slice points to shared data that may be overwritten
        * by the next call to Token, a call to a Scan function using the ScanState
        * as input, or when the calling Scan method returns.
        
        
    **/
    @:interfacetypeffun
    public dynamic function token(_skipSpace:Bool, _f:go.GoInt32 -> Bool):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    /**
        * Width returns the value of the width option and whether it has been set.
        * The unit is Unicode code points.
        
        
    **/
    @:interfacetypeffun
    public dynamic function width():{ var _0 : go.GoInt; var _1 : Bool; };
    /**
        * Because ReadRune is implemented by the interface, Read should never be
        * called by the scanning routines and a valid implementation of
        * ScanState may choose always to return an error from Read.
        
        
    **/
    @:interfacetypeffun
    public dynamic function read(_buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
};
