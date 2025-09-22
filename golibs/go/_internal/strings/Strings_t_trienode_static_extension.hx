package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.T_trieNode_asInterface) class T_trieNode_static_extension {
    @:keep
    @:tdfield
    static public function _add( _t:go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>, _key:go.GoString, _val:go.GoString, _priority:go.GoInt, _r:go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer>):Void {
        @:recv var _t:go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L159"
        if (_key == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L160"
            if ((@:checkr _t ?? throw "null pointer dereference")._priority == ((0 : go.GoInt))) {
                (@:checkr _t ?? throw "null pointer dereference")._value = _val?.__copy__();
                (@:checkr _t ?? throw "null pointer dereference")._priority = _priority;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L164"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L167"
        if ((@:checkr _t ?? throw "null pointer dereference")._prefix != ((go.Go.str() : go.GoString))) {
            var _n:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L170"
            while (((_n < ((@:checkr _t ?? throw "null pointer dereference")._prefix.length) : Bool) && (_n < (_key.length) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L171"
                if ((@:checkr _t ?? throw "null pointer dereference")._prefix[(_n : go.GoInt)] != (_key[(_n : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L172"
                    break;
                };
                _n++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L175"
            if (_n == (((@:checkr _t ?? throw "null pointer dereference")._prefix.length))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L176"
                (@:checkr _t ?? throw "null pointer dereference")._next._add((_key.__slice__(_n) : go.GoString)?.__copy__(), _val?.__copy__(), _priority, _r);
            } else if (_n == ((0 : go.GoInt))) {
                var _prefixNode:go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode> = (null : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L182"
                if (((@:checkr _t ?? throw "null pointer dereference")._prefix.length) == ((1 : go.GoInt))) {
                    _prefixNode = (@:checkr _t ?? throw "null pointer dereference")._next;
                } else {
                    _prefixNode = (go.Go.setRef(({ _prefix : ((@:checkr _t ?? throw "null pointer dereference")._prefix.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), _next : (@:checkr _t ?? throw "null pointer dereference")._next } : go._internal.strings.Strings_t_trienode.T_trieNode), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode })) : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>);
                };
                var _keyNode = (go.Go.setRef(({} : go._internal.strings.Strings_t_trienode.T_trieNode), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode })) : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>);
                (@:checkr _t ?? throw "null pointer dereference")._table = (new go.Slice<go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>>(((@:checkr _r ?? throw "null pointer dereference")._tableSize : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>>);
                (@:checkr _t ?? throw "null pointer dereference")._table[((@:checkr _r ?? throw "null pointer dereference")._mapping[((@:checkr _t ?? throw "null pointer dereference")._prefix[(0 : go.GoInt)] : go.GoInt)] : go.GoInt)] = _prefixNode;
                (@:checkr _t ?? throw "null pointer dereference")._table[((@:checkr _r ?? throw "null pointer dereference")._mapping[(_key[(0 : go.GoInt)] : go.GoInt)] : go.GoInt)] = _keyNode;
                (@:checkr _t ?? throw "null pointer dereference")._prefix = (go.Go.str() : go.GoString)?.__copy__();
                (@:checkr _t ?? throw "null pointer dereference")._next = null;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L196"
                _keyNode._add((_key.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), _val?.__copy__(), _priority, _r);
            } else {
                var _next = (go.Go.setRef(({ _prefix : ((@:checkr _t ?? throw "null pointer dereference")._prefix.__slice__(_n) : go.GoString)?.__copy__(), _next : (@:checkr _t ?? throw "null pointer dereference")._next } : go._internal.strings.Strings_t_trienode.T_trieNode), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode })) : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>);
                (@:checkr _t ?? throw "null pointer dereference")._prefix = ((@:checkr _t ?? throw "null pointer dereference")._prefix.__slice__(0, _n) : go.GoString)?.__copy__();
                (@:checkr _t ?? throw "null pointer dereference")._next = _next;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L205"
                _next._add((_key.__slice__(_n) : go.GoString)?.__copy__(), _val?.__copy__(), _priority, _r);
            };
        } else if ((@:checkr _t ?? throw "null pointer dereference")._table != null) {
            var _m = ((@:checkr _r ?? throw "null pointer dereference")._mapping[(_key[(0 : go.GoInt)] : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L210"
            if (({
                final value = (@:checkr _t ?? throw "null pointer dereference")._table[(_m : go.GoInt)];
                (value == null || (value : Dynamic).__nil__);
            })) {
                (@:checkr _t ?? throw "null pointer dereference")._table[(_m : go.GoInt)] = (go.Go.setRef(({} : go._internal.strings.Strings_t_trienode.T_trieNode), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode })) : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L213"
            (@:checkr _t ?? throw "null pointer dereference")._table[(_m : go.GoInt)]._add((_key.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), _val?.__copy__(), _priority, _r);
        } else {
            (@:checkr _t ?? throw "null pointer dereference")._prefix = _key?.__copy__();
            (@:checkr _t ?? throw "null pointer dereference")._next = (go.Go.setRef(({} : go._internal.strings.Strings_t_trienode.T_trieNode), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode })) : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L217"
            (@:checkr _t ?? throw "null pointer dereference")._next._add((go.Go.str() : go.GoString)?.__copy__(), _val?.__copy__(), _priority, _r);
        };
    }
}
