package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.T_byteReplacer_asInterface) class T_byteReplacer_static_extension {
    @:keep
    @:tdfield
    static public function writeString( _r:go.Ref<go._internal.strings.Strings_t_bytereplacer.T_byteReplacer>, _w:go._internal.io.Io_writer.Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_t_bytereplacer.T_byteReplacer> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _sw = (go._internal.strings.Strings__getstringwriter._getStringWriter(_w) : go._internal.io.Io_stringwriter.StringWriter);
        var _last = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L460"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _b = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L462"
                if (_r[(_b : go.GoInt)] == (_b)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L463"
                    {
                        _i++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L465"
                if (_last != (_i)) {
                    var __tmp__ = _sw.writeString((_s.__slice__(_last, _i) : go.GoString).__copy__()), _wn:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    _n = (_n + (_wn) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L468"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L469"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                            _n = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
_last = (_i + (1 : go.GoInt) : go.GoInt);
var __tmp__ = _w.write((_r.__slice__(_b, ((_b : go.GoInt) + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>)), _nw:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
_n = (_n + (_nw) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L475"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L476"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L479"
        if (_last != ((_s.length))) {
            var __tmp__ = _sw.writeString((_s.__slice__(_last) : go.GoString)?.__copy__()), _nw:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            _n = (_n + (_nw) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L482"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L483"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L486"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function replace( _r:go.Ref<go._internal.strings.Strings_t_bytereplacer.T_byteReplacer>, _s:go.GoString):go.GoString {
        @:recv var _r:go.Ref<go._internal.strings.Strings_t_bytereplacer.T_byteReplacer> = _r;
        var _buf:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L442"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _b = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L444"
                if (_r[(_b : go.GoInt)] != (_b)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L445"
                    if (_buf == null) {
                        _buf = (_s : go.Slice<go.GoUInt8>);
                    };
                    _buf[(_i : go.GoInt)] = _r[(_b : go.GoInt)];
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L451"
        if (_buf == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L452"
            return _s?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L454"
        return (_buf : go.GoString)?.__copy__();
    }
}
