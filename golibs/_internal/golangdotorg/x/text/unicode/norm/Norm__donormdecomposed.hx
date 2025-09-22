package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _doNormDecomposed(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L342"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L343"
            (@:checkr _i ?? throw "null pointer dereference")._rb._insertUnsafe((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p, (@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L344"
            {
                (@:checkr _i ?? throw "null pointer dereference")._p = ((@:checkr _i ?? throw "null pointer dereference")._p + (((@:checkr _i ?? throw "null pointer dereference")._info._size : go.GoInt)) : go.GoInt);
                if (((@:checkr _i ?? throw "null pointer dereference")._p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L345"
                    _i._setDone();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L346"
                    break;
                };
            };
            (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L349"
            if ((@:checkr _i ?? throw "null pointer dereference")._info._ccc == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L350"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L352"
            {
                var _s = ((go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__()) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
                if (_s == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                    (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextcgjdecompose._nextCGJDecompose;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L354"
                    break;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L358"
        return ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, (@:checkr _i ?? throw "null pointer dereference")._rb._flushCopy(((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>))) : go.Slice<go.GoUInt8>);
    }
