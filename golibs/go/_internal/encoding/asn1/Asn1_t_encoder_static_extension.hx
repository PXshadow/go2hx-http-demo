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
@:keep class T_encoder_static_extension {
    @:interfacetypeffun
    static public function encode(t:go._internal.encoding.asn1.Asn1_t_encoder.T_encoder, _dst:go.Slice<go.GoUInt8>):Void t.encode(_dst);
    @:interfacetypeffun
    static public function len(t:go._internal.encoding.asn1.Asn1_t_encoder.T_encoder):go.GoInt return t.len();
}
