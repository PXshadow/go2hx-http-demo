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
function _readMIMEHeader(_r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>, _maxMemory:go.GoInt64, _maxHeaders:go.GoInt64):{ var _0 : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader; var _1 : go.Error; } {
        trace("funclit");
        throw "not implemented: _readMIMEHeader";
    }
