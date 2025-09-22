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
function unmarshalWithParams(_b:go.Slice<go.GoUInt8>, _val:go.AnyInterface, _params:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _rest = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var _v = (go._internal.reflect.Reflect_valueof.valueOf(_val)?.__copy__() : go._internal.reflect.Reflect_value.Value);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1117"
        if (((_v.kind() != (22u32 : go._internal.reflect.Reflect_kind.Kind)) || _v.isNil() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1118"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go.Go.asInterface((go.Go.setRef((new go._internal.encoding.asn1.Asn1_t_invalidunmarshalerror.T_invalidUnmarshalError(go._internal.reflect.Reflect_typeof.typeOf(_val)) : go._internal.encoding.asn1.Asn1_t_invalidunmarshalerror.T_invalidUnmarshalError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_invalidunmarshalerrordott_invalidunmarshalerror.__type__godot_internaldotencodingdotasn1dotAsn1_t_invalidunmarshalerrordotT_invalidUnmarshalError })) : go.Ref<go._internal.encoding.asn1.Asn1_t_invalidunmarshalerror.T_invalidUnmarshalError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_invalidunmarshalerrordott_invalidunmarshalerror.__type__godot_internaldotencodingdotasn1dotAsn1_t_invalidunmarshalerrordotT_invalidUnmarshalError })) };
                _rest = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1__parsefield._parseField(_v.elem()?.__copy__(), _b, (0 : go.GoInt), go._internal.encoding.asn1.Asn1__parsefieldparameters._parseFieldParameters(_params?.__copy__())?.__copy__()), _offset:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1121"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1122"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
                _rest = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1124"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (_b.__slice__(_offset) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
            _rest = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
