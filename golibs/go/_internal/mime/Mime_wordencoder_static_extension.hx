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
@:keep @:allow(go._internal.mime.Mime.WordEncoder_asInterface) class WordEncoder_static_extension {
    @:keep
    @:tdfield
    static public function _splitWord( _e:go._internal.mime.Mime_wordencoder.WordEncoder, _buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString):Void {
        @:recv var _e:go._internal.mime.Mime_wordencoder.WordEncoder = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L175"
        go._internal.mime.Mime__closeword._closeWord(_buf);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L176"
        _buf.writeByte((32 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L177"
        _e._openWord(_buf, _charset?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _openWord( _e:go._internal.mime.Mime_wordencoder.WordEncoder, _buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString):Void {
        @:recv var _e:go._internal.mime.Mime_wordencoder.WordEncoder = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L161"
        _buf.writeString(("=?" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L162"
        _buf.writeString(_charset?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L163"
        _buf.writeByte((63 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L164"
        _buf.writeByte((_e : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L165"
        _buf.writeByte((63 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function _qEncode( _e:go._internal.mime.Mime_wordencoder.WordEncoder, _buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString, _s:go.GoString):Void {
        @:recv var _e:go._internal.mime.Mime_wordencoder.WordEncoder = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L116"
        if (!go._internal.mime.Mime__isutf8._isUTF8(_charset?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L117"
            go._internal.mime.Mime__writeqstring._writeQString(_buf, _s?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L118"
            return;
        };
        var _currentLen:go.GoInt = (0 : go.GoInt), _runeLen:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L122"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _b = (_s[(_i : go.GoInt)] : go.GoUInt8);
var _encLen:go.GoInt = (0 : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L127"
                if ((((((_b >= (32 : go.GoUInt8) : Bool) && (_b <= (126 : go.GoUInt8) : Bool) : Bool) && _b != ((61 : go.GoUInt8)) : Bool) && _b != ((63 : go.GoUInt8)) : Bool) && (_b != (95 : go.GoUInt8)) : Bool)) {
                    {
                        final __tmp__0 = (1 : go.GoInt);
                        final __tmp__1 = (1 : go.GoInt);
                        _runeLen = @:binopAssign __tmp__0;
                        _encLen = @:binopAssign __tmp__1;
                    };
                } else {
                    {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_i) : go.GoString).__copy__());
                        _runeLen = @:tmpset0 __tmp__._1;
                    };
                    _encLen = ((3 : go.GoInt) * _runeLen : go.GoInt);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L134"
                if (((_currentLen + _encLen : go.GoInt) > (63 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L135"
                    _e._splitWord(_buf, _charset.__copy__());
                    _currentLen = (0 : go.GoInt);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L138"
                go._internal.mime.Mime__writeqstring._writeQString(_buf, (_s.__slice__(_i, (_i + _runeLen : go.GoInt)) : go.GoString).__copy__());
_currentLen = (_currentLen + (_encLen) : go.GoInt);
                _i = (_i + (_runeLen) : go.GoInt);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _bEncode( _e:go._internal.mime.Mime_wordencoder.WordEncoder, _buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString, _s:go.GoString):Void {
        @:recv var _e:go._internal.mime.Mime_wordencoder.WordEncoder = _e;
        var _w = (go._internal.encoding.base64.Base64_newencoder.newEncoder(go._internal.encoding.base64.Base64_stdencoding.stdEncoding, go.Go.asInterface(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder }))) : go._internal.io.Io_writecloser.WriteCloser);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L86"
        if ((!go._internal.mime.Mime__isutf8._isUTF8(_charset?.__copy__()) || (go._internal.encoding.base64.Base64_stdencoding.stdEncoding.encodedLen((_s.length)) <= (63 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L87"
            go._internal.io.Io_writestring.writeString(_w, _s?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L88"
            _w.close();
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L89"
            return;
        };
        var _currentLen:go.GoInt = (0 : go.GoInt), _last:go.GoInt = (0 : go.GoInt), _runeLen:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L93"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                {
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_i) : go.GoString).__copy__());
                    _runeLen = @:tmpset0 __tmp__._1;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L98"
                if (((_currentLen + _runeLen : go.GoInt) <= go._internal.mime.Mime__maxbase64len._maxBase64Len : Bool)) {
                    _currentLen = (_currentLen + (_runeLen) : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L101"
                    go._internal.io.Io_writestring.writeString(_w, (_s.__slice__(_last, _i) : go.GoString).__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L102"
                    _w.close();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L103"
                    _e._splitWord(_buf, _charset.__copy__());
                    _last = _i;
                    _currentLen = _runeLen;
                };
                _i = (_i + (_runeLen) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L108"
        go._internal.io.Io_writestring.writeString(_w, (_s.__slice__(_last) : go.GoString)?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L109"
        _w.close();
    }
    @:keep
    @:tdfield
    static public function _encodeWord( _e:go._internal.mime.Mime_wordencoder.WordEncoder, _charset:go.GoString, _s:go.GoString):go.GoString {
        @:recv var _e:go._internal.mime.Mime_wordencoder.WordEncoder = _e;
        var _buf:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L57"
        _buf.grow((48 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L59"
        _e._openWord((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder })) : go.Ref<go._internal.strings.Strings_builder.Builder>), _charset?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L60"
        if (_e == ((98 : go._internal.mime.Mime_wordencoder.WordEncoder))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L61"
            _e._bEncode((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder })) : go.Ref<go._internal.strings.Strings_builder.Builder>), _charset?.__copy__(), _s?.__copy__());
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L63"
            _e._qEncode((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder })) : go.Ref<go._internal.strings.Strings_builder.Builder>), _charset?.__copy__(), _s?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L65"
        go._internal.mime.Mime__closeword._closeWord((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder })) : go.Ref<go._internal.strings.Strings_builder.Builder>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L67"
        return (_buf.string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function encode( _e:go._internal.mime.Mime_wordencoder.WordEncoder, _charset:go.GoString, _s:go.GoString):go.GoString {
        @:recv var _e:go._internal.mime.Mime_wordencoder.WordEncoder = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L36"
        if (!go._internal.mime.Mime__needsencoding._needsEncoding(_s?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L37"
            return _s?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/encodedword.go#L39"
        return _e._encodeWord(_charset?.__copy__(), _s?.__copy__())?.__copy__();
    }
}
