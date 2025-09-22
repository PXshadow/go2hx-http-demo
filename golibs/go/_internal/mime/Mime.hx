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
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.mime.Mime__errinvalidword._errInvalidWord, __tmp__1 = go._internal.mime.Mime__maxbase64len._maxBase64Len, __tmp__2 = go._internal.mime.Mime_errinvalidmediaparameter.errInvalidMediaParameter, __tmp__3 = go._internal.mime.Mime__builtintypeslower._builtinTypesLower, __tmp__4 = go._internal.mime.Mime__mimeglobs._mimeGlobs, __tmp__5 = go._internal.mime.Mime__typefiles._typeFiles;
            go._internal.mime.Mime__osinitmime._osInitMime = go._internal.mime.Mime__initmimeunix._initMimeUnix;
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
