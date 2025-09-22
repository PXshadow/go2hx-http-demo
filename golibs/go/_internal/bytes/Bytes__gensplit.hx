package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _genSplit(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>, _sepSave:go.GoInt, _n:go.GoInt):go.Slice<go.Slice<go.GoUInt8>> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L347"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L348"
            return (null : go.Slice<go.Slice<go.GoUInt8>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L350"
        if ((_sep.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L351"
            return go._internal.bytes.Bytes__explode._explode(_s, _n);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L353"
        if ((_n < (0 : go.GoInt) : Bool)) {
            _n = (go._internal.bytes.Bytes_count.count(_s, _sep) + (1 : go.GoInt) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L356"
        if ((_n > ((_s.length) + (1 : go.GoInt) : go.GoInt) : Bool)) {
            _n = ((_s.length) + (1 : go.GoInt) : go.GoInt);
        };
        var _a = (new go.Slice<go.Slice<go.GoUInt8>>((_n : go.GoInt).toBasic(), 0) : go.Slice<go.Slice<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L361"
        _n--;
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L363"
        while ((_i < _n : Bool)) {
            var _m = (go._internal.bytes.Bytes_index.index(_s, _sep) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L365"
            if ((_m < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L366"
                break;
            };
            _a[(_i : go.GoInt)] = (_s.__slice__(0, (_m + _sepSave : go.GoInt), (_m + _sepSave : go.GoInt)) : go.Slice<go.GoUInt8>);
            _s = (_s.__slice__((_m + (_sep.length) : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L370"
            _i++;
        };
        _a[(_i : go.GoInt)] = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L373"
        return (_a.__slice__(0, (_i + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.Slice<go.GoUInt8>>);
    }
