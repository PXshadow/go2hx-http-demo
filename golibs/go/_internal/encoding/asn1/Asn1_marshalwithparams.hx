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
function marshalWithParams(_val:go.AnyInterface, _params:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var __tmp__ = go._internal.encoding.asn1.Asn1__makefield._makeField(go._internal.reflect.Reflect_valueof.valueOf(_val)?.__copy__(), go._internal.encoding.asn1.Asn1__parsefieldparameters._parseFieldParameters(_params?.__copy__())?.__copy__()), _e:go._internal.encoding.asn1.Asn1_t_encoder.T_encoder = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L741"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L742"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var _b = (new go.Slice<go.GoUInt8>((_e.len() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L745"
        _e.encode(_b);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L746"
        return { _0 : _b, _1 : (null : go.Error) };
    }
