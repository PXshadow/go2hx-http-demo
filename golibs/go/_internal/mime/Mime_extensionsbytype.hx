package go._internal.mime;
import go._internal.errors.Errors;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.sort.Sort;
import go._internal.unicode.Unicode;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function extensionsByType(_typ:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        var __tmp__ = go._internal.mime.Mime_parsemediatype.parseMediaType(_typ?.__copy__()), _justType:go.GoString = __tmp__._0, __0:go.GoMap<go.GoString, go.GoString> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L150"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L151"
            return { _0 : (null : go.Slice<go.GoString>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L154"
        go._internal.mime.Mime__once._once.do_(go._internal.mime.Mime__initmime._initMime);
        var __tmp__ = go._internal.mime.Mime__extensions._extensions.load(new go.AnyInterface(_justType, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), _s:go.AnyInterface = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L156"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L157"
            return { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Error) };
        };
        var _ret = ((null : go.Slice<go.GoString>).__append__(...((go.Go.typeAssert(_s, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })) : go.Slice<go.GoString>) : Array<go.GoString>)) : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L160"
        go._internal.sort.Sort_strings.strings(_ret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L161"
        return { _0 : _ret, _1 : (null : go.Error) };
    }
