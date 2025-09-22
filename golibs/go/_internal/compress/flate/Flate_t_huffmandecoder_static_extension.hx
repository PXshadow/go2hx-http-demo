package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_huffmanDecoder_asInterface) class T_huffmanDecoder_static_extension {
    @:keep
    @:tdfield
    static public function _init( _h:go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>, _lengths:go.Slice<go.GoInt>):Bool {
        @:recv var _h:go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder> = _h;
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L122"
        if ((@:checkr _h ?? throw "null pointer dereference")._min != ((0 : go.GoInt))) {
            {
                var __tmp__ = (new go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder() : go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder);
                var x = (_h : go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder);
                x._min = __tmp__?._min;
                x._chunks = __tmp__?._chunks;
                x._links = __tmp__?._links;
                x._linkMask = __tmp__?._linkMask;
            };
        };
        var _count:go.GoArray<go.GoInt> = new go.GoArray<go.GoInt>(16, 16).__setNumber32__();
        var _min:go.GoInt = (0 : go.GoInt), _max:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L130"
        if (_lengths != null) for (__0 => _n in _lengths) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L131"
            if (_n == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L132"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L134"
            if (((_min == (0 : go.GoInt)) || (_n < _min : Bool) : Bool)) {
                _min = _n;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L137"
            if ((_n > _max : Bool)) {
                _max = _n;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L140"
            _count[(_n : go.GoInt)]++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L150"
        if (_max == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L151"
            return true;
        };
        var _code = (0 : go.GoInt);
        var _nextcode:go.GoArray<go.GoInt> = new go.GoArray<go.GoInt>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L156"
        {
            var _i = (_min : go.GoInt);
            while ((_i <= _max : Bool)) {
                _code = (_code << ((1i64 : go.GoUInt64)) : go.GoInt);
_nextcode[(_i : go.GoInt)] = _code;
_code = (_code + (_count[(_i : go.GoInt)]) : go.GoInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L167"
        if (((_code != ((1 : go.GoInt) << (_max : go.GoUInt) : go.GoInt)) && !(((_code == (1 : go.GoInt)) && (_max == (1 : go.GoInt)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L168"
            return false;
        };
        (@:checkr _h ?? throw "null pointer dereference")._min = _min;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L172"
        if ((_max > (9 : go.GoInt) : Bool)) {
            var _numLinks = ((1 : go.GoInt) << (((_max : go.GoUInt) - (9u32 : go.GoUInt) : go.GoUInt)) : go.GoInt);
            (@:checkr _h ?? throw "null pointer dereference")._linkMask = ((_numLinks - (1 : go.GoInt) : go.GoInt) : go.GoUInt32);
            var _link = (_nextcode[(10 : go.GoInt)] >> (1i64 : go.GoUInt64) : go.GoInt);
            (@:checkr _h ?? throw "null pointer dereference")._links = (new go.Slice<go.Slice<go.GoUInt32>>(((512 : go.GoInt) - _link : go.GoInt).toBasic(), 0) : go.Slice<go.Slice<go.GoUInt32>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L179"
            {
                var _j = (_link : go.GoUInt);
                while ((_j < (512u32 : go.GoUInt) : Bool)) {
                    var _reverse = (go._internal.math.bits.Bits_reverse16.reverse16((_j : go.GoUInt16)) : go.GoInt);
_reverse = (_reverse >> ((7u32 : go.GoUInt)) : go.GoInt);
var _off = (_j - (_link : go.GoUInt) : go.GoUInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L183"
                    if ((false && ((@:checkr _h ?? throw "null pointer dereference")._chunks[(_reverse : go.GoInt)] != (0u32 : go.GoUInt32)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L184"
                        throw new go.AnyInterface(("impossible: overwriting existing chunk" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    };
(@:checkr _h ?? throw "null pointer dereference")._chunks[(_reverse : go.GoInt)] = (((_off << (4i64 : go.GoUInt64) : go.GoUInt) | (10u32 : go.GoUInt) : go.GoUInt) : go.GoUInt32);
(@:checkr _h ?? throw "null pointer dereference")._links[(_off : go.GoInt)] = (new go.Slice<go.GoUInt32>((_numLinks : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt32>);
                    _j++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L191"
        if (_lengths != null) for (_i => _n in _lengths) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L192"
            if (_n == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L193"
                continue;
            };
            var _code = (_nextcode[(_n : go.GoInt)] : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L196"
            _nextcode[(_n : go.GoInt)]++;
            var _chunk = (((_i << (4i64 : go.GoUInt64) : go.GoInt) | _n : go.GoInt) : go.GoUInt32);
            var _reverse = (go._internal.math.bits.Bits_reverse16.reverse16((_code : go.GoUInt16)) : go.GoInt);
            _reverse = (_reverse >> ((((16 : go.GoInt) - _n : go.GoInt) : go.GoUInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L200"
            if ((_n <= (9 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L201"
                {
                    var _off = (_reverse : go.GoInt);
                    while ((_off < ((@:checkr _h ?? throw "null pointer dereference")._chunks.length) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L207"
                        if ((false && ((@:checkr _h ?? throw "null pointer dereference")._chunks[(_off : go.GoInt)] != (0u32 : go.GoUInt32)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L208"
                            throw new go.AnyInterface(("impossible: overwriting existing chunk" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                        };
(@:checkr _h ?? throw "null pointer dereference")._chunks[(_off : go.GoInt)] = _chunk;
                        _off = (_off + (((1 : go.GoInt) << (_n : go.GoUInt) : go.GoInt)) : go.GoInt);
                    };
                };
            } else {
                var _j = (_reverse & (511 : go.GoInt) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L214"
                if ((false && (((@:checkr _h ?? throw "null pointer dereference")._chunks[(_j : go.GoInt)] & (15u32 : go.GoUInt32) : go.GoUInt32) != (10u32 : go.GoUInt32)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L217"
                    throw new go.AnyInterface(("impossible: not an indirect chunk" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
                var _value = ((@:checkr _h ?? throw "null pointer dereference")._chunks[(_j : go.GoInt)] >> (4i64 : go.GoUInt64) : go.GoUInt32);
                var _linktab = (@:checkr _h ?? throw "null pointer dereference")._links[(_value : go.GoInt)];
                _reverse = (_reverse >> ((9i64 : go.GoUInt64)) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L222"
                {
                    var _off = (_reverse : go.GoInt);
                    while ((_off < (_linktab.length) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L223"
                        if ((false && (_linktab[(_off : go.GoInt)] != (0u32 : go.GoUInt32)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L224"
                            throw new go.AnyInterface(("impossible: overwriting existing chunk" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                        };
_linktab[(_off : go.GoInt)] = _chunk;
                        _off = (_off + (((1 : go.GoInt) << ((_n - (9 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoInt)) : go.GoInt);
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L231"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L235"
            for (_i => _chunk in (@:checkr _h ?? throw "null pointer dereference")._chunks.__copy__()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L236"
                if (_chunk == ((0u32 : go.GoUInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L240"
                    if (((_code == (1 : go.GoInt)) && ((_i % (2 : go.GoInt) : go.GoInt) == (1 : go.GoInt)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L241"
                        continue;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L243"
                    throw new go.AnyInterface(("impossible: missing chunk" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L246"
            if ((@:checkr _h ?? throw "null pointer dereference")._links != null) for (__1 => _linktab in (@:checkr _h ?? throw "null pointer dereference")._links) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L247"
                if (_linktab != null) for (__2 => _chunk in _linktab) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L248"
                    if (_chunk == ((0u32 : go.GoUInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L249"
                        throw new go.AnyInterface(("impossible: missing chunk" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L255"
        return true;
    }
}
