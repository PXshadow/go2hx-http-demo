package go._internal.encoding.pem;
import go._internal.bytes.Bytes;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
function _getLine(_data:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; } {
        var _line = (null : go.Slice<go.GoUInt8>), _rest = (null : go.Slice<go.GoUInt8>);
        var _i = (go._internal.bytes.Bytes_indexbyte.indexByte(_data, (10 : go.GoUInt8)) : go.GoInt);
        var _j:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L43"
        if ((_i < (0 : go.GoInt) : Bool)) {
            _i = (_data.length);
            _j = _i;
        } else {
            _j = (_i + (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L48"
            if (((_i > (0 : go.GoInt) : Bool) && (_data[(_i - (1 : go.GoInt) : go.GoInt)] == (13 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L49"
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L52"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; } = { _0 : go._internal.bytes.Bytes_trimright.trimRight((_data.__slice__((0 : go.GoInt), _i) : go.Slice<go.GoUInt8>), (" \t" : go.GoString)), _1 : (_data.__slice__(_j) : go.Slice<go.GoUInt8>) };
            _line = __tmp__._0;
            _rest = __tmp__._1;
            __tmp__;
        };
    }
