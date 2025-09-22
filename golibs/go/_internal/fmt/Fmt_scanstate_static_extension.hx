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
@:keep class ScanState_static_extension {
    @:interfacetypeffun
    static public function read(t:go._internal.fmt.Fmt_scanstate.ScanState, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return t.read(_buf);
    @:interfacetypeffun
    static public function width(t:go._internal.fmt.Fmt_scanstate.ScanState):{ var _0 : go.GoInt; var _1 : Bool; } return t.width();
    @:interfacetypeffun
    static public function token(t:go._internal.fmt.Fmt_scanstate.ScanState, _skipSpace:Bool, _f:go.GoInt32 -> Bool):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return t.token(_skipSpace, _f);
    @:interfacetypeffun
    static public function skipSpace(t:go._internal.fmt.Fmt_scanstate.ScanState):Void t.skipSpace();
    @:interfacetypeffun
    static public function unreadRune(t:go._internal.fmt.Fmt_scanstate.ScanState):go.Error return t.unreadRune();
    @:interfacetypeffun
    static public function readRune(t:go._internal.fmt.Fmt_scanstate.ScanState):{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return t.readRune();
}
