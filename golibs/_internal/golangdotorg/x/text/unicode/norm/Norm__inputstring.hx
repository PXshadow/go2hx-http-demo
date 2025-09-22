package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _inputString(_str:go.GoString):_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L19"
        return ({ _str : _str?.__copy__() } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input);
    }
