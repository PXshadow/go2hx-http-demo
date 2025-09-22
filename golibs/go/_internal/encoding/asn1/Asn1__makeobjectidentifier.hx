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
function _makeObjectIdentifier(_oid:go.Slice<go.GoInt>):{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } {
        var _e = (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L306"
        if (((((_oid.length) < (2 : go.GoInt) : Bool) || (_oid[(0 : go.GoInt)] > (2 : go.GoInt) : Bool) : Bool) || (((_oid[(0 : go.GoInt)] < (2 : go.GoInt) : Bool) && (_oid[(1 : go.GoInt)] >= (40 : go.GoInt) : Bool) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L307"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("invalid object identifier" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError) };
                _e = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L310"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : go.Go.asInterface((_oid : go._internal.encoding.asn1.Asn1_t_oidencoder.T_oidEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_oidencoderdott_oidencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_oidencoderdotT_oidEncoder), _1 : (null : go.Error) };
            _e = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
