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
function sprint(_a:haxe.Rest<go.AnyInterface>):go.GoString {
        var _a = new go.Slice<go.AnyInterface>(_a.length, 0, ..._a);
        var _p = go._internal.fmt.Fmt__newprinter._newPrinter();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L279"
        _p._doPrint(_a);
        var _s = (((@:checkr _p ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L281"
        _p._free();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L282"
        return _s?.__copy__();
    }
