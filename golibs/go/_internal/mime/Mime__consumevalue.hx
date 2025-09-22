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
function _consumeValue(_v:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; } {
        var _value = ("" : go.GoString), _rest = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L283"
        if (_v == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L284"
            return { _0 : _value, _1 : _rest };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L286"
        if (_v[(0 : go.GoInt)] != ((34 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L287"
            return go._internal.mime.Mime__consumetoken._consumeToken(_v?.__copy__());
        };
        var _buffer = (go.Go.setRef(({} : go._internal.strings.Strings_builder.Builder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder })) : go.Ref<go._internal.strings.Strings_builder.Builder>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L292"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (_v.length) : Bool)) {
                var _r = (_v[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L294"
                if (_r == ((34 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L295"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (_buffer.string() : go.GoString).__copy__(), _1 : (_v.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                        _value = __tmp__._0;
                        _rest = __tmp__._1;
                        __tmp__;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L307"
                if (((_r == ((92 : go.GoUInt8)) && ((_i + (1 : go.GoInt) : go.GoInt) < (_v.length) : Bool) : Bool) && go._internal.mime.Mime__istspecial._isTSpecial((_v[(_i + (1 : go.GoInt) : go.GoInt)] : go.GoInt32)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L308"
                    _buffer.writeByte(_v[(_i + (1 : go.GoInt) : go.GoInt)]);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L309"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L310"
                    {
                        _i++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L312"
                if (((_r == (13 : go.GoUInt8)) || (_r == (10 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L313"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _v.__copy__() };
                        _value = __tmp__._0;
                        _rest = __tmp__._1;
                        __tmp__;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L315"
                _buffer.writeByte(_v[(_i : go.GoInt)]);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L318"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _v?.__copy__() };
            _value = __tmp__._0;
            _rest = __tmp__._1;
            __tmp__;
        };
    }
