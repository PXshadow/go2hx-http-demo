package go._internal.encoding.asn1;
import go._internal.math.big.Big;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.errors.Errors;
import go._internal.unicode.utf16.Utf16;
import go._internal.strings.Strings;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
import go._internal.bytes.Bytes;
function _parseBMPString(_bmpString:go.Slice<go.GoUInt8>):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L493"
        if (((_bmpString.length) % (2 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L494"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("pkcs12: odd-length BMP string" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L498"
        {
            var _l = (_bmpString.length : go.GoInt);
            if ((((_l >= (2 : go.GoInt) : Bool) && _bmpString[(_l - (1 : go.GoInt) : go.GoInt)] == ((0 : go.GoUInt8)) : Bool) && (_bmpString[(_l - (2 : go.GoInt) : go.GoInt)] == (0 : go.GoUInt8)) : Bool)) {
                _bmpString = (_bmpString.__slice__(0, (_l - (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
        };
        var _s = (new go.Slice<go.GoUInt16>((0 : go.GoInt).toBasic(), ((_bmpString.length) / (2 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt16>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L503"
        while (((_bmpString.length) > (0 : go.GoInt) : Bool)) {
            _s = (_s.__append__((((_bmpString[(0 : go.GoInt)] : go.GoUInt16) << (8i64 : go.GoUInt64) : go.GoUInt16) + (_bmpString[(1 : go.GoInt)] : go.GoUInt16) : go.GoUInt16)) : go.Slice<go.GoUInt16>);
            _bmpString = (_bmpString.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L508"
        return { _0 : (go._internal.unicode.utf16.Utf16_decode.decode(_s) : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }
