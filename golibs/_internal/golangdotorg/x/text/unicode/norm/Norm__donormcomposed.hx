package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _doNormComposed(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L429"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L430"
            {
                (@:checkr _i ?? throw "null pointer dereference")._p = ((@:checkr _i ?? throw "null pointer dereference")._p + (((@:checkr _i ?? throw "null pointer dereference")._info._size : go.GoInt)) : go.GoInt);
                if (((@:checkr _i ?? throw "null pointer dereference")._p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L431"
                    _i._setDone();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L432"
                    break;
                };
            };
            (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L435"
            {
                var _s = ((go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__()) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
                if (_s == ((1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L436"
                    break;
                } else if (_s == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                    (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextcgjcompose._nextCGJCompose;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L439"
                    break;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L441"
            (@:checkr _i ?? throw "null pointer dereference")._rb._insertUnsafe((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p, (@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L443"
        (@:checkr _i ?? throw "null pointer dereference")._rb._compose();
        var _seg = ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, (@:checkr _i ?? throw "null pointer dereference")._rb._flushCopy(((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>))) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L445"
        return _seg;
    }
