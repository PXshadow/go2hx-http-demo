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
function fscanf(_r:go._internal.io.Io_reader.Reader, _format:go.GoString, _a:haxe.Rest<go.AnyInterface>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _a = new go.Slice<go.AnyInterface>(_a.length, 0, ..._a);
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var __tmp__ = go._internal.fmt.Fmt__newscanstate._newScanState(_r, false, false), _s:go.Ref<go._internal.fmt.Fmt_t_ss.T_ss> = __tmp__._0, _old:go._internal.fmt.Fmt_t_ssave.T_ssave = __tmp__._1;
        {
            var __tmp__ = _s._doScanf(_format?.__copy__(), _a);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L144"
        _s._free(_old?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L145"
        return { _0 : _n, _1 : _err };
    }
