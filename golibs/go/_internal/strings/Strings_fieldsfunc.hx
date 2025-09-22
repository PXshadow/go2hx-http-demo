package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function fieldsFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.Slice<go.GoString> {
        {};
        var _spans = (new go.Slice<go._internal.strings.Strings_t_fieldsfunc___localname___span_9921.T_fieldsFunc___localname___span_9921>((0 : go.GoInt).toBasic(), (32 : go.GoInt), ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > (32 : go.GoInt) ? (0 : go.GoInt).toBasic() : (32 : go.GoInt) : go.GoInt).toBasic()) ({} : go._internal.strings.Strings_t_fieldsfunc___localname___span_9921.T_fieldsFunc___localname___span_9921)]) : go.Slice<go._internal.strings.Strings_t_fieldsfunc___localname___span_9921.T_fieldsFunc___localname___span_9921>);
        var _start = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L402"
        if (_s != null) for (_end => _rune in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L403"
            if (_f(_rune)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L404"
                if ((_start >= (0 : go.GoInt) : Bool)) {
                    _spans = (_spans.__append__((new go._internal.strings.Strings_t_fieldsfunc___localname___span_9921.T_fieldsFunc___localname___span_9921(_start, _end) : go._internal.strings.Strings_t_fieldsfunc___localname___span_9921.T_fieldsFunc___localname___span_9921)) : go.Slice<go._internal.strings.Strings_t_fieldsfunc___localname___span_9921.T_fieldsFunc___localname___span_9921>);
                    _start = (-1 ^ _start);
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L412"
                if ((_start < (0 : go.GoInt) : Bool)) {
                    _start = _end;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L419"
        if ((_start >= (0 : go.GoInt) : Bool)) {
            _spans = (_spans.__append__((new go._internal.strings.Strings_t_fieldsfunc___localname___span_9921.T_fieldsFunc___localname___span_9921(_start, (_s.length)) : go._internal.strings.Strings_t_fieldsfunc___localname___span_9921.T_fieldsFunc___localname___span_9921)) : go.Slice<go._internal.strings.Strings_t_fieldsfunc___localname___span_9921.T_fieldsFunc___localname___span_9921>);
        };
        var _a = (new go.Slice<go.GoString>((_spans.length : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L425"
        if (_spans != null) for (_i => _span in _spans) {
            _a[(_i : go.GoInt)] = (_s.__slice__(_span._start, _span._end) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L429"
        return _a;
    }
