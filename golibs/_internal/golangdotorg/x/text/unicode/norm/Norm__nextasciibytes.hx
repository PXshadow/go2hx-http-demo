package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _nextASCIIBytes(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        var _p = ((@:checkr _i ?? throw "null pointer dereference")._p + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L130"
        if ((_p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
            var _p0 = ((@:checkr _i ?? throw "null pointer dereference")._p : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L132"
            _i._setDone();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L133"
            return ((@:checkr _i ?? throw "null pointer dereference")._rb._src._bytes.__slice__(_p0, _p) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L135"
        if (((@:checkr _i ?? throw "null pointer dereference")._rb._src._bytes[(_p : go.GoInt)] < (128 : go.GoUInt8) : Bool)) {
            var _p0 = ((@:checkr _i ?? throw "null pointer dereference")._p : go.GoInt);
            (@:checkr _i ?? throw "null pointer dereference")._p = _p;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L138"
            return ((@:checkr _i ?? throw "null pointer dereference")._rb._src._bytes.__slice__(_p0, _p) : go.Slice<go.GoUInt8>);
        };
        (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
        (@:checkr _i ?? throw "null pointer dereference")._next = (@:checkr _i ?? throw "null pointer dereference")._rb._f._nextMain;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L142"
        return (@:checkr _i ?? throw "null pointer dereference")._next(_i);
    }
