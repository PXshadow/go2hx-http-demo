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
function _makeGeneralizedTime(_t:go._internal.time.Time_time.Time):{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } {
        var _e = (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _err = (null : go.Error);
        var _dst = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (20 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1__appendgeneralizedtime._appendGeneralizedTime(_dst, _t?.__copy__());
            _dst = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L386"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L387"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : _err };
                _e = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L390"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : go.Go.asInterface((_dst : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder), _1 : (null : go.Error) };
            _e = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
