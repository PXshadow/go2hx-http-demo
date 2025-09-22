package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
@:keep @:allow(go._internal.fmt.Fmt.T_wrapError_asInterface) class T_wrapError_static_extension {
    @:keep
    @:tdfield
    static public function unwrap( _e:go.Ref<go._internal.fmt.Fmt_t_wraperror.T_wrapError>):go.Error {
        @:recv var _e:go.Ref<go._internal.fmt.Fmt_t_wraperror.T_wrapError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L64"
        return (@:checkr _e ?? throw "null pointer dereference")._err;
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.fmt.Fmt_t_wraperror.T_wrapError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.fmt.Fmt_t_wraperror.T_wrapError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L60"
        return (@:checkr _e ?? throw "null pointer dereference")._msg?.__copy__();
    }
}
