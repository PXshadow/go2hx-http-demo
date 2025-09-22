package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _simplePopulateTable(_poly:go.GoUInt32, _t:go.Ref<go._internal.hash.crc32.Crc32_table.Table>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L27"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (256 : go.GoInt) : Bool)) {
                var _crc = (_i : go.GoUInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L29"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < (8 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32_generic.go#L30"
                        if ((_crc & (1u32 : go.GoUInt32) : go.GoUInt32) == ((1u32 : go.GoUInt32))) {
                            _crc = (((_crc >> (1i64 : go.GoUInt64) : go.GoUInt32)) ^ _poly : go.GoUInt32);
                        } else {
                            _crc = (_crc >> ((1i64 : go.GoUInt64)) : go.GoUInt32);
                        };
                        _j++;
                    };
                };
_t[(_i : go.GoInt)] = _crc;
                _i++;
            };
        };
    }
