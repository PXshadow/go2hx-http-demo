package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _nextHangul(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        var _p = ((@:checkr _i ?? throw "null pointer dereference")._p : go.GoInt);
        var _next = (_p + (3 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L165"
        if ((_next >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L166"
            _i._setDone();
        } else if ((@:checkr _i ?? throw "null pointer dereference")._rb._src._hangul(_next) == ((0 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L168"
            (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
            (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
            (@:checkr _i ?? throw "null pointer dereference")._next = (@:checkr _i ?? throw "null pointer dereference")._rb._f._nextMain;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L171"
            return (@:checkr _i ?? throw "null pointer dereference")._next(_i);
        };
        (@:checkr _i ?? throw "null pointer dereference")._p = _next;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L174"
        return ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, _internal.golangdotorg.x.text.unicode.norm.Norm__decomposehangul._decomposeHangul(((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>), (@:checkr _i ?? throw "null pointer dereference")._rb._src._hangul(_p))) : go.Slice<go.GoUInt8>);
    }
