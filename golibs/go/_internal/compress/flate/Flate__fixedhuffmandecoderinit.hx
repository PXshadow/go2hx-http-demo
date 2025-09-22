package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _fixedHuffmanDecoderInit():Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L767"
        go._internal.compress.flate.Flate__fixedonce._fixedOnce.do_(function():Void {
            var _bits:go.GoArray<go.GoInt> = new go.GoArray<go.GoInt>(288, 288).__setNumber32__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L770"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (144 : go.GoInt) : Bool)) {
                    _bits[(_i : go.GoInt)] = (8 : go.GoInt);
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L773"
            {
                var _i = (144 : go.GoInt);
                while ((_i < (256 : go.GoInt) : Bool)) {
                    _bits[(_i : go.GoInt)] = (9 : go.GoInt);
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L776"
            {
                var _i = (256 : go.GoInt);
                while ((_i < (280 : go.GoInt) : Bool)) {
                    _bits[(_i : go.GoInt)] = (7 : go.GoInt);
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L779"
            {
                var _i = (280 : go.GoInt);
                while ((_i < (288 : go.GoInt) : Bool)) {
                    _bits[(_i : go.GoInt)] = (8 : go.GoInt);
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L782"
            go._internal.compress.flate.Flate__fixedhuffmandecoder._fixedHuffmanDecoder._init((_bits.__slice__(0) : go.Slice<go.GoInt>));
        });
    }
