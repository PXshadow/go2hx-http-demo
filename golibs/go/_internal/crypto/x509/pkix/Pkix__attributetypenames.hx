package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
var _attributeTypeNames : go.GoMap<go.GoString, go.GoString> = ({
        final x = new go.GoMap.GoStringMap<go.GoString>();
        x.__defaultValue__ = () -> ("" : go.GoString);
        x.set(("2.5.4.6" : go.GoString), ("C" : go.GoString));
x.set(("2.5.4.10" : go.GoString), ("O" : go.GoString));
x.set(("2.5.4.11" : go.GoString), ("OU" : go.GoString));
x.set(("2.5.4.3" : go.GoString), ("CN" : go.GoString));
x.set(("2.5.4.5" : go.GoString), ("SERIALNUMBER" : go.GoString));
x.set(("2.5.4.7" : go.GoString), ("L" : go.GoString));
x.set(("2.5.4.8" : go.GoString), ("ST" : go.GoString));
x.set(("2.5.4.9" : go.GoString), ("STREET" : go.GoString));
x.set(("2.5.4.17" : go.GoString), ("POSTALCODE" : go.GoString));
        x;
    } : go.GoMap<go.GoString, go.GoString>);
