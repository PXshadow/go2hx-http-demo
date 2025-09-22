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
function _clearSyncMap(_m:go.Ref<go._internal.sync.Sync_map_.Map_>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L26"
        _m.range(function(_k:go.AnyInterface, __0:go.AnyInterface):Bool {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L27"
            _m.delete(_k);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L28"
            return true;
        });
    }
