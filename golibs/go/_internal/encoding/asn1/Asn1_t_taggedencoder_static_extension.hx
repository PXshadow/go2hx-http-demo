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
@:keep @:allow(go._internal.encoding.asn1.Asn1.T_taggedEncoder_asInterface) class T_taggedEncoder_static_extension {
    @:keep
    @:tdfield
    static public function encode( _t:go.Ref<go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder>, _dst:go.Slice<go.GoUInt8>):Void {
        @:recv var _t:go.Ref<go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L138"
        (@:checkr _t ?? throw "null pointer dereference")._tag.encode(_dst);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L139"
        (@:checkr _t ?? throw "null pointer dereference")._body.encode((_dst.__slice__((@:checkr _t ?? throw "null pointer dereference")._tag.len()) : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function len( _t:go.Ref<go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder>):go.GoInt {
        @:recv var _t:go.Ref<go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L134"
        return ((@:checkr _t ?? throw "null pointer dereference")._tag.len() + (@:checkr _t ?? throw "null pointer dereference")._body.len() : go.GoInt);
    }
}
