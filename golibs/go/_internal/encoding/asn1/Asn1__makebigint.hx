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
function _makeBigInt(_n:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L198"
        if (({
            final value = _n;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L199"
            return { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("empty integer" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L202"
        if ((_n.sign() < (0 : go.GoInt) : Bool)) {
            var _nMinus1 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).neg(_n);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L208"
            _nMinus1.sub(_nMinus1, go._internal.encoding.asn1.Asn1__bigone._bigOne);
            var _bytes = _nMinus1.bytes();
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L210"
            if (_bytes != null) for (_i => _ in _bytes) {
                _bytes[(_i : go.GoInt)] = (_bytes[(_i : go.GoInt)] ^ ((255 : go.GoUInt8)) : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L213"
            if (((_bytes.length == (0 : go.GoInt)) || ((_bytes[(0 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) == (0 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L214"
                return { _0 : go.Go.asInterface(((new go.Slice<go._internal.encoding.asn1.Asn1_t_encoder.T_encoder>(2, 2, ...[go._internal.encoding.asn1.Asn1__byteffencoder._byteFFEncoder, go.Go.asInterface((_bytes : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder)]) : go.Slice<go._internal.encoding.asn1.Asn1_t_encoder.T_encoder>) : go._internal.encoding.asn1.Asn1_t_multiencoder.T_multiEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_multiencoderdott_multiencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_multiencoderdotT_multiEncoder), _1 : (null : go.Error) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L216"
            return { _0 : go.Go.asInterface((_bytes : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder), _1 : (null : go.Error) };
        } else if (_n.sign() == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L219"
            return { _0 : go._internal.encoding.asn1.Asn1__byte00encoder._byte00Encoder, _1 : (null : go.Error) };
        } else {
            var _bytes = _n.bytes();
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L222"
            if ((((_bytes.length) > (0 : go.GoInt) : Bool) && ((_bytes[(0 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) != (0 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L225"
                return { _0 : go.Go.asInterface(((new go.Slice<go._internal.encoding.asn1.Asn1_t_encoder.T_encoder>(2, 2, ...[go._internal.encoding.asn1.Asn1__byte00encoder._byte00Encoder, go.Go.asInterface((_bytes : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder)]) : go.Slice<go._internal.encoding.asn1.Asn1_t_encoder.T_encoder>) : go._internal.encoding.asn1.Asn1_t_multiencoder.T_multiEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_multiencoderdott_multiencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_multiencoderdotT_multiEncoder), _1 : (null : go.Error) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L227"
            return { _0 : go.Go.asInterface((_bytes : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder), _1 : (null : go.Error) };
        };
    }
