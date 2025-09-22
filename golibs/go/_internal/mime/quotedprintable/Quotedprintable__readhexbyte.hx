package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
function _readHexByte(_v:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt8; var _1 : go.Error; } {
        var _b = (0 : go.GoUInt8), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L44"
        if (((_v.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L45"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.Error; } = { _0 : (0 : go.GoUInt8), _1 : go._internal.io.Io_errunexpectedeof.errUnexpectedEOF };
                _b = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _hb:go.GoUInt8 = (0 : go.GoUInt8), _lb:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L48"
        {
            {
                var __tmp__ = go._internal.mime.quotedprintable.Quotedprintable__fromhex._fromHex(_v[(0 : go.GoInt)]);
                _hb = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L49"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.Error; } = { _0 : (0 : go.GoUInt8), _1 : _err };
                    _b = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L51"
        {
            {
                var __tmp__ = go._internal.mime.quotedprintable.Quotedprintable__fromhex._fromHex(_v[(1 : go.GoInt)]);
                _lb = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L52"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.Error; } = { _0 : (0 : go.GoUInt8), _1 : _err };
                    _b = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L54"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.Error; } = { _0 : ((_hb << (4i64 : go.GoUInt64) : go.GoUInt8) | _lb : go.GoUInt8), _1 : (null : go.Error) };
            _b = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
