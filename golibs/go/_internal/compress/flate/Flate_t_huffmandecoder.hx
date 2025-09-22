package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_huffmandecoder_static_extension.T_huffmanDecoder_static_extension) @:using(go._internal.compress.flate.Flate_t_huffmandecoder_static_extension.T_huffmanDecoder_static_extension) class T_huffmanDecoder {
    public var _min : go.GoInt = 0;
    public var _chunks : go.GoArray<go.GoUInt32> = new go.GoArray<go.GoUInt32>(512, 512).__setNumber32__();
    public var _links : go.Slice<go.Slice<go.GoUInt32>> = (null : go.Slice<go.Slice<go.GoUInt32>>);
    public var _linkMask : go.GoUInt32 = 0;
    public function new(?_min:go.GoInt, ?_chunks:go.GoArray<go.GoUInt32>, ?_links:go.Slice<go.Slice<go.GoUInt32>>, ?_linkMask:go.GoUInt32) {
        if (_min != null) this._min = _min;
        if (_chunks != null) this._chunks = _chunks;
        if (_links != null) this._links = _links;
        if (_linkMask != null) this._linkMask = _linkMask;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_min", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_chunks", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, 512) }, optional : false }, { name : "_links", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }) }) }, optional : false }, { name : "_linkMask", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new T_huffmanDecoder(_min, _chunks, _links, _linkMask);
    }
}
