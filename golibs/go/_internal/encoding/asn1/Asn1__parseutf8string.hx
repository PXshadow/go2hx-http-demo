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
function _parseUTF8String(_bytes:go.Slice<go.GoUInt8>):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _ret = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L482"
        if (!go._internal.unicode.utf8.Utf8_valid.valid(_bytes)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L483"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.errors.Errors_new_.new_(("asn1: invalid UTF-8 string" : go.GoString)) };
                _ret = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L485"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.Error; } = { _0 : (_bytes : go.GoString)?.__copy__(), _1 : (null : go.Error) };
            _ret = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
