package go._internal.encoding.asn1;
import go._internal.math.big.Big;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.errors.Errors;
import go._internal.unicode.utf16.Utf16;
import go._internal.strings.Strings;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
import go._internal.bytes.Bytes;
function _appendFourDigits(_dst:go.Slice<go.GoUInt8>, _v:go.GoInt):go.Slice<go.GoUInt8> {
        var _bytes:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L359"
        for (_i => _ in _bytes.__copy__()) {
            _bytes[((3 : go.GoInt) - _i : go.GoInt)] = ((48 : go.GoUInt8) + ((_v % (10 : go.GoInt) : go.GoInt) : go.GoUInt8) : go.GoUInt8);
            _v = (_v / ((10 : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L363"
        return (_dst.__append__(...((_bytes.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
