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
function _skipLWSPChar(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L484"
        while ((((_b.length) > (0 : go.GoInt) : Bool) && (((_b[(0 : go.GoInt)] == (32 : go.GoUInt8)) || (_b[(0 : go.GoInt)] == (9 : go.GoUInt8)) : Bool)) : Bool)) {
            _b = (_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L487"
        return _b;
    }
