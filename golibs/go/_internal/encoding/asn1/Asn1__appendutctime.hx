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
function _appendUTCTime(_dst:go.Slice<go.GoUInt8>, _t:go._internal.time.Time_time.Time):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _ret = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        var _year = (_t.year() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L396"
        if ((((1950 : go.GoInt) <= _year : Bool) && (_year < (2000 : go.GoInt) : Bool) : Bool)) {
            _dst = go._internal.encoding.asn1.Asn1__appendtwodigits._appendTwoDigits(_dst, (_year - (1900 : go.GoInt) : go.GoInt));
        } else if ((((2000 : go.GoInt) <= _year : Bool) && (_year < (2050 : go.GoInt) : Bool) : Bool)) {
            _dst = go._internal.encoding.asn1.Asn1__appendtwodigits._appendTwoDigits(_dst, (_year - (2000 : go.GoInt) : go.GoInt));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L402"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("cannot represent time as UTCTime" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError) };
                _ret = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L405"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : go._internal.encoding.asn1.Asn1__appendtimecommon._appendTimeCommon(_dst, _t?.__copy__()), _1 : (null : go.Error) };
            _ret = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
