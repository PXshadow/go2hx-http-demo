package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.norm.Norm.T_sparseBlocks_asInterface) class T_sparseBlocks_static_extension {
    @:keep
    @:tdfield
    static public function _lookup( _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_sparseblocks.T_sparseBlocks>, _n:go.GoUInt32, _b:go.GoUInt8):go.GoUInt16 {
        @:recv var _t:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_sparseblocks.T_sparseBlocks> = _t;
        var _offset = ((@:checkr _t ?? throw "null pointer dereference")._offset[(_n : go.GoInt)] : go.GoUInt16);
        var _header = ((@:checkr _t ?? throw "null pointer dereference")._values[(_offset : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_t_valuerange.T_valueRange);
        var _lo = (_offset + (1 : go.GoUInt16) : go.GoUInt16);
        var _hi = (_lo + (_header._lo : go.GoUInt16) : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/trie.go#L41"
        while ((_lo < _hi : Bool)) {
            var _m = (_lo + (((_hi - _lo : go.GoUInt16)) / (2 : go.GoUInt16) : go.GoUInt16) : go.GoUInt16);
            var _r = ((@:checkr _t ?? throw "null pointer dereference")._values[(_m : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_t_valuerange.T_valueRange);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/trie.go#L44"
            if (((_r._lo <= _b : Bool) && (_b <= _r._hi : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/trie.go#L45"
                return (_r._value + (((_b - _r._lo : go.GoUInt8) : go.GoUInt16) * _header._value : go.GoUInt16) : go.GoUInt16);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/trie.go#L47"
            if ((_b < _r._lo : Bool)) {
                _hi = _m;
            } else {
                _lo = (_m + (1 : go.GoUInt16) : go.GoUInt16);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/trie.go#L53"
        return (0 : go.GoUInt16);
    }
}
