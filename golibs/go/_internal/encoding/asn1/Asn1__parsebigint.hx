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
function _parseBigInt(_bytes:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L136"
        {
            var _err = (go._internal.encoding.asn1.Asn1__checkinteger._checkInteger(_bytes) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L137"
                return { _0 : null, _1 : _err };
            };
        };
        var _ret = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L140"
        if ((((_bytes.length) > (0 : go.GoInt) : Bool) && ((_bytes[(0 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) == (128 : go.GoUInt8)) : Bool)) {
            var _notBytes = (new go.Slice<go.GoUInt8>((_bytes.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L143"
            if (_notBytes != null) for (_i => _ in _notBytes) {
                _notBytes[(_i : go.GoInt)] = (-1 ^ _bytes[(_i : go.GoInt)]);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L146"
            _ret.setBytes(_notBytes);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L147"
            _ret.add(_ret, go._internal.encoding.asn1.Asn1__bigone._bigOne);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L148"
            _ret.neg(_ret);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L149"
            return { _0 : _ret, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L151"
        _ret.setBytes(_bytes);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L152"
        return { _0 : _ret, _1 : (null : go.Error) };
    }
