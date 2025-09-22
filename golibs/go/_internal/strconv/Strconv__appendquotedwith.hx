package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _appendQuotedWith(_buf:go.Slice<go.GoUInt8>, _s:go.GoString, _quote:go.GoUInt8, aSCIIonly:Bool, _graphicOnly:Bool):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L34"
        if (((_buf.capacity - (_buf.length) : go.GoInt) < (_s.length) : Bool)) {
            var _nBuf = (new go.Slice<go.GoUInt8>((_buf.length : go.GoInt).toBasic(), ((((_buf.length) + (1 : go.GoInt) : go.GoInt) + (_s.length) : go.GoInt) + (1 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L36"
            _nBuf.__copyTo__(_buf);
            _buf = _nBuf;
        };
        _buf = (_buf.__append__(_quote) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L40"
        {
            var _width = (0 : go.GoInt);
            while (((_s.length) > (0 : go.GoInt) : Bool)) {
                var _r = (_s[(0 : go.GoInt)] : go.GoInt32);
_width = (1 : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L43"
                if ((_r >= (128 : go.GoInt32) : Bool)) {
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(_s.__copy__());
                        _r = @:tmpset0 __tmp__._0;
                        _width = @:tmpset0 __tmp__._1;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L46"
                if (((_width == (1 : go.GoInt)) && (_r == (65533 : go.GoInt32)) : Bool)) {
                    _buf = (_buf.__append__(...((("\\x" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[((_s[(0 : go.GoInt)] >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
                    _buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[((_s[(0 : go.GoInt)] & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L50"
                    {
                        _s = (_s.__slice__(_width) : go.GoString)?.__copy__();
                        continue;
                    };
                };
_buf = go._internal.strconv.Strconv__appendescapedrune._appendEscapedRune(_buf, _r, _quote, aSCIIonly, _graphicOnly);
                _s = (_s.__slice__(_width) : go.GoString)?.__copy__();
            };
        };
        _buf = (_buf.__append__(_quote) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L55"
        return _buf;
    }
