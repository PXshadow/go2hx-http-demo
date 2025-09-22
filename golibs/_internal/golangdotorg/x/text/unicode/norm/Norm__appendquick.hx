package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _appendQuick(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _i:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L183"
        if ((@:checkr _rb ?? throw "null pointer dereference")._nsrc == (_i)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L184"
            return _i;
        };
        var __tmp__ = (@:checkr _rb ?? throw "null pointer dereference")._f._quickSpan((@:checkr _rb ?? throw "null pointer dereference")._src?.__copy__(), _i, (@:checkr _rb ?? throw "null pointer dereference")._nsrc, true), _end:go.GoInt = __tmp__._0, __0:Bool = __tmp__._1;
        (@:checkr _rb ?? throw "null pointer dereference")._out = (@:checkr _rb ?? throw "null pointer dereference")._src._appendSlice((@:checkr _rb ?? throw "null pointer dereference")._out, _i, _end);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L188"
        return _end;
    }
