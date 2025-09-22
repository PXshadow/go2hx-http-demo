package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function fieldsFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.Slice<go.Slice<go.GoUInt8>> {
        {};
        var _spans = (new go.Slice<go._internal.bytes.Bytes_t_fieldsfunc___localname___span_11914.T_fieldsFunc___localname___span_11914>((0 : go.GoInt).toBasic(), (32 : go.GoInt), ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > (32 : go.GoInt) ? (0 : go.GoInt).toBasic() : (32 : go.GoInt) : go.GoInt).toBasic()) ({} : go._internal.bytes.Bytes_t_fieldsfunc___localname___span_11914.T_fieldsFunc___localname___span_11914)]) : go.Slice<go._internal.bytes.Bytes_t_fieldsfunc___localname___span_11914.T_fieldsFunc___localname___span_11914>);
        var _start = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L493"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _size = (1 : go.GoInt);
                var _r = (_s[(_i : go.GoInt)] : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L496"
                if ((_r >= (128 : go.GoInt32) : Bool)) {
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_s.__slice__(_i) : go.Slice<go.GoUInt8>));
                        _r = @:tmpset0 __tmp__._0;
                        _size = @:tmpset0 __tmp__._1;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L499"
                if (_f(_r)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L500"
                    if ((_start >= (0 : go.GoInt) : Bool)) {
                        _spans = (_spans.__append__((new go._internal.bytes.Bytes_t_fieldsfunc___localname___span_11914.T_fieldsFunc___localname___span_11914(_start, _i) : go._internal.bytes.Bytes_t_fieldsfunc___localname___span_11914.T_fieldsFunc___localname___span_11914)) : go.Slice<go._internal.bytes.Bytes_t_fieldsfunc___localname___span_11914.T_fieldsFunc___localname___span_11914>);
                        _start = (-1 : go.GoInt);
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L505"
                    if ((_start < (0 : go.GoInt) : Bool)) {
                        _start = _i;
                    };
                };
                _i = (_i + (_size) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L513"
        if ((_start >= (0 : go.GoInt) : Bool)) {
            _spans = (_spans.__append__((new go._internal.bytes.Bytes_t_fieldsfunc___localname___span_11914.T_fieldsFunc___localname___span_11914(_start, (_s.length)) : go._internal.bytes.Bytes_t_fieldsfunc___localname___span_11914.T_fieldsFunc___localname___span_11914)) : go.Slice<go._internal.bytes.Bytes_t_fieldsfunc___localname___span_11914.T_fieldsFunc___localname___span_11914>);
        };
        var _a = (new go.Slice<go.Slice<go.GoUInt8>>((_spans.length : go.GoInt).toBasic(), 0) : go.Slice<go.Slice<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L519"
        if (_spans != null) for (_i => _span in _spans) {
            _a[(_i : go.GoInt)] = (_s.__slice__(_span._start, _span._end, _span._end) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L523"
        return _a;
    }
