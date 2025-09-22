package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_huffmanBitWriter_asInterface) class T_huffmanBitWriter_static_extension {
    @:keep
    @:tdfield
    static public function _writeBlockHuff( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _eof:Bool, _input:go.Slice<go.GoUInt8>):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L619"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L620"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L624"
        if ((@:checkr _w ?? throw "null pointer dereference")._literalFreq != null) for (_i => _ in (@:checkr _w ?? throw "null pointer dereference")._literalFreq) {
            (@:checkr _w ?? throw "null pointer dereference")._literalFreq[(_i : go.GoInt)] = (0 : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L629"
        go._internal.compress.flate.Flate__histogram._histogram(_input, (@:checkr _w ?? throw "null pointer dereference")._literalFreq);
        (@:checkr _w ?? throw "null pointer dereference")._literalFreq[(256 : go.GoInt)] = (1 : go.GoInt32);
        {};
        (@:checkr _w ?? throw "null pointer dereference")._offsetFreq[(0 : go.GoInt)] = (1 : go.GoInt32);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L637"
        (@:checkr _w ?? throw "null pointer dereference")._literalEncoding._generate((@:checkr _w ?? throw "null pointer dereference")._literalFreq, (15 : go.GoInt32));
        var _numCodegens:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L645"
        _w._generateCodegen((257 : go.GoInt), (1 : go.GoInt), (@:checkr _w ?? throw "null pointer dereference")._literalEncoding, go._internal.compress.flate.Flate__huffoffset._huffOffset);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L646"
        (@:checkr _w ?? throw "null pointer dereference")._codegenEncoding._generate(((@:checkr _w ?? throw "null pointer dereference")._codegenFreq.__slice__(0) : go.Slice<go.GoInt32>), (7 : go.GoInt32));
        var __tmp__ = _w._dynamicSize((@:checkr _w ?? throw "null pointer dereference")._literalEncoding, go._internal.compress.flate.Flate__huffoffset._huffOffset, (0 : go.GoInt)), _size:go.GoInt = __tmp__._0, _numCodegens:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L650"
        {
            var __tmp__ = _w._storedSize(_input), _ssize:go.GoInt = __tmp__._0, _storable:Bool = __tmp__._1;
            if ((_storable && (_ssize < ((_size + (_size >> (4i64 : go.GoUInt64) : go.GoInt) : go.GoInt)) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L651"
                _w._writeStoredHeader((_input.length), _eof);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L652"
                _w._writeBytes(_input);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L653"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L657"
        _w._writeDynamicHeader((257 : go.GoInt), (1 : go.GoInt), _numCodegens, _eof);
        var _encoding = ((@:checkr (@:checkr _w ?? throw "null pointer dereference")._literalEncoding ?? throw "null pointer dereference")._codes.__slice__(0, (257 : go.GoInt)) : go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode>);
        var _n = ((@:checkr _w ?? throw "null pointer dereference")._nbytes : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L660"
        if (_input != null) for (__0 => _t in _input) {
            var _c = (_encoding[(_t : go.GoInt)] : go._internal.compress.flate.Flate_t_hcode.T_hcode);
            (@:checkr _w ?? throw "null pointer dereference")._bits = ((@:checkr _w ?? throw "null pointer dereference")._bits | (((_c._code : go.GoUInt64) << (@:checkr _w ?? throw "null pointer dereference")._nbits : go.GoUInt64)) : go.GoUInt64);
            (@:checkr _w ?? throw "null pointer dereference")._nbits = ((@:checkr _w ?? throw "null pointer dereference")._nbits + ((_c._len : go.GoUInt)) : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L665"
            if (((@:checkr _w ?? throw "null pointer dereference")._nbits < (48u32 : go.GoUInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L666"
                continue;
            };
            var _bits = ((@:checkr _w ?? throw "null pointer dereference")._bits : go.GoUInt64);
            (@:checkr _w ?? throw "null pointer dereference")._bits = ((@:checkr _w ?? throw "null pointer dereference")._bits >> ((48i64 : go.GoUInt64)) : go.GoUInt64);
            (@:checkr _w ?? throw "null pointer dereference")._nbits = ((@:checkr _w ?? throw "null pointer dereference")._nbits - ((48u32 : go.GoUInt)) : go.GoUInt);
            var _bytes = ((@:checkr _w ?? throw "null pointer dereference")._bytes.__slice__(_n, (_n + (6 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
            _bytes[(0 : go.GoInt)] = (_bits : go.GoUInt8);
            _bytes[(1 : go.GoInt)] = ((_bits >> (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(2 : go.GoInt)] = ((_bits >> (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(3 : go.GoInt)] = ((_bits >> (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(4 : go.GoInt)] = ((_bits >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(5 : go.GoInt)] = ((_bits >> (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _n = (_n + ((6 : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L680"
            if ((_n < (240 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L681"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L683"
            _w._write(((@:checkr _w ?? throw "null pointer dereference")._bytes.__slice__(0, _n) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L684"
            if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L685"
                return;
            };
            _n = (0 : go.GoInt);
        };
        (@:checkr _w ?? throw "null pointer dereference")._nbytes = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L690"
        _w._writeCode(_encoding[(256 : go.GoInt)]);
    }
    @:keep
    @:tdfield
    static public function _writeTokens( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _leCodes:go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode>, _oeCodes:go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode>):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L575"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L576"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L578"
        if (_tokens != null) for (__0 => _t in _tokens) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L579"
            if ((_t < (1073741824u32 : go._internal.compress.flate.Flate_t_token.T_token) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L580"
                _w._writeCode(_leCodes[(_t._literal() : go.GoInt)]);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L581"
                continue;
            };
            var _length = (_t._length() : go.GoUInt32);
            var _lengthCode = (go._internal.compress.flate.Flate__lengthcode._lengthCode(_length) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L586"
            _w._writeCode(_leCodes[((_lengthCode + (257u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)]);
            var _extraLengthBits = (go._internal.compress.flate.Flate__lengthextrabits._lengthExtraBits[(_lengthCode : go.GoInt)] : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L588"
            if ((_extraLengthBits > (0u32 : go.GoUInt) : Bool)) {
                var _extraLength = ((_length - go._internal.compress.flate.Flate__lengthbase._lengthBase[(_lengthCode : go.GoInt)] : go.GoUInt32) : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L590"
                _w._writeBits(_extraLength, _extraLengthBits);
            };
            var _offset = (_t._offset() : go.GoUInt32);
            var _offsetCode = (go._internal.compress.flate.Flate__offsetcode._offsetCode(_offset) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L595"
            _w._writeCode(_oeCodes[(_offsetCode : go.GoInt)]);
            var _extraOffsetBits = (go._internal.compress.flate.Flate__offsetextrabits._offsetExtraBits[(_offsetCode : go.GoInt)] : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L597"
            if ((_extraOffsetBits > (0u32 : go.GoUInt) : Bool)) {
                var _extraOffset = ((_offset - go._internal.compress.flate.Flate__offsetbase._offsetBase[(_offsetCode : go.GoInt)] : go.GoUInt32) : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L599"
                _w._writeBits(_extraOffset, _extraOffsetBits);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _indexTokens( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>):{ var _0 : go.GoInt; var _1 : go.GoInt; } {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        var _numLiterals = (0 : go.GoInt), _numOffsets = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L533"
        if ((@:checkr _w ?? throw "null pointer dereference")._literalFreq != null) for (_i => _ in (@:checkr _w ?? throw "null pointer dereference")._literalFreq) {
            (@:checkr _w ?? throw "null pointer dereference")._literalFreq[(_i : go.GoInt)] = (0 : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L536"
        if ((@:checkr _w ?? throw "null pointer dereference")._offsetFreq != null) for (_i => _ in (@:checkr _w ?? throw "null pointer dereference")._offsetFreq) {
            (@:checkr _w ?? throw "null pointer dereference")._offsetFreq[(_i : go.GoInt)] = (0 : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L540"
        if (_tokens != null) for (__0 => _t in _tokens) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L541"
            if ((_t < (1073741824u32 : go._internal.compress.flate.Flate_t_token.T_token) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L542"
                (@:checkr _w ?? throw "null pointer dereference")._literalFreq[(_t._literal() : go.GoInt)]++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L543"
                continue;
            };
            var _length = (_t._length() : go.GoUInt32);
            var _offset = (_t._offset() : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L547"
            (@:checkr _w ?? throw "null pointer dereference")._literalFreq[(((257u32 : go.GoUInt32) + go._internal.compress.flate.Flate__lengthcode._lengthCode(_length) : go.GoUInt32) : go.GoInt)]++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L548"
            (@:checkr _w ?? throw "null pointer dereference")._offsetFreq[(go._internal.compress.flate.Flate__offsetcode._offsetCode(_offset) : go.GoInt)]++;
        };
        _numLiterals = ((@:checkr _w ?? throw "null pointer dereference")._literalFreq.length);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L553"
        while ((@:checkr _w ?? throw "null pointer dereference")._literalFreq[(_numLiterals - (1 : go.GoInt) : go.GoInt)] == ((0 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L554"
            _numLiterals--;
        };
        _numOffsets = ((@:checkr _w ?? throw "null pointer dereference")._offsetFreq.length);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L558"
        while (((_numOffsets > (0 : go.GoInt) : Bool) && ((@:checkr _w ?? throw "null pointer dereference")._offsetFreq[(_numOffsets - (1 : go.GoInt) : go.GoInt)] == (0 : go.GoInt32)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L559"
            _numOffsets--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L561"
        if (_numOffsets == ((0 : go.GoInt))) {
            (@:checkr _w ?? throw "null pointer dereference")._offsetFreq[(0 : go.GoInt)] = (1 : go.GoInt32);
            _numOffsets = (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L567"
        (@:checkr _w ?? throw "null pointer dereference")._literalEncoding._generate((@:checkr _w ?? throw "null pointer dereference")._literalFreq, (15 : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L568"
        (@:checkr _w ?? throw "null pointer dereference")._offsetEncoding._generate((@:checkr _w ?? throw "null pointer dereference")._offsetFreq, (15 : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L569"
        return { _0 : _numLiterals, _1 : _numOffsets };
    }
    @:keep
    @:tdfield
    static public function _writeBlockDynamic( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _eof:Bool, _input:go.Slice<go.GoUInt8>):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L501"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L502"
            return;
        };
        _tokens = (_tokens.__append__((256u32 : go._internal.compress.flate.Flate_t_token.T_token)) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
        var __tmp__ = _w._indexTokens(_tokens), _numLiterals:go.GoInt = __tmp__._0, _numOffsets:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L510"
        _w._generateCodegen(_numLiterals, _numOffsets, (@:checkr _w ?? throw "null pointer dereference")._literalEncoding, (@:checkr _w ?? throw "null pointer dereference")._offsetEncoding);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L511"
        (@:checkr _w ?? throw "null pointer dereference")._codegenEncoding._generate(((@:checkr _w ?? throw "null pointer dereference")._codegenFreq.__slice__(0) : go.Slice<go.GoInt32>), (7 : go.GoInt32));
        var __tmp__ = _w._dynamicSize((@:checkr _w ?? throw "null pointer dereference")._literalEncoding, (@:checkr _w ?? throw "null pointer dereference")._offsetEncoding, (0 : go.GoInt)), _size:go.GoInt = __tmp__._0, _numCodegens:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L515"
        {
            var __tmp__ = _w._storedSize(_input), _ssize:go.GoInt = __tmp__._0, _storable:Bool = __tmp__._1;
            if ((_storable && (_ssize < ((_size + (_size >> (4i64 : go.GoUInt64) : go.GoInt) : go.GoInt)) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L516"
                _w._writeStoredHeader((_input.length), _eof);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L517"
                _w._writeBytes(_input);
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L518"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L522"
        _w._writeDynamicHeader(_numLiterals, _numOffsets, _numCodegens, _eof);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L525"
        _w._writeTokens(_tokens, (@:checkr (@:checkr _w ?? throw "null pointer dereference")._literalEncoding ?? throw "null pointer dereference")._codes, (@:checkr (@:checkr _w ?? throw "null pointer dereference")._offsetEncoding ?? throw "null pointer dereference")._codes);
    }
    @:keep
    @:tdfield
    static public function _writeBlock( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _eof:Bool, _input:go.Slice<go.GoUInt8>):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L432"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L433"
            return;
        };
        _tokens = (_tokens.__append__((256u32 : go._internal.compress.flate.Flate_t_token.T_token)) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
        var __tmp__ = _w._indexTokens(_tokens), _numLiterals:go.GoInt = __tmp__._0, _numOffsets:go.GoInt = __tmp__._1;
        var _extraBits:go.GoInt = (0 : go.GoInt);
        var __tmp__ = _w._storedSize(_input), _storedSize:go.GoInt = __tmp__._0, _storable:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L441"
        if (_storable) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L446"
            {
                var _lengthCode = (265 : go.GoInt);
                while ((_lengthCode < _numLiterals : Bool)) {
                    _extraBits = (_extraBits + ((((@:checkr _w ?? throw "null pointer dereference")._literalFreq[(_lengthCode : go.GoInt)] : go.GoInt) * (go._internal.compress.flate.Flate__lengthextrabits._lengthExtraBits[(_lengthCode - (257 : go.GoInt) : go.GoInt)] : go.GoInt) : go.GoInt)) : go.GoInt);
                    _lengthCode++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L450"
            {
                var _offsetCode = (4 : go.GoInt);
                while ((_offsetCode < _numOffsets : Bool)) {
                    _extraBits = (_extraBits + ((((@:checkr _w ?? throw "null pointer dereference")._offsetFreq[(_offsetCode : go.GoInt)] : go.GoInt) * (go._internal.compress.flate.Flate__offsetextrabits._offsetExtraBits[(_offsetCode : go.GoInt)] : go.GoInt) : go.GoInt)) : go.GoInt);
                    _offsetCode++;
                };
            };
        };
        var _literalEncoding = go._internal.compress.flate.Flate__fixedliteralencoding._fixedLiteralEncoding;
        var _offsetEncoding = go._internal.compress.flate.Flate__fixedoffsetencoding._fixedOffsetEncoding;
        var _size = _w._fixedSize(_extraBits);
        var _numCodegens:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L467"
        _w._generateCodegen(_numLiterals, _numOffsets, (@:checkr _w ?? throw "null pointer dereference")._literalEncoding, (@:checkr _w ?? throw "null pointer dereference")._offsetEncoding);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L468"
        (@:checkr _w ?? throw "null pointer dereference")._codegenEncoding._generate(((@:checkr _w ?? throw "null pointer dereference")._codegenFreq.__slice__(0) : go.Slice<go.GoInt32>), (7 : go.GoInt32));
        var __tmp__ = _w._dynamicSize((@:checkr _w ?? throw "null pointer dereference")._literalEncoding, (@:checkr _w ?? throw "null pointer dereference")._offsetEncoding, _extraBits), _dynamicSize:go.GoInt = __tmp__._0, _numCodegens:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L471"
        if ((_dynamicSize < _size : Bool)) {
            _size = _dynamicSize;
            _literalEncoding = (@:checkr _w ?? throw "null pointer dereference")._literalEncoding;
            _offsetEncoding = (@:checkr _w ?? throw "null pointer dereference")._offsetEncoding;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L478"
        if ((_storable && (_storedSize < _size : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L479"
            _w._writeStoredHeader((_input.length), _eof);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L480"
            _w._writeBytes(_input);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L481"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L485"
        if (_literalEncoding == (go._internal.compress.flate.Flate__fixedliteralencoding._fixedLiteralEncoding)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L486"
            _w._writeFixedHeader(_eof);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L488"
            _w._writeDynamicHeader(_numLiterals, _numOffsets, _numCodegens, _eof);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L492"
        _w._writeTokens(_tokens, (@:checkr _literalEncoding ?? throw "null pointer dereference")._codes, (@:checkr _offsetEncoding ?? throw "null pointer dereference")._codes);
    }
    @:keep
    @:tdfield
    static public function _writeFixedHeader( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _isEof:Bool):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L415"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L416"
            return;
        };
        var _value:go.GoInt32 = (2 : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L420"
        if (_isEof) {
            _value = (3 : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L423"
        _w._writeBits(_value, (3u32 : go.GoUInt));
    }
    @:keep
    @:tdfield
    static public function _writeStoredHeader( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _length:go.GoInt, _isEof:Bool):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L401"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L402"
            return;
        };
        var _flag:go.GoInt32 = (0 : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L405"
        if (_isEof) {
            _flag = (1 : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L408"
        _w._writeBits(_flag, (3u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L409"
        _w._flush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L410"
        _w._writeBits((_length : go.GoInt32), (16u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L411"
        _w._writeBits((-1 ^ (_length : go.GoUInt16) : go.GoInt32), (16u32 : go.GoUInt));
    }
    @:keep
    @:tdfield
    static public function _writeDynamicHeader( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _numLiterals:go.GoInt, _numOffsets:go.GoInt, _numCodegens:go.GoInt, _isEof:Bool):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L360"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L361"
            return;
        };
        var _firstBits:go.GoInt32 = (4 : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L364"
        if (_isEof) {
            _firstBits = (5 : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L367"
        _w._writeBits(_firstBits, (3u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L368"
        _w._writeBits(((_numLiterals - (257 : go.GoInt) : go.GoInt) : go.GoInt32), (5u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L369"
        _w._writeBits(((_numOffsets - (1 : go.GoInt) : go.GoInt) : go.GoInt32), (5u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L370"
        _w._writeBits(((_numCodegens - (4 : go.GoInt) : go.GoInt) : go.GoInt32), (4u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L372"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _numCodegens : Bool)) {
                var _value = ((@:checkr (@:checkr _w ?? throw "null pointer dereference")._codegenEncoding ?? throw "null pointer dereference")._codes[(go._internal.compress.flate.Flate__codegenorder._codegenOrder[(_i : go.GoInt)] : go.GoInt)]._len : go.GoUInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L374"
                _w._writeBits((_value : go.GoInt32), (3u32 : go.GoUInt));
                _i++;
            };
        };
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L378"
        while (true) {
            var _codeWord:go.GoInt = ((@:checkr _w ?? throw "null pointer dereference")._codegen[(_i : go.GoInt)] : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L380"
            _i++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L381"
            if (_codeWord == ((255 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L382"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L384"
            _w._writeCode((@:checkr (@:checkr _w ?? throw "null pointer dereference")._codegenEncoding ?? throw "null pointer dereference")._codes[((_codeWord : go.GoUInt32) : go.GoInt)]);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L386"
            {
                final __value__ = _codeWord;
                if (__value__ == ((16 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L388"
                    _w._writeBits(((@:checkr _w ?? throw "null pointer dereference")._codegen[(_i : go.GoInt)] : go.GoInt32), (2u32 : go.GoUInt));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L389"
                    _i++;
                } else if (__value__ == ((17 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L391"
                    _w._writeBits(((@:checkr _w ?? throw "null pointer dereference")._codegen[(_i : go.GoInt)] : go.GoInt32), (3u32 : go.GoUInt));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L392"
                    _i++;
                } else if (__value__ == ((18 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L394"
                    _w._writeBits(((@:checkr _w ?? throw "null pointer dereference")._codegen[(_i : go.GoInt)] : go.GoInt32), (7u32 : go.GoUInt));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L395"
                    _i++;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _writeCode( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _c:go._internal.compress.flate.Flate_t_hcode.T_hcode):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L328"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L329"
            return;
        };
        (@:checkr _w ?? throw "null pointer dereference")._bits = ((@:checkr _w ?? throw "null pointer dereference")._bits | (((_c._code : go.GoUInt64) << (@:checkr _w ?? throw "null pointer dereference")._nbits : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _w ?? throw "null pointer dereference")._nbits = ((@:checkr _w ?? throw "null pointer dereference")._nbits + ((_c._len : go.GoUInt)) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L333"
        if (((@:checkr _w ?? throw "null pointer dereference")._nbits >= (48u32 : go.GoUInt) : Bool)) {
            var _bits = ((@:checkr _w ?? throw "null pointer dereference")._bits : go.GoUInt64);
            (@:checkr _w ?? throw "null pointer dereference")._bits = ((@:checkr _w ?? throw "null pointer dereference")._bits >> ((48i64 : go.GoUInt64)) : go.GoUInt64);
            (@:checkr _w ?? throw "null pointer dereference")._nbits = ((@:checkr _w ?? throw "null pointer dereference")._nbits - ((48u32 : go.GoUInt)) : go.GoUInt);
            var _n = ((@:checkr _w ?? throw "null pointer dereference")._nbytes : go.GoInt);
            var _bytes = ((@:checkr _w ?? throw "null pointer dereference")._bytes.__slice__(_n, (_n + (6 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
            _bytes[(0 : go.GoInt)] = (_bits : go.GoUInt8);
            _bytes[(1 : go.GoInt)] = ((_bits >> (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(2 : go.GoInt)] = ((_bits >> (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(3 : go.GoInt)] = ((_bits >> (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(4 : go.GoInt)] = ((_bits >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(5 : go.GoInt)] = ((_bits >> (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _n = (_n + ((6 : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L346"
            if ((_n >= (240 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L347"
                _w._write(((@:checkr _w ?? throw "null pointer dereference")._bytes.__slice__(0, _n) : go.Slice<go.GoUInt8>));
                _n = (0 : go.GoInt);
            };
            (@:checkr _w ?? throw "null pointer dereference")._nbytes = _n;
        };
    }
    @:keep
    @:tdfield
    static public function _storedSize( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _in:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : Bool; } {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L318"
        if (_in == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L319"
            return { _0 : (0 : go.GoInt), _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L321"
        if (((_in.length) <= (65535 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L322"
            return { _0 : ((((_in.length) + (5 : go.GoInt) : go.GoInt)) * (8 : go.GoInt) : go.GoInt), _1 : true };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L324"
        return { _0 : (0 : go.GoInt), _1 : false };
    }
    @:keep
    @:tdfield
    static public function _fixedSize( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _extraBits:go.GoInt):go.GoInt {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L308"
        return ((((3 : go.GoInt) + go._internal.compress.flate.Flate__fixedliteralencoding._fixedLiteralEncoding._bitLength((@:checkr _w ?? throw "null pointer dereference")._literalFreq) : go.GoInt) + go._internal.compress.flate.Flate__fixedoffsetencoding._fixedOffsetEncoding._bitLength((@:checkr _w ?? throw "null pointer dereference")._offsetFreq) : go.GoInt) + _extraBits : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _dynamicSize( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _litEnc:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _offEnc:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _extraBits:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; } {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        var _size = (0 : go.GoInt), _numCodegens = (0 : go.GoInt);
        _numCodegens = ((@:checkr _w ?? throw "null pointer dereference")._codegenFreq.length);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L290"
        while (((_numCodegens > (4 : go.GoInt) : Bool) && ((@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(go._internal.compress.flate.Flate__codegenorder._codegenOrder[(_numCodegens - (1 : go.GoInt) : go.GoInt)] : go.GoInt)] == (0 : go.GoInt32)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L291"
            _numCodegens--;
        };
        var _header = ((((((17 : go.GoInt) + (((3 : go.GoInt) * _numCodegens : go.GoInt)) : go.GoInt) + (@:checkr _w ?? throw "null pointer dereference")._codegenEncoding._bitLength(((@:checkr _w ?? throw "null pointer dereference")._codegenFreq.__slice__(0) : go.Slice<go.GoInt32>)) : go.GoInt) + (((@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(16 : go.GoInt)] : go.GoInt) * (2 : go.GoInt) : go.GoInt) : go.GoInt) + (((@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(17 : go.GoInt)] : go.GoInt) * (3 : go.GoInt) : go.GoInt) : go.GoInt) + (((@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(18 : go.GoInt)] : go.GoInt) * (7 : go.GoInt) : go.GoInt) : go.GoInt);
        _size = (((_header + _litEnc._bitLength((@:checkr _w ?? throw "null pointer dereference")._literalFreq) : go.GoInt) + _offEnc._bitLength((@:checkr _w ?? throw "null pointer dereference")._offsetFreq) : go.GoInt) + _extraBits : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L303"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; } = { _0 : _size, _1 : _numCodegens };
            _size = __tmp__._0;
            _numCodegens = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _generateCodegen( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _numLiterals:go.GoInt, _numOffsets:go.GoInt, _litEnc:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _offEnc:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L201"
        for (_i => _ in (@:checkr _w ?? throw "null pointer dereference")._codegenFreq.__copy__()) {
            (@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(_i : go.GoInt)] = (0 : go.GoInt32);
        };
        var _codegen = (@:checkr _w ?? throw "null pointer dereference")._codegen;
        var _cgnl = (_codegen.__slice__(0, _numLiterals) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L211"
        if (_cgnl != null) for (_i => _ in _cgnl) {
            _cgnl[(_i : go.GoInt)] = ((@:checkr _litEnc ?? throw "null pointer dereference")._codes[(_i : go.GoInt)]._len : go.GoUInt8);
        };
        _cgnl = (_codegen.__slice__(_numLiterals, (_numLiterals + _numOffsets : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L216"
        if (_cgnl != null) for (_i => _ in _cgnl) {
            _cgnl[(_i : go.GoInt)] = ((@:checkr _offEnc ?? throw "null pointer dereference")._codes[(_i : go.GoInt)]._len : go.GoUInt8);
        };
        _codegen[(_numLiterals + _numOffsets : go.GoInt)] = (255 : go.GoUInt8);
        var _size = (_codegen[(0 : go.GoInt)] : go.GoUInt8);
        var _count = (1 : go.GoInt);
        var _outIndex = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L224"
        {
            var _inIndex = (1 : go.GoInt);
            while (_size != ((255 : go.GoUInt8))) {
                var _nextSize = (_codegen[(_inIndex : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L228"
                if (_nextSize == (_size)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L229"
                    _count++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L230"
                    {
                        _inIndex++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L233"
                if (_size != ((0 : go.GoUInt8))) {
                    _codegen[(_outIndex : go.GoInt)] = _size;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L235"
                    _outIndex++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L236"
                    (@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(_size : go.GoInt)]++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L237"
                    _count--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L238"
                    while ((_count >= (3 : go.GoInt) : Bool)) {
                        var _n = (6 : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L240"
                        if ((_n > _count : Bool)) {
                            _n = _count;
                        };
                        _codegen[(_outIndex : go.GoInt)] = (16 : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L244"
                        _outIndex++;
                        _codegen[(_outIndex : go.GoInt)] = ((_n - (3 : go.GoInt) : go.GoInt) : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L246"
                        _outIndex++;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L247"
                        (@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(16 : go.GoInt)]++;
                        _count = (_count - (_n) : go.GoInt);
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L251"
                    while ((_count >= (11 : go.GoInt) : Bool)) {
                        var _n = (138 : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L253"
                        if ((_n > _count : Bool)) {
                            _n = _count;
                        };
                        _codegen[(_outIndex : go.GoInt)] = (18 : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L257"
                        _outIndex++;
                        _codegen[(_outIndex : go.GoInt)] = ((_n - (11 : go.GoInt) : go.GoInt) : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L259"
                        _outIndex++;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L260"
                        (@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(18 : go.GoInt)]++;
                        _count = (_count - (_n) : go.GoInt);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L263"
                    if ((_count >= (3 : go.GoInt) : Bool)) {
                        _codegen[(_outIndex : go.GoInt)] = (17 : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L266"
                        _outIndex++;
                        _codegen[(_outIndex : go.GoInt)] = ((_count - (3 : go.GoInt) : go.GoInt) : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L268"
                        _outIndex++;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L269"
                        (@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(17 : go.GoInt)]++;
                        _count = (0 : go.GoInt);
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L273"
                _count--;
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L274"
                while ((_count >= (0 : go.GoInt) : Bool)) {
                    _codegen[(_outIndex : go.GoInt)] = _size;
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L276"
                    _outIndex++;
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L277"
                    (@:checkr _w ?? throw "null pointer dereference")._codegenFreq[(_size : go.GoInt)]++;
                    _count--;
                };
_size = _nextSize;
_count = (1 : go.GoInt);
                _inIndex++;
            };
        };
        _codegen[(_outIndex : go.GoInt)] = (255 : go.GoUInt8);
    }
    @:keep
    @:tdfield
    static public function _writeBytes( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _bytes:go.Slice<go.GoUInt8>):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L167"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L168"
            return;
        };
        var _n = ((@:checkr _w ?? throw "null pointer dereference")._nbytes : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L171"
        if (((@:checkr _w ?? throw "null pointer dereference")._nbits & (7u32 : go.GoUInt) : go.GoUInt) != ((0u32 : go.GoUInt))) {
            (@:checkr _w ?? throw "null pointer dereference")._err = go.Go.asInterface((("writeBytes with unfinished bits" : go.GoString) : go._internal.compress.flate.Flate_internalerror.InternalError), _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_internalerrordotinternalerror.__type__godot_internaldotcompressdotflatedotFlate_internalerrordotInternalError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L173"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L175"
        while ((@:checkr _w ?? throw "null pointer dereference")._nbits != ((0u32 : go.GoUInt))) {
            (@:checkr _w ?? throw "null pointer dereference")._bytes[(_n : go.GoInt)] = ((@:checkr _w ?? throw "null pointer dereference")._bits : go.GoUInt8);
            (@:checkr _w ?? throw "null pointer dereference")._bits = ((@:checkr _w ?? throw "null pointer dereference")._bits >> ((8i64 : go.GoUInt64)) : go.GoUInt64);
            (@:checkr _w ?? throw "null pointer dereference")._nbits = ((@:checkr _w ?? throw "null pointer dereference")._nbits - ((8u32 : go.GoUInt)) : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L179"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L181"
        if (_n != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L182"
            _w._write(((@:checkr _w ?? throw "null pointer dereference")._bytes.__slice__(0, _n) : go.Slice<go.GoUInt8>));
        };
        (@:checkr _w ?? throw "null pointer dereference")._nbytes = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L185"
        _w._write(_bytes);
    }
    @:keep
    @:tdfield
    static public function _writeBits( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _b:go.GoInt32, _nb:go.GoUInt):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L140"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L141"
            return;
        };
        (@:checkr _w ?? throw "null pointer dereference")._bits = ((@:checkr _w ?? throw "null pointer dereference")._bits | (((_b : go.GoUInt64) << (@:checkr _w ?? throw "null pointer dereference")._nbits : go.GoUInt64)) : go.GoUInt64);
        (@:checkr _w ?? throw "null pointer dereference")._nbits = ((@:checkr _w ?? throw "null pointer dereference")._nbits + (_nb) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L145"
        if (((@:checkr _w ?? throw "null pointer dereference")._nbits >= (48u32 : go.GoUInt) : Bool)) {
            var _bits = ((@:checkr _w ?? throw "null pointer dereference")._bits : go.GoUInt64);
            (@:checkr _w ?? throw "null pointer dereference")._bits = ((@:checkr _w ?? throw "null pointer dereference")._bits >> ((48i64 : go.GoUInt64)) : go.GoUInt64);
            (@:checkr _w ?? throw "null pointer dereference")._nbits = ((@:checkr _w ?? throw "null pointer dereference")._nbits - ((48u32 : go.GoUInt)) : go.GoUInt);
            var _n = ((@:checkr _w ?? throw "null pointer dereference")._nbytes : go.GoInt);
            var _bytes = ((@:checkr _w ?? throw "null pointer dereference")._bytes.__slice__(_n, (_n + (6 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
            _bytes[(0 : go.GoInt)] = (_bits : go.GoUInt8);
            _bytes[(1 : go.GoInt)] = ((_bits >> (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(2 : go.GoInt)] = ((_bits >> (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(3 : go.GoInt)] = ((_bits >> (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(4 : go.GoInt)] = ((_bits >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _bytes[(5 : go.GoInt)] = ((_bits >> (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            _n = (_n + ((6 : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L158"
            if ((_n >= (240 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L159"
                _w._write(((@:checkr _w ?? throw "null pointer dereference")._bytes.__slice__(0, _n) : go.Slice<go.GoUInt8>));
                _n = (0 : go.GoInt);
            };
            (@:checkr _w ?? throw "null pointer dereference")._nbytes = _n;
        };
    }
    @:keep
    @:tdfield
    static public function _write( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _b:go.Slice<go.GoUInt8>):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L133"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L134"
            return;
        };
        {
            var __tmp__ = (@:checkr _w ?? throw "null pointer dereference")._writer.write(_b);
            (@:checkr _w ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
        };
    }
    @:keep
    @:tdfield
    static public function _flush( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L112"
        if ((@:checkr _w ?? throw "null pointer dereference")._err != null) {
            (@:checkr _w ?? throw "null pointer dereference")._nbits = (0u32 : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L114"
            return;
        };
        var _n = ((@:checkr _w ?? throw "null pointer dereference")._nbytes : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L117"
        while ((@:checkr _w ?? throw "null pointer dereference")._nbits != ((0u32 : go.GoUInt))) {
            (@:checkr _w ?? throw "null pointer dereference")._bytes[(_n : go.GoInt)] = ((@:checkr _w ?? throw "null pointer dereference")._bits : go.GoUInt8);
            (@:checkr _w ?? throw "null pointer dereference")._bits = ((@:checkr _w ?? throw "null pointer dereference")._bits >> ((8i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L120"
            if (((@:checkr _w ?? throw "null pointer dereference")._nbits > (8u32 : go.GoUInt) : Bool)) {
                (@:checkr _w ?? throw "null pointer dereference")._nbits = ((@:checkr _w ?? throw "null pointer dereference")._nbits - ((8u32 : go.GoUInt)) : go.GoUInt);
            } else {
                (@:checkr _w ?? throw "null pointer dereference")._nbits = (0u32 : go.GoUInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L125"
            _n++;
        };
        (@:checkr _w ?? throw "null pointer dereference")._bits = (0i64 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L128"
        _w._write(((@:checkr _w ?? throw "null pointer dereference")._bytes.__slice__(0, _n) : go.Slice<go.GoUInt8>));
        (@:checkr _w ?? throw "null pointer dereference")._nbytes = (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _reset( _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, _writer:go._internal.io.Io_writer.Writer):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = _w;
        (@:checkr _w ?? throw "null pointer dereference")._writer = _writer;
        {
            final __tmp__0 = (0i64 : go.GoUInt64);
            final __tmp__1 = (0u32 : go.GoUInt);
            final __tmp__2 = (0 : go.GoInt);
            final __tmp__3 = (null : go.Error);
            (@:checkr _w ?? throw "null pointer dereference")._bits = @:binopAssign __tmp__0;
            (@:checkr _w ?? throw "null pointer dereference")._nbits = @:binopAssign __tmp__1;
            (@:checkr _w ?? throw "null pointer dereference")._nbytes = @:binopAssign __tmp__2;
            (@:checkr _w ?? throw "null pointer dereference")._err = @:binopAssign __tmp__3;
        };
    }
}
