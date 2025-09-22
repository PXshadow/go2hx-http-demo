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
@:keep class GoStringer_static_extension {
    @:interfacetypeffun
    static public function goString(t:go._internal.fmt.Fmt_gostringer.GoStringer):go.GoString return t.goString();
}
