package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _nextCGJCompose(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        (@:checkr _i ?? throw "null pointer dereference")._rb._ss = (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L450"
        (@:checkr _i ?? throw "null pointer dereference")._rb._insertCGJ();
        (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextcomposed._nextComposed;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L455"
        (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._first((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L456"
        (@:checkr _i ?? throw "null pointer dereference")._rb._insertUnsafe((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p, (@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L457"
        return _internal.golangdotorg.x.text.unicode.norm.Norm__donormcomposed._doNormComposed(_i);
    }
