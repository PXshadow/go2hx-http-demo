package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
@:keep @:allow(_internal.golangdotorg.x.net.idna.Idna.T_labelIter_asInterface) class T_labelIter_static_extension {
    @:keep
    @:tdfield
    static public function _set( _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter>, _s:go.GoString):Void {
        @:recv var _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L593"
        if ((@:checkr _l ?? throw "null pointer dereference")._slice == null) {
            (@:checkr _l ?? throw "null pointer dereference")._slice = go._internal.strings.Strings_split.split((@:checkr _l ?? throw "null pointer dereference")._orig?.__copy__(), ("." : go.GoString));
        };
        (@:checkr _l ?? throw "null pointer dereference")._slice[((@:checkr _l ?? throw "null pointer dereference")._i : go.GoInt)] = _s?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _next( _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter>):Void {
        @:recv var _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L579"
        (@:checkr _l ?? throw "null pointer dereference")._i++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L580"
        if ((@:checkr _l ?? throw "null pointer dereference")._slice != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L581"
            if ((((@:checkr _l ?? throw "null pointer dereference")._i >= ((@:checkr _l ?? throw "null pointer dereference")._slice.length) : Bool) || ((@:checkr _l ?? throw "null pointer dereference")._i == ((((@:checkr _l ?? throw "null pointer dereference")._slice.length) - (1 : go.GoInt) : go.GoInt)) && (@:checkr _l ?? throw "null pointer dereference")._slice[((@:checkr _l ?? throw "null pointer dereference")._i : go.GoInt)] == ((go.Go.str() : go.GoString)) : Bool) : Bool)) {
                (@:checkr _l ?? throw "null pointer dereference")._curStart = ((@:checkr _l ?? throw "null pointer dereference")._orig.length);
            };
        } else {
            (@:checkr _l ?? throw "null pointer dereference")._curStart = ((@:checkr _l ?? throw "null pointer dereference")._curEnd + (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L586"
            if ((((@:checkr _l ?? throw "null pointer dereference")._curStart == (((@:checkr _l ?? throw "null pointer dereference")._orig.length) - (1 : go.GoInt) : go.GoInt)) && ((@:checkr _l ?? throw "null pointer dereference")._orig[((@:checkr _l ?? throw "null pointer dereference")._curStart : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                (@:checkr _l ?? throw "null pointer dereference")._curStart = ((@:checkr _l ?? throw "null pointer dereference")._orig.length);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _label( _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter>):go.GoString {
        @:recv var _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L566"
        if ((@:checkr _l ?? throw "null pointer dereference")._slice != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L567"
            return (@:checkr _l ?? throw "null pointer dereference")._slice[((@:checkr _l ?? throw "null pointer dereference")._i : go.GoInt)]?.__copy__();
        };
        var _p = (go._internal.strings.Strings_indexbyte.indexByte(((@:checkr _l ?? throw "null pointer dereference")._orig.__slice__((@:checkr _l ?? throw "null pointer dereference")._curStart) : go.GoString)?.__copy__(), (46 : go.GoUInt8)) : go.GoInt);
        (@:checkr _l ?? throw "null pointer dereference")._curEnd = ((@:checkr _l ?? throw "null pointer dereference")._curStart + _p : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L571"
        if (_p == ((-1 : go.GoInt))) {
            (@:checkr _l ?? throw "null pointer dereference")._curEnd = ((@:checkr _l ?? throw "null pointer dereference")._orig.length);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L574"
        return ((@:checkr _l ?? throw "null pointer dereference")._orig.__slice__((@:checkr _l ?? throw "null pointer dereference")._curStart, (@:checkr _l ?? throw "null pointer dereference")._curEnd) : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _result( _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter>):go.GoString {
        @:recv var _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L559"
        if ((@:checkr _l ?? throw "null pointer dereference")._slice != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L560"
            return go._internal.strings.Strings_join.join((@:checkr _l ?? throw "null pointer dereference")._slice, ("." : go.GoString))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L562"
        return (@:checkr _l ?? throw "null pointer dereference")._orig?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _done( _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter>):Bool {
        @:recv var _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L555"
        return ((@:checkr _l ?? throw "null pointer dereference")._curStart >= ((@:checkr _l ?? throw "null pointer dereference")._orig.length) : Bool);
    }
    @:keep
    @:tdfield
    static public function _reset( _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter>):Void {
        @:recv var _l:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter> = _l;
        (@:checkr _l ?? throw "null pointer dereference")._curStart = (0 : go.GoInt);
        (@:checkr _l ?? throw "null pointer dereference")._curEnd = (0 : go.GoInt);
        (@:checkr _l ?? throw "null pointer dereference")._i = (0 : go.GoInt);
    }
}
