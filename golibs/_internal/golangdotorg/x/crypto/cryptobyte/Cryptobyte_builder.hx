package _internal.golangdotorg.x.crypto.cryptobyte;
import go._internal.math.big.Big;
import go._internal.fmt.Fmt;
import go._internal.encoding.asn1.Asn1;
import go._internal.errors.Errors;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
@:structInit @:using(_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder_static_extension.Builder_static_extension) @:using(_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder_static_extension.Builder_static_extension) class Builder {
    public var _err : go.Error = (null : go.Error);
    public var _result : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _fixedSize : Bool = false;
    public var _child : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = (null : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>);
    public var _offset : go.GoInt = 0;
    public var _pendingLenLen : go.GoInt = 0;
    public var _pendingIsASN1 : Bool = false;
    public var _inContinuation : go.Pointer<Bool> = (null : go.Pointer<Bool>);
    public function new(?_err:go.Error, ?_result:go.Slice<go.GoUInt8>, ?_fixedSize:Bool, ?_child:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, ?_offset:go.GoInt, ?_pendingLenLen:go.GoInt, ?_pendingIsASN1:Bool, ?_inContinuation:go.Pointer<Bool>) {
        if (_err != null) this._err = _err;
        if (_result != null) this._result = _result;
        if (_fixedSize != null) this._fixedSize = _fixedSize;
        if (_child != null) this._child = _child;
        if (_offset != null) this._offset = _offset;
        if (_pendingLenLen != null) this._pendingLenLen = _pendingLenLen;
        if (_pendingIsASN1 != null) this._pendingIsASN1 = _pendingIsASN1;
        if (_inContinuation != null) this._inContinuation = _inContinuation;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_result", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_fixedSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_child", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_builderdotbuilder.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_builderdotBuilder }) }, optional : false }, { name : "_offset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_pendingLenLen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_pendingIsASN1", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_inContinuation", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Builder(_err, _result, _fixedSize, _child, _offset, _pendingLenLen, _pendingIsASN1, _inContinuation);
    }
}
