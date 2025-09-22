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
function _isPrintable(_b:go.GoUInt8, _asterisk:go._internal.encoding.asn1.Asn1_t_asteriskflag.T_asteriskFlag, _ampersand:go._internal.encoding.asn1.Asn1_t_ampersandflag.T_ampersandFlag):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L434"
        return (((((((((((((97 : go.GoUInt8) <= _b : Bool) && (_b <= (122 : go.GoUInt8) : Bool) : Bool) || (((65 : go.GoUInt8) <= _b : Bool) && (_b <= (90 : go.GoUInt8) : Bool) : Bool) : Bool) || (((48 : go.GoUInt8) <= _b : Bool) && (_b <= (57 : go.GoUInt8) : Bool) : Bool) : Bool) || (((39 : go.GoUInt8) <= _b : Bool) && (_b <= (41 : go.GoUInt8) : Bool) : Bool) : Bool) || (((43 : go.GoUInt8) <= _b : Bool) && (_b <= (47 : go.GoUInt8) : Bool) : Bool) : Bool) || _b == ((32 : go.GoUInt8)) : Bool) || _b == ((58 : go.GoUInt8)) : Bool) || _b == ((61 : go.GoUInt8)) : Bool) || _b == ((63 : go.GoUInt8)) : Bool) || (((_asterisk : Bool) && (_b == (42 : go.GoUInt8)) : Bool)) : Bool) || (((_ampersand : Bool) && (_b == (38 : go.GoUInt8)) : Bool)) : Bool);
    }
