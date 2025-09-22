package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.Replacer_asInterface) class Replacer_static_extension {
    @:keep
    @:tdfield
    static public function writeString( _r:go.Ref<go._internal.strings.Strings_replacer.Replacer>, _w:go._internal.io.Io_writer.Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_replacer.Replacer> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L102"
        (@:checkr _r ?? throw "null pointer dereference")._once.do_(_r._buildOnce);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L103"
        return ({
            @:explicitConversion final __tmp__ = (@:checkr _r ?? throw "null pointer dereference")._r.writeString(_w, _s?.__copy__());
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function replace( _r:go.Ref<go._internal.strings.Strings_replacer.Replacer>, _s:go.GoString):go.GoString {
        @:recv var _r:go.Ref<go._internal.strings.Strings_replacer.Replacer> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L96"
        (@:checkr _r ?? throw "null pointer dereference")._once.do_(_r._buildOnce);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L97"
        return (@:checkr _r ?? throw "null pointer dereference")._r.replace(_s?.__copy__())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _build( _b:go.Ref<go._internal.strings.Strings_replacer.Replacer>):go._internal.strings.Strings_t_replacer.T_replacer {
        @:recv var _b:go.Ref<go._internal.strings.Strings_replacer.Replacer> = _b;
        var _oldnew = (@:checkr _b ?? throw "null pointer dereference")._oldnew;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L46"
        if (((_oldnew.length == (2 : go.GoInt)) && ((_oldnew[(0 : go.GoInt)].length) > (1 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L47"
            return go.Go.asInterface(go._internal.strings.Strings__makesinglestringreplacer._makeSingleStringReplacer(_oldnew[(0 : go.GoInt)]?.__copy__(), _oldnew[(1 : go.GoInt)]?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_singlestringreplacerdott_singlestringreplacer.__type__godot_internaldotstringsdotStrings_t_singlestringreplacerdotT_singleStringReplacer }));
        };
        var _allNewBytes = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L51"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_oldnew.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L52"
                if ((_oldnew[(_i : go.GoInt)].length) != ((1 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L53"
                    return go.Go.asInterface(go._internal.strings.Strings__makegenericreplacer._makeGenericReplacer(_oldnew), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_genericreplacerdott_genericreplacer.__type__godot_internaldotstringsdotStrings_t_genericreplacerdotT_genericReplacer }));
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L55"
                if ((_oldnew[(_i + (1 : go.GoInt) : go.GoInt)].length) != ((1 : go.GoInt))) {
                    _allNewBytes = false;
                };
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L60"
        if (_allNewBytes) {
            var _r = ((new go.GoArray<go.GoUInt8>(256, 256, ...[]).__setNumber32__() : go._internal.strings.Strings_t_bytereplacer.T_byteReplacer)?.__copy__() : go._internal.strings.Strings_t_bytereplacer.T_byteReplacer);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L62"
            for (_i => _ in _r.__copy__()) {
                _r[(_i : go.GoInt)] = (_i : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L67"
            {
                var _i = ((_oldnew.length) - (2 : go.GoInt) : go.GoInt);
                while ((_i >= (0 : go.GoInt) : Bool)) {
                    var _o = (_oldnew[(_i : go.GoInt)][(0 : go.GoInt)] : go.GoUInt8);
var _n = (_oldnew[(_i + (1 : go.GoInt) : go.GoInt)][(0 : go.GoInt)] : go.GoUInt8);
_r[(_o : go.GoInt)] = _n;
                    _i = (_i - ((2 : go.GoInt)) : go.GoInt);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L72"
            return go.Go.asInterface((go.Go.setRef(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_bytereplacerdott_bytereplacer.__type__godot_internaldotstringsdotStrings_t_bytereplacerdotT_byteReplacer })) : go.Ref<go._internal.strings.Strings_t_bytereplacer.T_byteReplacer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_bytereplacerdott_bytereplacer.__type__godot_internaldotstringsdotStrings_t_bytereplacerdotT_byteReplacer }));
        };
        var _r = ({ _toReplace : (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), ((_oldnew.length) / (2 : go.GoInt) : go.GoInt)).__setString__() : go.Slice<go.GoString>) } : go._internal.strings.Strings_t_bytestringreplacer.T_byteStringReplacer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L78"
        {
            var _i = ((_oldnew.length) - (2 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                var _o = (_oldnew[(_i : go.GoInt)][(0 : go.GoInt)] : go.GoUInt8);
var _n = (_oldnew[(_i + (1 : go.GoInt) : go.GoInt)].__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L82"
                if (_r._replacements[(_o : go.GoInt)] == null) {
                    _r._toReplace = (_r._toReplace.__append__(((new go.Slice<go.GoUInt8>(1, 1, ...[_o]).__setNumber32__() : go.Slice<go.GoUInt8>) : go.GoString).__copy__()) : go.Slice<go.GoString>);
                };
_r._replacements[(_o : go.GoInt)] = (_n : go.Slice<go.GoUInt8>);
                _i = (_i - ((2 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L91"
        return go.Go.asInterface((go.Go.setRef(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_bytestringreplacerdott_bytestringreplacer.__type__godot_internaldotstringsdotStrings_t_bytestringreplacerdotT_byteStringReplacer })) : go.Ref<go._internal.strings.Strings_t_bytestringreplacer.T_byteStringReplacer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_bytestringreplacerdott_bytestringreplacer.__type__godot_internaldotstringsdotStrings_t_bytestringreplacerdotT_byteStringReplacer }));
    }
    @:keep
    @:tdfield
    static public function _buildOnce( _r:go.Ref<go._internal.strings.Strings_replacer.Replacer>):Void {
        @:recv var _r:go.Ref<go._internal.strings.Strings_replacer.Replacer> = _r;
        (@:checkr _r ?? throw "null pointer dereference")._r = _r._build();
        (@:checkr _r ?? throw "null pointer dereference")._oldnew = (null : go.Slice<go.GoString>);
    }
}
