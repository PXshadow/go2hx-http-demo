package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(_internal.golangdotorg.x.net.http2.hpack.Hpack.T_dynamicTable_asInterface) class T_dynamicTable_static_extension {
    @:keep
    @:tdfield
    static public function _evict( _dt:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_dynamictable.T_dynamicTable>):Void {
        @:recv var _dt:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_dynamictable.T_dynamicTable> = _dt;
        var _n:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L182"
        while ((((@:checkr _dt ?? throw "null pointer dereference")._size > (@:checkr _dt ?? throw "null pointer dereference")._maxSize : Bool) && (_n < (@:checkr _dt ?? throw "null pointer dereference")._table._len() : Bool) : Bool)) {
            (@:checkr _dt ?? throw "null pointer dereference")._size = ((@:checkr _dt ?? throw "null pointer dereference")._size - ((@:checkr _dt ?? throw "null pointer dereference")._table._ents[(_n : go.GoInt)].size()) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L184"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L186"
        (@:checkr _dt ?? throw "null pointer dereference")._table._evictOldest(_n);
    }
    @:keep
    @:tdfield
    static public function _add( _dt:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_dynamictable.T_dynamicTable>, _f:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):Void {
        @:recv var _dt:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_dynamictable.T_dynamicTable> = _dt;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L174"
        (@:checkr _dt ?? throw "null pointer dereference")._table._addEntry(_f?.__copy__());
        (@:checkr _dt ?? throw "null pointer dereference")._size = ((@:checkr _dt ?? throw "null pointer dereference")._size + (_f.size()) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L176"
        _dt._evict();
    }
    @:keep
    @:tdfield
    static public function _setMaxSize( _dt:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_dynamictable.T_dynamicTable>, _v:go.GoUInt32):Void {
        @:recv var _dt:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_dynamictable.T_dynamicTable> = _dt;
        (@:checkr _dt ?? throw "null pointer dereference")._maxSize = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L170"
        _dt._evict();
    }
}
