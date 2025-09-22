package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.T_byteStringReplacer_asInterface) class T_byteStringReplacer_static_extension {
    @:keep
    @:tdfield
    static public function writeString( _r:go.Ref<go._internal.strings.Strings_t_bytestringreplacer.T_byteStringReplacer>, _w:go._internal.io.Io_writer.Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_t_bytestringreplacer.T_byteStringReplacer> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _sw = (go._internal.strings.Strings__getstringwriter._getStringWriter(_w) : go._internal.io.Io_stringwriter.StringWriter);
        var _last = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L553"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _b = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L555"
                if ((@:checkr _r ?? throw "null pointer dereference")._replacements[(_b : go.GoInt)] == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L556"
                    {
                        _i++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L558"
                if (_last != (_i)) {
                    var __tmp__ = _sw.writeString((_s.__slice__(_last, _i) : go.GoString).__copy__()), _nw:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    _n = (_n + (_nw) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L561"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L562"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                            _n = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
_last = (_i + (1 : go.GoInt) : go.GoInt);
var __tmp__ = _w.write((@:checkr _r ?? throw "null pointer dereference")._replacements[(_b : go.GoInt)]), _nw:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
_n = (_n + (_nw) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L568"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L569"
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L572"
        if (_last != ((_s.length))) {
            var _nw:go.GoInt = (0 : go.GoInt);
            {
                var __tmp__ = _sw.writeString((_s.__slice__(_last) : go.GoString)?.__copy__());
                _nw = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            _n = (_n + (_nw) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L577"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function replace( _r:go.Ref<go._internal.strings.Strings_t_bytestringreplacer.T_byteStringReplacer>, _s:go.GoString):go.GoString {
        @:recv var _r:go.Ref<go._internal.strings.Strings_t_bytestringreplacer.T_byteStringReplacer> = _r;
        var _newSize = (_s.length : go.GoInt);
        var _anyChanges = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L514"
        if (((((@:checkr _r ?? throw "null pointer dereference")._toReplace.length) * (8 : go.GoInt) : go.GoInt) <= (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L515"
            if ((@:checkr _r ?? throw "null pointer dereference")._toReplace != null) for (__0 => _x in (@:checkr _r ?? throw "null pointer dereference")._toReplace) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L516"
                {
                    var _c = (go._internal.strings.Strings_count.count(_s?.__copy__(), _x?.__copy__()) : go.GoInt);
                    if (_c != ((0 : go.GoInt))) {
                        _newSize = (_newSize + ((_c * ((((@:checkr _r ?? throw "null pointer dereference")._replacements[(_x[(0 : go.GoInt)] : go.GoInt)].length) - (1 : go.GoInt) : go.GoInt)) : go.GoInt)) : go.GoInt);
                        _anyChanges = true;
                    };
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L524"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (_s.length) : Bool)) {
                    var _b = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L526"
                    if ((@:checkr _r ?? throw "null pointer dereference")._replacements[(_b : go.GoInt)] != null) {
                        _newSize = (_newSize + ((((@:checkr _r ?? throw "null pointer dereference")._replacements[(_b : go.GoInt)].length) - (1 : go.GoInt) : go.GoInt)) : go.GoInt);
                        _anyChanges = true;
                    };
                    _i++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L533"
        if (!_anyChanges) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L534"
            return _s?.__copy__();
        };
        var _buf = (new go.Slice<go.GoUInt8>((_newSize : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _j = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L538"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _b = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L540"
                if ((@:checkr _r ?? throw "null pointer dereference")._replacements[(_b : go.GoInt)] != null) {
                    _j = (_j + ((_buf.__slice__(_j) : go.Slice<go.GoUInt8>).__copyTo__((@:checkr _r ?? throw "null pointer dereference")._replacements[(_b : go.GoInt)])) : go.GoInt);
                } else {
                    _buf[(_j : go.GoInt)] = _b;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L544"
                    _j++;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L547"
        return (_buf : go.GoString)?.__copy__();
    }
}
