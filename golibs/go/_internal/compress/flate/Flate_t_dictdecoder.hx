package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_dictdecoder_static_extension.T_dictDecoder_static_extension) @:using(go._internal.compress.flate.Flate_t_dictdecoder_static_extension.T_dictDecoder_static_extension) class T_dictDecoder {
    public var _hist : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _wrPos : go.GoInt = 0;
    public var _rdPos : go.GoInt = 0;
    public var _full : Bool = false;
    public function new(?_hist:go.Slice<go.GoUInt8>, ?_wrPos:go.GoInt, ?_rdPos:go.GoInt, ?_full:Bool) {
        if (_hist != null) this._hist = _hist;
        if (_wrPos != null) this._wrPos = _wrPos;
        if (_rdPos != null) this._rdPos = _rdPos;
        if (_full != null) this._full = _full;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_hist", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_wrPos", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_rdPos", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_full", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_dictDecoder(_hist, _wrPos, _rdPos, _full);
    }
}
