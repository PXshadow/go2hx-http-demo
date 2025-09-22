package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_token_asInterface) class T_token_static_extension {
    @:keep
    @:tdfield
    static public function _length( _t:go._internal.compress.flate.Flate_t_token.T_token):go.GoUInt32 {
        @:recv var _t:go._internal.compress.flate.Flate_t_token.T_token = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L84"
        return ((((_t - (1073741824u32 : go._internal.compress.flate.Flate_t_token.T_token) : go._internal.compress.flate.Flate_t_token.T_token)) >> (22i64 : go.GoUInt64) : go._internal.compress.flate.Flate_t_token.T_token) : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function _offset( _t:go._internal.compress.flate.Flate_t_token.T_token):go.GoUInt32 {
        @:recv var _t:go._internal.compress.flate.Flate_t_token.T_token = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L82"
        return ((_t : go.GoUInt32) & (4194303u32 : go.GoUInt32) : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function _literal( _t:go._internal.compress.flate.Flate_t_token.T_token):go.GoUInt32 {
        @:recv var _t:go._internal.compress.flate.Flate_t_token.T_token = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L79"
        return ((_t - (0u32 : go._internal.compress.flate.Flate_t_token.T_token) : go._internal.compress.flate.Flate_t_token.T_token) : go.GoUInt32);
    }
}
