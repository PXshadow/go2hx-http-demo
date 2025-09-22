package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
@:keep @:allow(_internal.golangdotorg.x.net.idna.Idna.T_sparseBlocks_asInterface) class T_sparseBlocks_static_extension {
    @:keep
    @:tdfield
    static public function _lookup( _t:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_sparseblocks.T_sparseBlocks>, _n:go.GoUInt32, _b:go.GoUInt8):go.GoUInt16 {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_sparseblocks.T_sparseBlocks> = _t;
        var _offset = ((@:checkr _t ?? throw "null pointer dereference")._offset[(_n : go.GoInt)] : go.GoUInt16);
        var _header = ((@:checkr _t ?? throw "null pointer dereference")._values[(_offset : go.GoInt)] : _internal.golangdotorg.x.net.idna.Idna_t_valuerange.T_valueRange);
        var _lo = (_offset + (1 : go.GoUInt16) : go.GoUInt16);
        var _hi = (_lo + (_header._lo : go.GoUInt16) : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/trie.go#L38"
        while ((_lo < _hi : Bool)) {
            var _m = (_lo + (((_hi - _lo : go.GoUInt16)) / (2 : go.GoUInt16) : go.GoUInt16) : go.GoUInt16);
            var _r = ((@:checkr _t ?? throw "null pointer dereference")._values[(_m : go.GoInt)] : _internal.golangdotorg.x.net.idna.Idna_t_valuerange.T_valueRange);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/trie.go#L41"
            if (((_r._lo <= _b : Bool) && (_b <= _r._hi : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/trie.go#L42"
                return (_r._value + (((_b - _r._lo : go.GoUInt8) : go.GoUInt16) * _header._value : go.GoUInt16) : go.GoUInt16);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/trie.go#L44"
            if ((_b < _r._lo : Bool)) {
                _hi = _m;
            } else {
                _lo = (_m + (1 : go.GoUInt16) : go.GoUInt16);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/trie.go#L50"
        return (0 : go.GoUInt16);
    }
}
