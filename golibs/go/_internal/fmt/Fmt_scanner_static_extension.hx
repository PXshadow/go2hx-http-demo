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
@:keep class Scanner_static_extension {
    @:interfacetypeffun
    static public function scan(t:go._internal.fmt.Fmt_scanner.Scanner, _state:go._internal.fmt.Fmt_scanstate.ScanState, _verb:go.GoInt32):go.Error return t.scan(_state, _verb);
}
