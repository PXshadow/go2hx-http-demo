package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_huffmanencoder_static_extension.T_huffmanEncoder_static_extension) @:using(go._internal.compress.flate.Flate_t_huffmanencoder_static_extension.T_huffmanEncoder_static_extension) class T_huffmanEncoder {
    public var _codes : go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode> = (null : go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode>);
    public var _freqcache : go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode> = (null : go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>);
    public var _bitCount : go.GoArray<go.GoInt32> = new go.GoArray<go.GoInt32>(17, 17).__setNumber32__();
    public var _lns : go._internal.compress.flate.Flate_t_byliteral.T_byLiteral = (new go._internal.compress.flate.Flate_t_byliteral.T_byLiteral(0, 0) : go._internal.compress.flate.Flate_t_byliteral.T_byLiteral);
    public var _lfs : go._internal.compress.flate.Flate_t_byfreq.T_byFreq = (new go._internal.compress.flate.Flate_t_byfreq.T_byFreq(0, 0) : go._internal.compress.flate.Flate_t_byfreq.T_byFreq);
    public function new(?_codes:go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode>, ?_freqcache:go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>, ?_bitCount:go.GoArray<go.GoInt32>, ?_lns:go._internal.compress.flate.Flate_t_byliteral.T_byLiteral, ?_lfs:go._internal.compress.flate.Flate_t_byfreq.T_byFreq) {
        if (_codes != null) this._codes = _codes;
        if (_freqcache != null) this._freqcache = _freqcache;
        if (_bitCount != null) this._bitCount = _bitCount;
        if (_lns != null) this._lns = _lns;
        if (_lfs != null) this._lfs = _lfs;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_codes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_hcodedott_hcode.__type__godot_internaldotcompressdotflatedotFlate_t_hcodedotT_hcode }) }, optional : false }, { name : "_freqcache", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_literalnodedott_literalnode.__type__godot_internaldotcompressdotflatedotFlate_t_literalnodedotT_literalNode }) }, optional : false }, { name : "_bitCount", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, 17) }, optional : false }, { name : "_lns", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_byliteraldott_byliteral.__type__godot_internaldotcompressdotflatedotFlate_t_byliteraldotT_byLiteral }, optional : false }, { name : "_lfs", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_byfreqdott_byfreq.__type__godot_internaldotcompressdotflatedotFlate_t_byfreqdotT_byFreq }, optional : false }])));
    public function __copy__() {
        return new T_huffmanEncoder(_codes, _freqcache, _bitCount, _lns, _lfs);
    }
}
