package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function _canonicalMIMEHeaderKey(_a:go.Slice<go.GoUInt8>):{ var _0 : go.GoString; var _1 : Bool; } {
        var _0 = ("" : go.GoString), _ok = false;
        var _noCanon = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L730"
        if (_a != null) for (__0 => _c in _a) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L731"
            if (go._internal.net.textproto.Textproto__validheaderfieldbyte._validHeaderFieldByte(_c)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L732"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L735"
            if (_c == ((32 : go.GoUInt8))) {
                _noCanon = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L740"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L742"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : (_a : go.GoString)?.__copy__(), _1 : false };
                _0 = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L744"
        if (_noCanon) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L745"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : (_a : go.GoString)?.__copy__(), _1 : true };
                _0 = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        var _upper = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L749"
        if (_a != null) for (_i => _c in _a) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L754"
            if (((_upper && ((97 : go.GoUInt8) <= _c : Bool) : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool)) {
                _c = (_c - ((32 : go.GoUInt8)) : go.GoUInt8);
            } else if (((!_upper && ((65 : go.GoUInt8) <= _c : Bool) : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool)) {
                _c = (_c + ((32 : go.GoUInt8)) : go.GoUInt8);
            };
            _a[(_i : go.GoInt)] = _c;
            _upper = _c == ((45 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L762"
        go._internal.net.textproto.Textproto__commonheaderonce._commonHeaderOnce.do_(go._internal.net.textproto.Textproto__initcommonheader._initCommonHeader);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L766"
        {
            var _v = ((go._internal.net.textproto.Textproto__commonheader._commonHeader[(_a : go.GoString)] ?? ("" : go.GoString))?.__copy__() : go.GoString);
            if (_v != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L767"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : _v?.__copy__(), _1 : true };
                    _0 = __tmp__._0;
                    _ok = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L769"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : (_a : go.GoString)?.__copy__(), _1 : true };
            _0 = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
