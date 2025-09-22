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
function fprintf(_w:go._internal.io.Io_writer.Writer, _format:go.GoString, _a:haxe.Rest<go.AnyInterface>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _a = new go.Slice<go.AnyInterface>(_a.length, 0, ..._a);
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _p = go._internal.fmt.Fmt__newprinter._newPrinter();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L224"
        _p._doPrintf(_format?.__copy__(), _a);
        {
            var __tmp__ = _w.write((@:checkr _p ?? throw "null pointer dereference")._buf);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L226"
        _p._free();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L227"
        return { _0 : _n, _1 : _err };
    }
