package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_normreader_static_extension.T_normReader_static_extension) @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_normreader_static_extension.T_normReader_static_extension) class T_normReader {
    public var _rb : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer = ({} : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer);
    public var _r : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var _inbuf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _outbuf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _bufStart : go.GoInt = 0;
    public var _lastBoundary : go.GoInt = 0;
    public var _err : go.Error = (null : go.Error);
    public function new(?_rb:_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer, ?_r:go._internal.io.Io_reader.Reader, ?_inbuf:go.Slice<go.GoUInt8>, ?_outbuf:go.Slice<go.GoUInt8>, ?_bufStart:go.GoInt, ?_lastBoundary:go.GoInt, ?_err:go.Error) {
        if (_rb != null) this._rb = _rb;
        if (_r != null) this._r = _r;
        if (_inbuf != null) this._inbuf = _inbuf;
        if (_outbuf != null) this._outbuf = _outbuf;
        if (_bufStart != null) this._bufStart = _bufStart;
        if (_lastBoundary != null) this._lastBoundary = _lastBoundary;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_rb", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_reorderbufferdott_reorderbuffer.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_reorderbufferdotT_reorderBuffer }, optional : false }, { name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }, { name : "_inbuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_outbuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_bufStart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_lastBoundary", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new T_normReader(_rb, _r, _inbuf, _outbuf, _bufStart, _lastBoundary, _err);
    }
}
