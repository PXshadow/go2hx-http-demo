package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.T_genericReplacer_asInterface) class T_genericReplacer_static_extension {
    @:keep
    @:tdfield
    static public function writeString( _r:go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer>, _w:go._internal.io.Io_writer.Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _sw = (go._internal.strings.Strings__getstringwriter._getStringWriter(_w) : go._internal.io.Io_stringwriter.StringWriter);
        var _last:go.GoInt = (0 : go.GoInt), _wn:go.GoInt = (0 : go.GoInt);
        var _prevMatchEmpty:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L340"
        {
            var _i = (0 : go.GoInt);
            while ((_i <= (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L342"
                if (((_i != (_s.length)) && ((@:checkr _r ?? throw "null pointer dereference")._root._priority == (0 : go.GoInt)) : Bool)) {
                    var _index = ((@:checkr _r ?? throw "null pointer dereference")._mapping[(_s[(_i : go.GoInt)] : go.GoInt)] : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L344"
                    if (((_index == (@:checkr _r ?? throw "null pointer dereference")._tableSize) || ({
                        final value = (@:checkr _r ?? throw "null pointer dereference")._root._table[(_index : go.GoInt)];
                        (value == null || (value : Dynamic).__nil__);
                    }) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L345"
                        _i++;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L346"
                        continue;
                    };
                };
                var __tmp__ = _r._lookup((_s.__slice__(_i) : go.GoString)?.__copy__(), _prevMatchEmpty), _val:go.GoString = __tmp__._0, _keylen:go.GoInt = __tmp__._1, _match:Bool = __tmp__._2;
                _prevMatchEmpty = (_match && (_keylen == (0 : go.GoInt)) : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L353"
                if (_match) {
                    {
                        var __tmp__ = _sw.writeString((_s.__slice__(_last, _i) : go.GoString)?.__copy__());
                        _wn = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    _n = (_n + (_wn) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L356"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L357"
                        return { _0 : _n, _1 : _err };
                    };
                    {
                        var __tmp__ = _sw.writeString(_val?.__copy__());
                        _wn = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    _n = (_n + (_wn) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L361"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L362"
                        return { _0 : _n, _1 : _err };
                    };
                    _i = (_i + (_keylen) : go.GoInt);
                    _last = _i;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L366"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L368"
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L370"
        if (_last != ((_s.length))) {
            {
                var __tmp__ = _sw.writeString((_s.__slice__(_last) : go.GoString)?.__copy__());
                _wn = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            _n = (_n + (_wn) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L374"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function replace( _r:go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer>, _s:go.GoString):go.GoString {
        @:recv var _r:go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer> = _r;
        var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (_s.length)).__setNumber32__() : go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L332"
        _r.writeString(go.Go.asInterface((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_appendslicewriterdott_appendslicewriter.__type__godot_internaldotstringsdotStrings_t_appendslicewriterdotT_appendSliceWriter })) : go.Ref<go._internal.strings.Strings_t_appendslicewriter.T_appendSliceWriter>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_appendslicewriterdott_appendslicewriter.__type__godot_internaldotstringsdotStrings_t_appendslicewriterdotT_appendSliceWriter })), _s?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L333"
        return (_buf : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _lookup( _r:go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer>, _s:go.GoString, _ignoreRoot:Bool):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : Bool; } {
        @:recv var _r:go.Ref<go._internal.strings.Strings_t_genericreplacer.T_genericReplacer> = _r;
        var _val = ("" : go.GoString), _keylen = (0 : go.GoInt), _found = false;
        var _bestPriority = (0 : go.GoInt);
        var _node = (go.Go.setRef((@:checkr _r ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode })) : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>);
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L227"
        while (({
            final value = _node;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L228"
            if ((((@:checkr _node ?? throw "null pointer dereference")._priority > _bestPriority : Bool) && !((_ignoreRoot && (_node == (go.Go.setRef((@:checkr _r ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode })) : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>)) : Bool)) : Bool)) {
                _bestPriority = (@:checkr _node ?? throw "null pointer dereference")._priority;
                _val = (@:checkr _node ?? throw "null pointer dereference")._value?.__copy__();
                _keylen = _n;
                _found = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L235"
            if (_s == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L236"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L238"
            if ((@:checkr _node ?? throw "null pointer dereference")._table != null) {
                var _index = ((@:checkr _r ?? throw "null pointer dereference")._mapping[(_s[(0 : go.GoInt)] : go.GoInt)] : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L240"
                if ((_index : go.GoInt) == ((@:checkr _r ?? throw "null pointer dereference")._tableSize)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L241"
                    break;
                };
                _node = (@:checkr _node ?? throw "null pointer dereference")._table[(_index : go.GoInt)];
                _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L245"
                _n++;
            } else if ((((@:checkr _node ?? throw "null pointer dereference")._prefix != (go.Go.str() : go.GoString)) && go._internal.strings.Strings_hasprefix.hasPrefix(_s?.__copy__(), (@:checkr _node ?? throw "null pointer dereference")._prefix?.__copy__()) : Bool)) {
                _n = (_n + (((@:checkr _node ?? throw "null pointer dereference")._prefix.length)) : go.GoInt);
                _s = (_s.__slice__(((@:checkr _node ?? throw "null pointer dereference")._prefix.length)) : go.GoString)?.__copy__();
                _node = (@:checkr _node ?? throw "null pointer dereference")._next;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L251"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L254"
        return { _0 : _val, _1 : _keylen, _2 : _found };
    }
}
