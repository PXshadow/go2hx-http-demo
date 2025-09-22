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
function unmarshal(_b:go.Slice<go.GoUInt8>, _val:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _rest = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1093"
        return ({
            @:explicitConversion final __tmp__ = go._internal.encoding.asn1.Asn1_unmarshalwithparams.unmarshalWithParams(_b, _val, (go.Go.str() : go.GoString)?.__copy__());
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
