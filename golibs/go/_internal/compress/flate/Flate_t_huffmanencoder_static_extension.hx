package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_huffmanEncoder_asInterface) class T_huffmanEncoder_static_extension {
    @:keep
    @:tdfield
    static public function _generate( _h:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _freq:go.Slice<go.GoInt32>, _maxBits:go.GoInt32):Void {
        @:recv var _h:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L273"
        if ((@:checkr _h ?? throw "null pointer dereference")._freqcache == null) {
            (@:checkr _h ?? throw "null pointer dereference")._freqcache = (new go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>((287 : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((287 : go.GoInt).toBasic() > 0 ? (287 : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.compress.flate.Flate_t_literalnode.T_literalNode)]) : go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>);
        };
        var _list = ((@:checkr _h ?? throw "null pointer dereference")._freqcache.__slice__(0, ((_freq.length) + (1 : go.GoInt) : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>);
        var _count = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L283"
        if (_freq != null) for (_i => _f in _freq) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L284"
            if (_f != ((0 : go.GoInt32))) {
                _list[(_count : go.GoInt)] = (new go._internal.compress.flate.Flate_t_literalnode.T_literalNode((_i : go.GoUInt16), _f) : go._internal.compress.flate.Flate_t_literalnode.T_literalNode);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L286"
                _count++;
            } else {
                (@:checkr _h ?? throw "null pointer dereference")._codes[(_i : go.GoInt)]._len = (0 : go.GoUInt16);
            };
        };
        _list = (_list.__slice__(0, _count) : go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L293"
        if ((_count <= (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L296"
            if (_list != null) for (_i => _node in _list) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L298"
                (@:checkr _h ?? throw "null pointer dereference")._codes[(_node._literal : go.GoInt)]._set((_i : go.GoUInt16), (1 : go.GoUInt16));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L300"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L302"
        (@:checkr _h ?? throw "null pointer dereference")._lfs._sort(_list);
        var _bitCount = _h._bitCounts(_list, _maxBits);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L307"
        _h._assignEncodingAndSize(_bitCount, _list);
    }
    @:keep
    @:tdfield
    static public function _assignEncodingAndSize( _h:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _bitCount:go.Slice<go.GoInt32>, _list:go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>):Void {
        @:recv var _h:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> = _h;
        var _code = ((0 : go.GoUInt16) : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L248"
        if (_bitCount != null) for (_n => _bits in _bitCount) {
            _code = (_code << ((1i64 : go.GoUInt64)) : go.GoUInt16);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L250"
            if (((_n == (0 : go.GoInt)) || (_bits == (0 : go.GoInt32)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L251"
                continue;
            };
            var _chunk = (_list.__slice__(((_list.length) - (_bits : go.GoInt) : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L259"
            (@:checkr _h ?? throw "null pointer dereference")._lns._sort(_chunk);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L260"
            if (_chunk != null) for (__0 => _node in _chunk) {
                (@:checkr _h ?? throw "null pointer dereference")._codes[(_node._literal : go.GoInt)] = ({ _code : go._internal.compress.flate.Flate__reversebits._reverseBits(_code, (_n : go.GoUInt8)), _len : (_n : go.GoUInt16) } : go._internal.compress.flate.Flate_t_hcode.T_hcode);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L262"
                _code++;
            };
            _list = (_list.__slice__((0 : go.GoInt), ((_list.length) - (_bits : go.GoInt) : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>);
        };
    }
    @:keep
    @:tdfield
    static public function _bitCounts( _h:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _list:go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>, _maxBits:go.GoInt32):go.Slice<go.GoInt32> {
        @:recv var _h:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L133"
        if ((_maxBits >= (16 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L134"
            throw new go.AnyInterface(("flate: maxBits too large" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _n = (_list.length : go.GoInt32);
        _list = (_list.__slice__((0 : go.GoInt), (_n + (1 : go.GoInt32) : go.GoInt32)) : go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>);
        _list[(_n : go.GoInt)] = go._internal.compress.flate.Flate__maxnode._maxNode()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L142"
        if ((_maxBits > (_n - (1 : go.GoInt32) : go.GoInt32) : Bool)) {
            _maxBits = (_n - (1 : go.GoInt32) : go.GoInt32);
        };
        var _levels:go.GoArray<go._internal.compress.flate.Flate_t_levelinfo.T_levelInfo> = new go.GoArray<go._internal.compress.flate.Flate_t_levelinfo.T_levelInfo>(16, 16, ...[for (i in 0 ... (16 > 16 ? 16 : 16 : go.GoInt).toBasic()) ({} : go._internal.compress.flate.Flate_t_levelinfo.T_levelInfo)]);
        var _leafCounts:go.GoArray<go.GoArray<go.GoInt32>> = new go.GoArray<go.GoArray<go.GoInt32>>(16, 16, ...[for (i in 0 ... (16 > 16 ? 16 : 16 : go.GoInt).toBasic()) new go.GoArray<go.GoInt32>(16, 16).__setNumber32__()]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L157"
        {
            var _level = ((1 : go.GoInt32) : go.GoInt32);
            while ((_level <= _maxBits : Bool)) {
                _levels[(_level : go.GoInt)] = ({ _level : _level, _lastFreq : _list[(1 : go.GoInt)]._freq, _nextCharFreq : _list[(2 : go.GoInt)]._freq, _nextPairFreq : (_list[(0 : go.GoInt)]._freq + _list[(1 : go.GoInt)]._freq : go.GoInt32) } : go._internal.compress.flate.Flate_t_levelinfo.T_levelInfo);
_leafCounts[(_level : go.GoInt)][(_level : go.GoInt)] = (2 : go.GoInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L167"
                if (_level == ((1 : go.GoInt32))) {
                    _levels[(_level : go.GoInt)]._nextPairFreq = (2147483647 : go.GoInt32);
                };
                _level++;
            };
        };
        _levels[(_maxBits : go.GoInt)]._needed = (((2 : go.GoInt32) * _n : go.GoInt32) - (4 : go.GoInt32) : go.GoInt32);
        var _level = (_maxBits : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L176"
        while (true) {
            var _l = (go.Go.setRef(_levels[(_level : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_levelinfodott_levelinfo.__type__godot_internaldotcompressdotflatedotFlate_t_levelinfodotT_levelInfo })) : go.Ref<go._internal.compress.flate.Flate_t_levelinfo.T_levelInfo>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L178"
            if ((((@:checkr _l ?? throw "null pointer dereference")._nextPairFreq == (2147483647 : go.GoInt32)) && ((@:checkr _l ?? throw "null pointer dereference")._nextCharFreq == (2147483647 : go.GoInt32)) : Bool)) {
                (@:checkr _l ?? throw "null pointer dereference")._needed = (0 : go.GoInt32);
                _levels[((_level + (1 : go.GoInt32) : go.GoInt32) : go.GoInt)]._nextPairFreq = (2147483647 : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L185"
                _level++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L186"
                continue;
            };
            var _prevFreq = ((@:checkr _l ?? throw "null pointer dereference")._lastFreq : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L190"
            if (((@:checkr _l ?? throw "null pointer dereference")._nextCharFreq < (@:checkr _l ?? throw "null pointer dereference")._nextPairFreq : Bool)) {
                var _n = (_leafCounts[(_level : go.GoInt)][(_level : go.GoInt)] + (1 : go.GoInt32) : go.GoInt32);
                (@:checkr _l ?? throw "null pointer dereference")._lastFreq = (@:checkr _l ?? throw "null pointer dereference")._nextCharFreq;
                _leafCounts[(_level : go.GoInt)][(_level : go.GoInt)] = _n;
                (@:checkr _l ?? throw "null pointer dereference")._nextCharFreq = _list[(_n : go.GoInt)]._freq;
            } else {
                (@:checkr _l ?? throw "null pointer dereference")._lastFreq = (@:checkr _l ?? throw "null pointer dereference")._nextPairFreq;
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L203"
                (_leafCounts[(_level : go.GoInt)].__slice__(0, _level) : go.Slice<go.GoInt32>).__copyTo__((_leafCounts[((_level - (1 : go.GoInt32) : go.GoInt32) : go.GoInt)].__slice__(0, _level) : go.Slice<go.GoInt32>));
                _levels[(((@:checkr _l ?? throw "null pointer dereference")._level - (1 : go.GoInt32) : go.GoInt32) : go.GoInt)]._needed = (2 : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L207"
            {
                (@:checkr _l ?? throw "null pointer dereference")._needed--;
                if ((@:checkr _l ?? throw "null pointer dereference")._needed == ((0 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L212"
                    if ((@:checkr _l ?? throw "null pointer dereference")._level == (_maxBits)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L214"
                        break;
                    };
                    _levels[(((@:checkr _l ?? throw "null pointer dereference")._level + (1 : go.GoInt32) : go.GoInt32) : go.GoInt)]._nextPairFreq = (_prevFreq + (@:checkr _l ?? throw "null pointer dereference")._lastFreq : go.GoInt32);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L217"
                    _level++;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L220"
                    while ((_levels[((_level - (1 : go.GoInt32) : go.GoInt32) : go.GoInt)]._needed > (0 : go.GoInt32) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L221"
                        _level--;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L228"
        if (_leafCounts[(_maxBits : go.GoInt)][(_maxBits : go.GoInt)] != (_n)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L229"
            throw new go.AnyInterface(("leafCounts[maxBits][maxBits] != n" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _bitCount = ((@:checkr _h ?? throw "null pointer dereference")._bitCount.__slice__(0, (_maxBits + (1 : go.GoInt32) : go.GoInt32)) : go.Slice<go.GoInt32>);
        var _bits = (1 : go.GoInt);
        var _counts = (go.Go.setRef(_leafCounts[(_maxBits : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, 16) })) : go.Ref<go.GoArray<go.GoInt32>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L235"
        {
            var _level = (_maxBits : go.GoInt32);
            while ((_level > (0 : go.GoInt32) : Bool)) {
                _bitCount[(_bits : go.GoInt)] = (_counts[(_level : go.GoInt)] - _counts[((_level - (1 : go.GoInt32) : go.GoInt32) : go.GoInt)] : go.GoInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L239"
                _bits++;
                _level--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L241"
        return _bitCount;
    }
    @:keep
    @:tdfield
    static public function _bitLength( _h:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _freq:go.Slice<go.GoInt32>):go.GoInt {
        @:recv var _h:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> = _h;
        var _total:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L108"
        if (_freq != null) for (_i => _f in _freq) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L109"
            if (_f != ((0 : go.GoInt32))) {
                _total = (_total + (((_f : go.GoInt) * ((@:checkr _h ?? throw "null pointer dereference")._codes[(_i : go.GoInt)]._len : go.GoInt) : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L113"
        return _total;
    }
}
