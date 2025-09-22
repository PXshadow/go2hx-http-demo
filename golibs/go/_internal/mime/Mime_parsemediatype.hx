package go._internal.mime;
import go._internal.errors.Errors;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.sort.Sort;
import go._internal.unicode.Unicode;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function parseMediaType(_v:go.GoString):{ var _0 : go.GoString; var _1 : go.GoMap<go.GoString, go.GoString>; var _2 : go.Error; } {
        var _mediatype = ("" : go.GoString), _params = (null : go.GoMap<go.GoString, go.GoString>), _err = (null : go.Error);
        var __tmp__ = go._internal.strings.Strings_cut.cut(_v?.__copy__(), (";" : go.GoString)), _base:go.GoString = __tmp__._0, __0:go.GoString = __tmp__._1, __1:Bool = __tmp__._2;
        _mediatype = go._internal.strings.Strings_trimspace.trimSpace(go._internal.strings.Strings_tolower.toLower(_base?.__copy__())?.__copy__())?.__copy__();
        _err = go._internal.mime.Mime__checkmediatypedisposition._checkMediaTypeDisposition(_mediatype?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L144"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L145"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoMap<go.GoString, go.GoString>; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.GoMap<go.GoString, go.GoString>), _2 : _err };
                _mediatype = __tmp__._0;
                _params = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        _params = (({
            final x = new go.GoMap.GoStringMap<go.GoString>();
            x.__defaultValue__ = () -> ("" : go.GoString);
            {};
            x;
        } : go.GoMap<go.GoString, go.GoString>) : go.GoMap<go.GoString, go.GoString>);
        var _continuation:go.GoMap<go.GoString, go.GoMap<go.GoString, go.GoString>> = (null : go.GoMap<go.GoString, go.GoMap<go.GoString, go.GoString>>);
        _v = (_v.__slice__((_base.length)) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L156"
        while (((_v.length) > (0 : go.GoInt) : Bool)) {
            _v = go._internal.strings.Strings_trimleftfunc.trimLeftFunc(_v?.__copy__(), go._internal.unicode.Unicode_isspace.isSpace)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L158"
            if ((_v.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L159"
                break;
            };
            var __tmp__ = go._internal.mime.Mime__consumemediaparam._consumeMediaParam(_v?.__copy__()), _key:go.GoString = __tmp__._0, _value:go.GoString = __tmp__._1, _rest:go.GoString = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L162"
            if (_key == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L163"
                if (go._internal.strings.Strings_trimspace.trimSpace(_rest?.__copy__()) == ((";" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L166"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L169"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoMap<go.GoString, go.GoString>; var _2 : go.Error; } = { _0 : _mediatype?.__copy__(), _1 : (null : go.GoMap<go.GoString, go.GoString>), _2 : go._internal.mime.Mime_errinvalidmediaparameter.errInvalidMediaParameter };
                    _mediatype = __tmp__._0;
                    _params = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            var _pmap = _params;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L173"
            {
                var __tmp__ = go._internal.strings.Strings_cut.cut(_key?.__copy__(), ("*" : go.GoString)), _baseName:go.GoString = __tmp__._0, __2:go.GoString = __tmp__._1, _ok:Bool = __tmp__._2;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L174"
                    if (_continuation == null) {
                        _continuation = (({
                            final x = new go.GoMap.GoStringMap<go.GoMap<go.GoString, go.GoString>>();
                            x.__defaultValue__ = () -> (null : go.GoMap<go.GoString, go.GoString>);
                            {};
                            x;
                        } : go.GoMap<go.GoString, go.GoMap<go.GoString, go.GoString>>) : go.GoMap<go.GoString, go.GoMap<go.GoString, go.GoString>>);
                    };
                    var _ok:Bool = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L178"
                    {
                        {
                            var __tmp__ = (_continuation != null && _continuation.__exists__(_baseName?.__copy__()) ? { _0 : _continuation[_baseName?.__copy__()], _1 : true } : { _0 : (null : go.GoMap<go.GoString, go.GoString>), _1 : false });
                            _pmap = @:tmpset0 __tmp__._0;
                            _ok = @:tmpset0 __tmp__._1;
                        };
                        if (!_ok) {
                            _continuation[_baseName] = (({
                                final x = new go.GoMap.GoStringMap<go.GoString>();
                                x.__defaultValue__ = () -> ("" : go.GoString);
                                {};
                                x;
                            } : go.GoMap<go.GoString, go.GoString>) : go.GoMap<go.GoString, go.GoString>);
                            _pmap = (_continuation[_baseName] ?? (null : go.GoMap<go.GoString, go.GoString>));
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L183"
            {
                var __tmp__ = (_pmap != null && _pmap.__exists__(_key?.__copy__()) ? { _0 : _pmap[_key?.__copy__()], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _v:go.GoString = __tmp__._0, _exists:Bool = __tmp__._1;
                if ((_exists && (_v != _value) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L185"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoMap<go.GoString, go.GoString>; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.GoMap<go.GoString, go.GoString>), _2 : go._internal.errors.Errors_new_.new_(("mime: duplicate parameter name" : go.GoString)) };
                        _mediatype = __tmp__._0;
                        _params = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
            };
            _pmap[_key] = _value?.__copy__();
            _v = _rest?.__copy__();
        };
        var _buf:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L194"
        if (_continuation != null) for (_key => _pieceMap in _continuation) {
            var _singlePartKey = ((_key + ("*" : go.GoString)?.__copy__() : go.GoString)?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L196"
            {
                var __tmp__ = (_pieceMap != null && _pieceMap.__exists__(_singlePartKey?.__copy__()) ? { _0 : _pieceMap[_singlePartKey?.__copy__()], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _v:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L197"
                    {
                        var __tmp__ = go._internal.mime.Mime__decode2231enc._decode2231Enc(_v?.__copy__()), _decv:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                        if (_ok) {
                            _params[_key] = _decv?.__copy__();
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L200"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L203"
            _buf.reset();
            var _valid = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L205"
            {
                var _n = (0 : go.GoInt);
                while (true) {
                    var _simplePart = (go._internal.fmt.Fmt_sprintf.sprintf(("%s*%d" : go.GoString), new go.AnyInterface(_key, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_n, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))).__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L207"
                    {
                        var __tmp__ = (_pieceMap != null && _pieceMap.__exists__(_simplePart.__copy__()) ? { _0 : _pieceMap[_simplePart.__copy__()], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _v:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                        if (_ok) {
                            _valid = true;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L209"
                            _buf.writeString(_v.__copy__());
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L210"
                            {
                                _n++;
                                continue;
                            };
                        };
                    };
var _encodedPart = ((_simplePart + ("*" : go.GoString).__copy__() : go.GoString).__copy__() : go.GoString);
var __tmp__ = (_pieceMap != null && _pieceMap.__exists__(_encodedPart.__copy__()) ? { _0 : _pieceMap[_encodedPart.__copy__()], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _v:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L214"
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L215"
                        break;
                    };
_valid = true;
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L218"
                    if (_n == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L219"
                        {
                            var __tmp__ = go._internal.mime.Mime__decode2231enc._decode2231Enc(_v.__copy__()), _decv:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                            if (_ok) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L220"
                                _buf.writeString(_decv.__copy__());
                            };
                        };
                    } else {
                        var __tmp__ = go._internal.mime.Mime__percenthexunescape._percentHexUnescape(_v.__copy__()), _decv:go.GoString = __tmp__._0, __2:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L224"
                        _buf.writeString(_decv.__copy__());
                    };
                    _n++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L227"
            if (_valid) {
                _params[_key] = (_buf.string() : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L232"
        return { _0 : _mediatype, _1 : _params, _2 : _err };
    }
