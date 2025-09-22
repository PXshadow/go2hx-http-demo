package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function index(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.GoInt {
        var _n = (_sep.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1264"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1266"
            return (0 : go.GoInt);
        } else if (_n == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1268"
            return go._internal.bytes.Bytes_indexbyte.indexByte(_s, _sep[(0 : go.GoInt)]);
        } else if (_n == ((_s.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1270"
            if (go._internal.bytes.Bytes_equal.equal(_sep, _s)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1271"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1273"
            return (-1 : go.GoInt);
        } else if ((_n > (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1275"
            return (-1 : go.GoInt);
        } else if ((_n <= go._internal.internal.bytealg.Bytealg_maxlen.maxLen : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1278"
            if (((_s.length) <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1279"
                return go._internal.internal.bytealg.Bytealg_index.index(_s, _sep);
            };
            var _c0 = (_sep[(0 : go.GoInt)] : go.GoUInt8);
            var _c1 = (_sep[(1 : go.GoInt)] : go.GoUInt8);
            var _i = (0 : go.GoInt);
            var _t = (((_s.length) - _n : go.GoInt) + (1 : go.GoInt) : go.GoInt);
            var _fails = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1286"
            while ((_i < _t : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1287"
                if (_s[(_i : go.GoInt)] != (_c0)) {
                    var _o = (go._internal.bytes.Bytes_indexbyte.indexByte((_s.__slice__((_i + (1 : go.GoInt) : go.GoInt), _t) : go.Slice<go.GoUInt8>), _c0) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1291"
                    if ((_o < (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1292"
                        return (-1 : go.GoInt);
                    };
                    _i = (_i + ((_o + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1296"
                if (((_s[(_i + (1 : go.GoInt) : go.GoInt)] == _c1) && go._internal.bytes.Bytes_equal.equal((_s.__slice__(_i, (_i + _n : go.GoInt)) : go.Slice<go.GoUInt8>), _sep) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1297"
                    return _i;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1299"
                _fails++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1300"
                _i++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1302"
                if ((_fails > go._internal.internal.bytealg.Bytealg_cutover.cutover(_i) : Bool)) {
                    var _r = (go._internal.internal.bytealg.Bytealg_index.index((_s.__slice__(_i) : go.Slice<go.GoUInt8>), _sep) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1304"
                    if ((_r >= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1305"
                        return (_r + _i : go.GoInt);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1307"
                    return (-1 : go.GoInt);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1310"
            return (-1 : go.GoInt);
        };
        var _c0 = (_sep[(0 : go.GoInt)] : go.GoUInt8);
        var _c1 = (_sep[(1 : go.GoInt)] : go.GoUInt8);
        var _i = (0 : go.GoInt);
        var _fails = (0 : go.GoInt);
        var _t = (((_s.length) - _n : go.GoInt) + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1317"
        while ((_i < _t : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1318"
            if (_s[(_i : go.GoInt)] != (_c0)) {
                var _o = (go._internal.bytes.Bytes_indexbyte.indexByte((_s.__slice__((_i + (1 : go.GoInt) : go.GoInt), _t) : go.Slice<go.GoUInt8>), _c0) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1320"
                if ((_o < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1321"
                    break;
                };
                _i = (_i + ((_o + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1325"
            if (((_s[(_i + (1 : go.GoInt) : go.GoInt)] == _c1) && go._internal.bytes.Bytes_equal.equal((_s.__slice__(_i, (_i + _n : go.GoInt)) : go.Slice<go.GoUInt8>), _sep) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1326"
                return _i;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1328"
            _i++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1329"
            _fails++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1330"
            if (((_fails >= ((4 : go.GoInt) + (_i >> (4i64 : go.GoUInt64) : go.GoInt) : go.GoInt) : Bool) && (_i < _t : Bool) : Bool)) {
                var _j = (go._internal.internal.bytealg.Bytealg_indexrabinkarpbytes.indexRabinKarpBytes((_s.__slice__(_i) : go.Slice<go.GoUInt8>), _sep) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1340"
                if ((_j < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1341"
                    return (-1 : go.GoInt);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1343"
                return (_i + _j : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L1346"
        return (-1 : go.GoInt);
    }
