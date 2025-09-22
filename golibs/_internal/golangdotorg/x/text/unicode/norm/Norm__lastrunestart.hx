package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _lastRuneStart(_fd:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo>, _buf:go.Slice<go.GoUInt8>):{ var _0 : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties; var _1 : go.GoInt; } {
        var _p = ((_buf.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L558"
        while (((_p >= (0 : go.GoInt) : Bool) && !go._internal.unicode.utf8.Utf8_runestart.runeStart(_buf[(_p : go.GoInt)]) : Bool)) {
            {};
            _p--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L560"
        if ((_p < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L561"
            return { _0 : (new _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties() : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties), _1 : (-1 : go.GoInt) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L563"
        return { _0 : (@:checkr _fd ?? throw "null pointer dereference")._info(_internal.golangdotorg.x.text.unicode.norm.Norm__inputbytes._inputBytes(_buf)?.__copy__(), _p)?.__copy__(), _1 : _p };
    }
