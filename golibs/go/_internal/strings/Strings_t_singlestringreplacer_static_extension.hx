package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.T_singleStringReplacer_asInterface) class T_singleStringReplacer_static_extension {
    @:keep
    @:tdfield
    static public function writeString( _r:go.Ref<go._internal.strings.Strings_t_singlestringreplacer.T_singleStringReplacer>, _w:go._internal.io.Io_writer.Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_t_singlestringreplacer.T_singleStringReplacer> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _sw = (go._internal.strings.Strings__getstringwriter._getStringWriter(_w) : go._internal.io.Io_stringwriter.StringWriter);
        var _i:go.GoInt = (0 : go.GoInt), _wn:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L413"
        while (true) {
            var _match = ((@:checkr _r ?? throw "null pointer dereference")._finder._next((_s.__slice__(_i) : go.GoString)?.__copy__()) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L415"
            if (_match == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L416"
                break;
            };
            {
                var __tmp__ = _sw.writeString((_s.__slice__(_i, (_i + _match : go.GoInt)) : go.GoString)?.__copy__());
                _wn = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            _n = (_n + (_wn) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L420"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L421"
                return { _0 : _n, _1 : _err };
            };
            {
                var __tmp__ = _sw.writeString((@:checkr _r ?? throw "null pointer dereference")._value?.__copy__());
                _wn = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            _n = (_n + (_wn) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L425"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L426"
                return { _0 : _n, _1 : _err };
            };
            _i = (_i + ((_match + ((@:checkr (@:checkr _r ?? throw "null pointer dereference")._finder ?? throw "null pointer dereference")._pattern.length) : go.GoInt)) : go.GoInt);
        };
        {
            var __tmp__ = _sw.writeString((_s.__slice__(_i) : go.GoString)?.__copy__());
            _wn = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        _n = (_n + (_wn) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L432"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function replace( _r:go.Ref<go._internal.strings.Strings_t_singlestringreplacer.T_singleStringReplacer>, _s:go.GoString):go.GoString {
        @:recv var _r:go.Ref<go._internal.strings.Strings_t_singlestringreplacer.T_singleStringReplacer> = _r;
        var _buf:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        var __tv0 = (0 : go.GoInt), __tv1 = (false : Bool);
var _matched = __tv1, _i = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L392"
        while (true) {
            var _match = ((@:checkr _r ?? throw "null pointer dereference")._finder._next((_s.__slice__(_i) : go.GoString)?.__copy__()) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L394"
            if (_match == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L395"
                break;
            };
            _matched = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L398"
            _buf.grow((_match + ((@:checkr _r ?? throw "null pointer dereference")._value.length) : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L399"
            _buf.writeString((_s.__slice__(_i, (_i + _match : go.GoInt)) : go.GoString)?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L400"
            _buf.writeString((@:checkr _r ?? throw "null pointer dereference")._value?.__copy__());
            _i = (_i + ((_match + ((@:checkr (@:checkr _r ?? throw "null pointer dereference")._finder ?? throw "null pointer dereference")._pattern.length) : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L403"
        if (!_matched) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L404"
            return _s?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L406"
        _buf.writeString((_s.__slice__(_i) : go.GoString)?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L407"
        return (_buf.string() : go.GoString)?.__copy__();
    }
}
