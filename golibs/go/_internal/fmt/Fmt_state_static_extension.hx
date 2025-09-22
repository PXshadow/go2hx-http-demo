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
@:keep class State_static_extension {
    @:interfacetypeffun
    static public function flag(t:go._internal.fmt.Fmt_state.State, _c:go.GoInt):Bool return t.flag(_c);
    @:interfacetypeffun
    static public function precision(t:go._internal.fmt.Fmt_state.State):{ var _0 : go.GoInt; var _1 : Bool; } return t.precision();
    @:interfacetypeffun
    static public function width(t:go._internal.fmt.Fmt_state.State):{ var _0 : go.GoInt; var _1 : Bool; } return t.width();
    @:interfacetypeffun
    static public function write(t:go._internal.fmt.Fmt_state.State, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return t.write(_b);
}
