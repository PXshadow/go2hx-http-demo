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
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.mime.multipart.Multipart_errmessagetoolarge.errMessageTooLarge, __tmp__1 = go._internal.mime.multipart.Multipart__multipartfiles._multipartFiles, __tmp__2 = go._internal.mime.multipart.Multipart__multipartmaxparts._multipartMaxParts, __tmp__3 = go._internal.mime.multipart.Multipart__emptyparams._emptyParams, __tmp__4 = go._internal.mime.multipart.Multipart__multipartmaxheaders._multipartMaxHeaders, __tmp__5 = go._internal.mime.multipart.Multipart__quoteescaper._quoteEscaper;
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
