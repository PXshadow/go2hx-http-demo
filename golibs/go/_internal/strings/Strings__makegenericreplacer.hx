package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _makeGenericReplacer(_oldnew:go.Slice<go.GoString>):go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer> {
        var _r = (go.Go.setRef(({} : go._internal.strings.Strings_t_genericreplacer.T_genericReplacer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_genericreplacerdott_genericreplacer.__type__godot_internaldotstringsdotStrings_t_genericreplacerdotT_genericReplacer })) : go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L271"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_oldnew.length) : Bool)) {
                var _key = (_oldnew[(_i : go.GoInt)].__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L273"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < (_key.length) : Bool)) {
                        (@:checkr _r ?? throw "null pointer dereference")._mapping[(_key[(_j : go.GoInt)] : go.GoInt)] = (1 : go.GoUInt8);
                        _j++;
                    };
                };
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L278"
        for (__0 => _b in (@:checkr _r ?? throw "null pointer dereference")._mapping.__copy__()) {
            (@:checkr _r ?? throw "null pointer dereference")._tableSize = ((@:checkr _r ?? throw "null pointer dereference")._tableSize + ((_b : go.GoInt)) : go.GoInt);
        };
        var _index:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L283"
        for (_i => _b in (@:checkr _r ?? throw "null pointer dereference")._mapping.__copy__()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L284"
            if (_b == ((0 : go.GoUInt8))) {
                (@:checkr _r ?? throw "null pointer dereference")._mapping[(_i : go.GoInt)] = ((@:checkr _r ?? throw "null pointer dereference")._tableSize : go.GoUInt8);
            } else {
                (@:checkr _r ?? throw "null pointer dereference")._mapping[(_i : go.GoInt)] = _index;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L288"
                _index++;
            };
        };
        (@:checkr _r ?? throw "null pointer dereference")._root._table = (new go.Slice<go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>>(((@:checkr _r ?? throw "null pointer dereference")._tableSize : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L294"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_oldnew.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L295"
                (@:checkr _r ?? throw "null pointer dereference")._root._add(_oldnew[(_i : go.GoInt)].__copy__(), _oldnew[(_i + (1 : go.GoInt) : go.GoInt)].__copy__(), ((_oldnew.length) - _i : go.GoInt), _r);
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L297"
        return _r;
    }
