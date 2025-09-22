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
@:keep @:allow(go._internal.mime.Mime.WordDecoder_asInterface) class WordDecoder_static_extension {
    @:keep
    @:tdfield
    static public function _convert( _d:go.Ref<go._internal.mime.Mime_worddecoder.WordDecoder>, _buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString, _content:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _d:go.Ref<go._internal.mime.Mime_worddecoder.WordDecoder> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L316"
        if (go._internal.strings.Strings_equalfold.equalFold(("utf-8" : go.GoString), _charset?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L318"
            _buf.write(_content);
        } else if (go._internal.strings.Strings_equalfold.equalFold(("iso-8859-1" : go.GoString), _charset?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L320"
            if (_content != null) for (__0 => _c in _content) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L321"
                _buf.writeRune((_c : go.GoInt32));
            };
        } else if (go._internal.strings.Strings_equalfold.equalFold(("us-ascii" : go.GoString), _charset?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L324"
            if (_content != null) for (__0 => _c in _content) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L325"
                if ((_c >= (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L326"
                    _buf.writeRune((65533 : go.GoInt32));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L328"
                    _buf.writeByte(_c);
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L332"
            if ((@:checkr _d ?? throw "null pointer dereference").charsetReader == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L333"
                return go._internal.fmt.Fmt_errorf.errorf(("mime: unhandled charset %q" : go.GoString), new go.AnyInterface(_charset, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
            var __tmp__ = (@:checkr _d ?? throw "null pointer dereference").charsetReader(go._internal.strings.Strings_tolower.toLower(_charset?.__copy__())?.__copy__(), go.Go.asInterface(go._internal.bytes.Bytes_newreader.newReader(_content), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_readerdotreader.__type__godot_internaldotbytesdotBytes_readerdotReader }))), _r:go._internal.io.Io_reader.Reader = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L336"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L337"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L339"
            {
                {
                    var __tmp__ = go._internal.io.Io_copy.copy(go.Go.asInterface(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder })), _r);
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L340"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L343"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function decodeHeader( _d:go.Ref<go._internal.mime.Mime_worddecoder.WordDecoder>, _header:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.mime.Mime_worddecoder.WordDecoder> = _d;
        var _i = (go._internal.strings.Strings_index.index(_header?.__copy__(), ("=?" : go.GoString)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L233"
        if (_i == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L234"
            return { _0 : _header?.__copy__(), _1 : (null : go.Error) };
        };
        var _buf:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L239"
        _buf.writeString((_header.__slice__(0, _i) : go.GoString)?.__copy__());
        _header = (_header.__slice__(_i) : go.GoString)?.__copy__();
        var _betweenWords = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L243"
        while (true) {
            var _start = (go._internal.strings.Strings_index.index(_header?.__copy__(), ("=?" : go.GoString)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L245"
            if (_start == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L246"
                break;
            };
            var _cur = (_start + ((("=?" : go.GoString) : go.GoString).length) : go.GoInt);
            var _i = (go._internal.strings.Strings_index.index((_header.__slice__(_cur) : go.GoString)?.__copy__(), ("?" : go.GoString)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L251"
            if (_i == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L252"
                break;
            };
            var _charset = ((_header.__slice__(_cur, (_cur + _i : go.GoInt)) : go.GoString)?.__copy__() : go.GoString);
            _cur = (_cur + ((_i + ((("?" : go.GoString) : go.GoString).length) : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L257"
            if (((_header.length) < (_cur + ((("Q??=" : go.GoString) : go.GoString).length) : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L258"
                break;
            };
            var _encoding = (_header[(_cur : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L261"
            _cur++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L263"
            if (_header[(_cur : go.GoInt)] != ((63 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L264"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L266"
            _cur++;
            var _j = (go._internal.strings.Strings_index.index((_header.__slice__(_cur) : go.GoString)?.__copy__(), ("?=" : go.GoString)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L269"
            if (_j == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L270"
                break;
            };
            var _text = ((_header.__slice__(_cur, (_cur + _j : go.GoInt)) : go.GoString)?.__copy__() : go.GoString);
            var _end = ((_cur + _j : go.GoInt) + ((("?=" : go.GoString) : go.GoString).length) : go.GoInt);
            var __tmp__ = go._internal.mime.Mime__decode._decode(_encoding, _text?.__copy__()), _content:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L276"
            if (_err != null) {
                _betweenWords = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L278"
                _buf.writeString((_header.__slice__(0, (_start + (2 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__());
                _header = (_header.__slice__((_start + (2 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L280"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L285"
            if (((_start > (0 : go.GoInt) : Bool) && ((!_betweenWords || go._internal.mime.Mime__hasnonwhitespace._hasNonWhitespace((_header.__slice__(0, _start) : go.GoString)?.__copy__()) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L286"
                _buf.writeString((_header.__slice__(0, _start) : go.GoString)?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L289"
            {
                var _err = (_d._convert((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder })) : go.Ref<go._internal.strings.Strings_builder.Builder>), _charset?.__copy__(), _content) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L290"
                    return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
                };
            };
            _header = (_header.__slice__(_end) : go.GoString)?.__copy__();
            _betweenWords = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L297"
        if (((_header.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L298"
            _buf.writeString(_header?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L301"
        return { _0 : (_buf.string() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function decode( _d:go.Ref<go._internal.mime.Mime_worddecoder.WordDecoder>, _word:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.mime.Mime_worddecoder.WordDecoder> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L201"
        if ((((((_word.length) < (8 : go.GoInt) : Bool) || !go._internal.strings.Strings_hasprefix.hasPrefix(_word?.__copy__(), ("=?" : go.GoString)) : Bool) || !go._internal.strings.Strings_hassuffix.hasSuffix(_word?.__copy__(), ("?=" : go.GoString)) : Bool) || (go._internal.strings.Strings_count.count(_word?.__copy__(), ("?" : go.GoString)) != (4 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L202"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.mime.Mime__errinvalidword._errInvalidWord };
        };
        _word = (_word.__slice__((2 : go.GoInt), ((_word.length) - (2 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        var __tmp__ = go._internal.strings.Strings_cut.cut(_word?.__copy__(), ("?" : go.GoString)), _charset:go.GoString = __tmp__._0, _text:go.GoString = __tmp__._1, __0:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L208"
        if (_charset == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L209"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.mime.Mime__errinvalidword._errInvalidWord };
        };
        var __tmp__ = go._internal.strings.Strings_cut.cut(_text?.__copy__(), ("?" : go.GoString)), _encoding:go.GoString = __tmp__._0, _text:go.GoString = __tmp__._1, __1:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L212"
        if ((_encoding.length) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L213"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go._internal.mime.Mime__errinvalidword._errInvalidWord };
        };
        var __tmp__ = go._internal.mime.Mime__decode._decode(_encoding[(0 : go.GoInt)], _text?.__copy__()), _content:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L217"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L218"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
        };
        var _buf:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L222"
        {
            var _err = (_d._convert((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder })) : go.Ref<go._internal.strings.Strings_builder.Builder>), _charset?.__copy__(), _content) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L223"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L225"
        return { _0 : (_buf.string() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }
}
