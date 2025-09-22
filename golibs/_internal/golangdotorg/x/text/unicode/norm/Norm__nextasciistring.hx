package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _nextASCIIString(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        var _p = ((@:checkr _i ?? throw "null pointer dereference")._p + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L147"
        if ((_p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
            (@:checkr _i ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] = (@:checkr _i ?? throw "null pointer dereference")._rb._src._str[((@:checkr _i ?? throw "null pointer dereference")._p : go.GoInt)];
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L149"
            _i._setDone();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L150"
            return ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L152"
        if (((@:checkr _i ?? throw "null pointer dereference")._rb._src._str[(_p : go.GoInt)] < (128 : go.GoUInt8) : Bool)) {
            (@:checkr _i ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] = (@:checkr _i ?? throw "null pointer dereference")._rb._src._str[((@:checkr _i ?? throw "null pointer dereference")._p : go.GoInt)];
            (@:checkr _i ?? throw "null pointer dereference")._p = _p;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L155"
            return ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
        (@:checkr _i ?? throw "null pointer dereference")._next = (@:checkr _i ?? throw "null pointer dereference")._rb._f._nextMain;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L159"
        return (@:checkr _i ?? throw "null pointer dereference")._next(_i);
    }
