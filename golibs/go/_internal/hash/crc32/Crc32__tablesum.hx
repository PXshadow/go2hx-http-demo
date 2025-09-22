package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _tableSum(_t:go.Ref<go._internal.hash.crc32.Crc32_table.Table>):go.GoUInt32 {
        var _a:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1024, 1024).__setNumber32__();
        var _b = (_a.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L259"
        if (({
            final value = _t;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L260"
            if (_t != null) for (__0 => _x in _t) {
                _b = go._internal.hash.crc32.Crc32__appenduint32._appendUint32(_b, _x);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L264"
        return go._internal.hash.crc32.Crc32_checksumieee.checksumIEEE(_b);
    }
