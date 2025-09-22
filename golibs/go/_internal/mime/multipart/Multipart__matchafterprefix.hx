package go._internal.mime.multipart;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.strings.Strings;
import go._internal.bufio.Bufio;
import go._internal.mime.quotedprintable.Quotedprintable;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.rand.Rand;
import go._internal.fmt.Fmt;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.mime.Mime;
import go._internal.net.textproto.Textproto;
import go._internal.sort.Sort;
function _matchAfterPrefix(_buf:go.Slice<go.GoUInt8>, _prefix:go.Slice<go.GoUInt8>, _readErr:go.Error):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L296"
        if ((_buf.length) == ((_prefix.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L297"
            if (_readErr != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L298"
                return (1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L300"
            return (0 : go.GoInt);
        };
        var _c = (_buf[(_prefix.length : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L304"
        if ((((_c == ((32 : go.GoUInt8)) || _c == ((9 : go.GoUInt8)) : Bool) || _c == ((13 : go.GoUInt8)) : Bool) || (_c == (10 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L305"
            return (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L309"
        if (_c == ((45 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L310"
            if ((_buf.length) == (((_prefix.length) + (1 : go.GoInt) : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L311"
                if (_readErr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L313"
                    return (-1 : go.GoInt);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L315"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L317"
            if (_buf[((_prefix.length) + (1 : go.GoInt) : go.GoInt)] == ((45 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L318"
                return (1 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L322"
        return (-1 : go.GoInt);
    }
