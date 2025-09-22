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
@:structInit @:using(go._internal.encoding.asn1.Asn1_t_taggedencoder_static_extension.T_taggedEncoder_static_extension) @:using(go._internal.encoding.asn1.Asn1_t_taggedencoder_static_extension.T_taggedEncoder_static_extension) class T_taggedEncoder {
    public var _scratch : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(8, 8).__setNumber32__();
    public var _tag : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder = (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder);
    public var _body : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder = (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder);
    public function new(?_scratch:go.GoArray<go.GoUInt8>, ?_tag:go._internal.encoding.asn1.Asn1_t_encoder.T_encoder, ?_body:go._internal.encoding.asn1.Asn1_t_encoder.T_encoder) {
        if (_scratch != null) this._scratch = _scratch;
        if (_tag != null) this._tag = _tag;
        if (_body != null) this._body = _body;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_scratch", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 8) }, optional : false }, { name : "_tag", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_encoderdott_encoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_encoderdotT_encoder }, optional : false }, { name : "_body", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_encoderdott_encoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_encoderdotT_encoder }, optional : false }])));
    public function __copy__() {
        return new T_taggedEncoder(_scratch, _tag, _body);
    }
}
