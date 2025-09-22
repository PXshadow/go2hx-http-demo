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
function _mimeHeaderSize(_h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader):go.GoInt64 {
        var _size = (0 : go.GoInt64);
        _size = (400i64 : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L219"
        if (_h != null) for (_k => _vs in _h) {
            _size = (_size + ((_k.length : go.GoInt64)) : go.GoInt64);
            _size = (_size + ((200i64 : go.GoInt64)) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L222"
            if (_vs != null) for (__0 => _v in _vs) {
                _size = (_size + ((_v.length : go.GoInt64)) : go.GoInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L226"
        return _size;
    }
