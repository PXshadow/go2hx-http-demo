package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _combine(_a:go.GoInt32, _b:go.GoInt32):go.GoInt32 {
        var _key = ((((_a : go.GoUInt16) : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) + ((_b : go.GoUInt16) : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L208"
        if (_internal.golangdotorg.x.text.unicode.norm.Norm__recompmap._recompMap == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L209"
            throw new go.AnyInterface(("caller error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L211"
        return (_internal.golangdotorg.x.text.unicode.norm.Norm__recompmap._recompMap[_key] ?? (0 : go.GoInt32));
    }
