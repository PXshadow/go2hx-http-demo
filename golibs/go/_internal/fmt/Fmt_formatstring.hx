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
function formatString(_state:go._internal.fmt.Fmt_state.State, _verb:go.GoInt32):go.GoString {
        var _tmp:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        var _b = ((_tmp.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((37 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L84"
        if ((" +-#0" : go.GoString) != null) for (__0 => _c in (" +-#0" : go.GoString)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L85"
            if (_state.flag((_c : go.GoInt))) {
                _b = (_b.__append__((_c : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L89"
        {
            var __tmp__ = _state.width(), _w:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                _b = go._internal.strconv.Strconv_appendint.appendInt(_b, (_w : go.GoInt64), (10 : go.GoInt));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L92"
        {
            var __tmp__ = _state.precision(), _p:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                _b = (_b.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _b = go._internal.strconv.Strconv_appendint.appendInt(_b, (_p : go.GoInt64), (10 : go.GoInt));
            };
        };
        _b = go._internal.unicode.utf8.Utf8_appendrune.appendRune(_b, _verb);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L97"
        return (_b : go.GoString)?.__copy__();
    }
