package _internal.golangdotorg.x.crypto.cryptobyte;
import go._internal.math.big.Big;
import go._internal.fmt.Fmt;
import go._internal.encoding.asn1.Asn1;
import go._internal.errors.Errors;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
class String__asInterface {
    @:keep
    public dynamic function empty():Bool return @:_0 __self__.value.empty();
    @:keep
    public dynamic function copyBytes(_out:go.Slice<go.GoUInt8>):Bool return @:_0 __self__.value.copyBytes(_out);
    @:keep
    public dynamic function readBytes(_out:go.Ref<go.Slice<go.GoUInt8>>, _n:go.GoInt):Bool return @:_0 __self__.value.readBytes(_out, _n);
    @:keep
    public dynamic function readUint24LengthPrefixed(_out:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>):Bool return @:_0 __self__.value.readUint24LengthPrefixed(_out);
    @:keep
    public dynamic function readUint16LengthPrefixed(_out:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>):Bool return @:_0 __self__.value.readUint16LengthPrefixed(_out);
    @:keep
    public dynamic function readUint8LengthPrefixed(_out:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>):Bool return @:_0 __self__.value.readUint8LengthPrefixed(_out);
    @:keep
    public dynamic function _readLengthPrefixed(_lenLen:go.GoInt, _outChild:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>):Bool return @:_0 __self__.value._readLengthPrefixed(_lenLen, _outChild);
    @:keep
    public dynamic function _readUnsigned(_out:go.Pointer<go.GoUInt32>, _length:go.GoInt):Bool return @:_0 __self__.value._readUnsigned(_out, _length);
    @:keep
    public dynamic function readUint64(_out:go.Pointer<go.GoUInt64>):Bool return @:_0 __self__.value.readUint64(_out);
    @:keep
    public dynamic function readUint32(_out:go.Pointer<go.GoUInt32>):Bool return @:_0 __self__.value.readUint32(_out);
    @:keep
    public dynamic function readUint24(_out:go.Pointer<go.GoUInt32>):Bool return @:_0 __self__.value.readUint24(_out);
    @:keep
    public dynamic function readUint16(_out:go.Pointer<go.GoUInt16>):Bool return @:_0 __self__.value.readUint16(_out);
    @:keep
    public dynamic function readUint8(_out:go.Pointer<go.GoUInt8>):Bool return @:_0 __self__.value.readUint8(_out);
    @:keep
    public dynamic function skip(_n:go.GoInt):Bool return @:_0 __self__.value.skip(_n);
    @:keep
    public dynamic function _read(_n:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._read(_n);
    @:keep
    public dynamic function _readASN1(_out:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>, _outTag:go.Pointer<_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag>, _skipHeader:Bool):Bool return @:_0 __self__.value._readASN1(_out, _outTag, _skipHeader);
    @:keep
    public dynamic function readOptionalASN1Boolean(_out:go.Pointer<Bool>, _defaultValue:Bool):Bool return @:_0 __self__.value.readOptionalASN1Boolean(_out, _defaultValue);
    @:keep
    public dynamic function readOptionalASN1OctetString(_out:go.Ref<go.Slice<go.GoUInt8>>, _outPresent:go.Pointer<Bool>, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Bool return @:_0 __self__.value.readOptionalASN1OctetString(_out, _outPresent, _tag);
    @:keep
    public dynamic function readOptionalASN1Integer(_out:go.AnyInterface, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag, _defaultValue:go.AnyInterface):Bool return @:_0 __self__.value.readOptionalASN1Integer(_out, _tag, _defaultValue);
    @:keep
    public dynamic function skipOptionalASN1(_tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Bool return @:_0 __self__.value.skipOptionalASN1(_tag);
    @:keep
    public dynamic function readOptionalASN1(_out:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>, _outPresent:go.Pointer<Bool>, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Bool return @:_0 __self__.value.readOptionalASN1(_out, _outPresent, _tag);
    @:keep
    public dynamic function skipASN1(_tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Bool return @:_0 __self__.value.skipASN1(_tag);
    @:keep
    public dynamic function peekASN1Tag(_tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Bool return @:_0 __self__.value.peekASN1Tag(_tag);
    @:keep
    public dynamic function readAnyASN1Element(_out:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>, _outTag:go.Pointer<_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag>):Bool return @:_0 __self__.value.readAnyASN1Element(_out, _outTag);
    @:keep
    public dynamic function readAnyASN1(_out:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>, _outTag:go.Pointer<_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag>):Bool return @:_0 __self__.value.readAnyASN1(_out, _outTag);
    @:keep
    public dynamic function readASN1Element(_out:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Bool return @:_0 __self__.value.readASN1Element(_out, _tag);
    @:keep
    public dynamic function readASN1(_out:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_.String_>, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Bool return @:_0 __self__.value.readASN1(_out, _tag);
    @:keep
    public dynamic function readASN1Bytes(_out:go.Ref<go.Slice<go.GoUInt8>>, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Bool return @:_0 __self__.value.readASN1Bytes(_out, _tag);
    @:keep
    public dynamic function readASN1BitStringAsBytes(_out:go.Ref<go.Slice<go.GoUInt8>>):Bool return @:_0 __self__.value.readASN1BitStringAsBytes(_out);
    @:keep
    public dynamic function readASN1BitString(_out:go.Ref<go._internal.encoding.asn1.Asn1_bitstring.BitString>):Bool return @:_0 __self__.value.readASN1BitString(_out);
    @:keep
    public dynamic function readASN1UTCTime(_out:go.Ref<go._internal.time.Time_time.Time>):Bool return @:_0 __self__.value.readASN1UTCTime(_out);
    @:keep
    public dynamic function readASN1GeneralizedTime(_out:go.Ref<go._internal.time.Time_time.Time>):Bool return @:_0 __self__.value.readASN1GeneralizedTime(_out);
    @:keep
    public dynamic function readASN1ObjectIdentifier(_out:go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>):Bool return @:_0 __self__.value.readASN1ObjectIdentifier(_out);
    @:keep
    public dynamic function _readBase128Int(_out:go.Pointer<go.GoInt>):Bool return @:_0 __self__.value._readBase128Int(_out);
    @:keep
    public dynamic function readASN1Enum(_out:go.Pointer<go.GoInt>):Bool return @:_0 __self__.value.readASN1Enum(_out);
    @:keep
    public dynamic function readASN1Int64WithTag(_out:go.Pointer<go.GoInt64>, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Bool return @:_0 __self__.value.readASN1Int64WithTag(_out, _tag);
    @:keep
    public dynamic function _readASN1Uint64(_out:go.Pointer<go.GoUInt64>):Bool return @:_0 __self__.value._readASN1Uint64(_out);
    @:keep
    public dynamic function _readASN1Int64(_out:go.Pointer<go.GoInt64>):Bool return @:_0 __self__.value._readASN1Int64(_out);
    @:keep
    public dynamic function _readASN1Bytes(_out:go.Ref<go.Slice<go.GoUInt8>>):Bool return @:_0 __self__.value._readASN1Bytes(_out);
    @:keep
    public dynamic function _readASN1BigInt(_out:go.Ref<go._internal.math.big.Big_int_.Int_>):Bool return @:_0 __self__.value._readASN1BigInt(_out);
    @:keep
    public dynamic function readASN1Integer(_out:go.AnyInterface):Bool return @:_0 __self__.value.readASN1Integer(_out);
    @:keep
    public dynamic function readASN1Boolean(_out:go.Pointer<Bool>):Bool return @:_0 __self__.value.readASN1Boolean(_out);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_string_pointer.String_Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
