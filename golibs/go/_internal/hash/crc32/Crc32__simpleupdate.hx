package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _simpleUpdate(_crc:go.GoUInt32, _tab:go.Ref<go._internal.hash.crc32.Crc32_table.Table>, _p:go.Slice<go.GoUInt8>):go.GoUInt32 {
        _crc = (-1 ^ _crc);
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L44"
        if (_p != null) for (__0 => _v in _p) {
            _crc = (_tab[(((_crc : go.GoUInt8) ^ _v : go.GoUInt8) : go.GoInt)] ^ ((_crc >> (8i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L47"
        return (-1 ^ _crc);
    }
