package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function count(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L57"
        if ((_sep.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L58"
            return (go._internal.unicode.utf8.Utf8_runecount.runeCount(_s) + (1 : go.GoInt) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L60"
        if ((_sep.length) == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L61"
            return go._internal.internal.bytealg.Bytealg_count.count(_s, _sep[(0 : go.GoInt)]);
        };
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L64"
        while (true) {
            var _i = (go._internal.bytes.Bytes_index.index(_s, _sep) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L66"
            if (_i == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L67"
                return _n;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L69"
            _n++;
            _s = (_s.__slice__((_i + (_sep.length) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
    }
