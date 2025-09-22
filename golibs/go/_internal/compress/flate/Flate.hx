package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.compress.flate.Flate__levels._levels, __tmp__1 = go._internal.compress.flate.Flate__errwriterclosed._errWriterClosed, __tmp__2 = go._internal.compress.flate.Flate__lengthextrabits._lengthExtraBits, __tmp__3 = go._internal.compress.flate.Flate__lengthbase._lengthBase, __tmp__4 = go._internal.compress.flate.Flate__offsetextrabits._offsetExtraBits, __tmp__5 = go._internal.compress.flate.Flate__offsetbase._offsetBase, __tmp__6 = go._internal.compress.flate.Flate__codegenorder._codegenOrder, __tmp__7 = go._internal.compress.flate.Flate__fixedoffsetencoding._fixedOffsetEncoding, __tmp__8 = go._internal.compress.flate.Flate__fixedliteralencoding._fixedLiteralEncoding, __tmp__9 = go._internal.compress.flate.Flate__codeorder._codeOrder, __tmp__10 = go._internal.compress.flate.Flate__lengthcodes._lengthCodes, __tmp__11 = go._internal.compress.flate.Flate__offsetcodes._offsetCodes;
            var _offsetFreq = (new go.Slice<go.GoInt32>((30 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt32>);
            _offsetFreq[(0 : go.GoInt)] = (1 : go.GoInt32);
            go._internal.compress.flate.Flate__huffoffset._huffOffset = go._internal.compress.flate.Flate__newhuffmanencoder._newHuffmanEncoder((30 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L612"
            go._internal.compress.flate.Flate__huffoffset._huffOffset._generate(_offsetFreq, (15 : go.GoInt32));
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
