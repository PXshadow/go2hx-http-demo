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
function _canHaveDefaultValue(_k:go._internal.reflect.Reflect_kind.Kind):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L997"
        {
            final __value__ = _k;
            if (__value__ == ((2u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((3u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((4u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L999"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L1002"
        return false;
    }
