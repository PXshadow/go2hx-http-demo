package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function runes(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoInt32> {
        var _t = (new go.Slice<go.GoInt32>((go._internal.unicode.utf8.Utf8_runecount.runeCount(_s) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt32>);
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1115"
        while (((_s.length) > (0 : go.GoInt) : Bool)) {
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(_s), _r:go.GoInt32 = __tmp__._0, _l:go.GoInt = __tmp__._1;
            _t[(_i : go.GoInt)] = _r;
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1118"
            _i++;
            _s = (_s.__slice__(_l) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1121"
        return _t;
    }
