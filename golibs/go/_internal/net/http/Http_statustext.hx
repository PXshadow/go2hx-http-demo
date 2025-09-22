package go._internal.net.http;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.time.Time;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.syscall.js.Js;
import go._internal.internal.godebug.Godebug;
import go._internal.net.http.internal.Internal;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.log.Log;
import go._internal.fmt.Fmt;
import go._internal.context.Context;
import go._internal.encoding.base64.Base64;
import go._internal.net.http.internal.ascii.Ascii;
import go._internal.net.textproto.Textproto;
import go._internal.strconv.Strconv;
import go._internal.net.Net;
import go._internal.io.fs.Fs;
import go._internal.sort.Sort;
import go._internal.mime.Mime;
import go._internal.path.filepath.Filepath;
import go._internal.mime.multipart.Multipart;
import go._internal.path.Path;
import go._internal.encoding.binary.Binary;
import go._internal.runtime.Runtime;
import go._internal.bytes.Bytes;
import _internal.golangdotorg.x.net.http.httpguts.Httpguts;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.net.http.httptrace.Httptrace;
import go._internal.net.url.Url;
import _internal.golangdotorg.x.net.http.httpproxy.Httpproxy;
import _internal.golangdotorg.x.net.http2.hpack.Hpack;
import go._internal.sync.atomic_.Atomic_;
import go._internal.math.rand.Rand;
import go._internal.sync.Sync;
import go._internal.compress.gzip.Gzip;
import go._internal.crypto.tls.Tls;
import go._internal.container.list.List;
import go._internal.internal.safefilepath.Safefilepath;
function statusText(_code:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L82"
        {
            final __value__ = _code;
            if (__value__ == ((100 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L84"
                return ("Continue" : go.GoString);
            } else if (__value__ == ((101 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L86"
                return ("Switching Protocols" : go.GoString);
            } else if (__value__ == ((102 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L88"
                return ("Processing" : go.GoString);
            } else if (__value__ == ((103 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L90"
                return ("Early Hints" : go.GoString);
            } else if (__value__ == ((200 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L92"
                return ("OK" : go.GoString);
            } else if (__value__ == ((201 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L94"
                return ("Created" : go.GoString);
            } else if (__value__ == ((202 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L96"
                return ("Accepted" : go.GoString);
            } else if (__value__ == ((203 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L98"
                return ("Non-Authoritative Information" : go.GoString);
            } else if (__value__ == ((204 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L100"
                return ("No Content" : go.GoString);
            } else if (__value__ == ((205 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L102"
                return ("Reset Content" : go.GoString);
            } else if (__value__ == ((206 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L104"
                return ("Partial Content" : go.GoString);
            } else if (__value__ == ((207 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L106"
                return ("Multi-Status" : go.GoString);
            } else if (__value__ == ((208 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L108"
                return ("Already Reported" : go.GoString);
            } else if (__value__ == ((226 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L110"
                return ("IM Used" : go.GoString);
            } else if (__value__ == ((300 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L112"
                return ("Multiple Choices" : go.GoString);
            } else if (__value__ == ((301 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L114"
                return ("Moved Permanently" : go.GoString);
            } else if (__value__ == ((302 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L116"
                return ("Found" : go.GoString);
            } else if (__value__ == ((303 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L118"
                return ("See Other" : go.GoString);
            } else if (__value__ == ((304 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L120"
                return ("Not Modified" : go.GoString);
            } else if (__value__ == ((305 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L122"
                return ("Use Proxy" : go.GoString);
            } else if (__value__ == ((307 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L124"
                return ("Temporary Redirect" : go.GoString);
            } else if (__value__ == ((308 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L126"
                return ("Permanent Redirect" : go.GoString);
            } else if (__value__ == ((400 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L128"
                return ("Bad Request" : go.GoString);
            } else if (__value__ == ((401 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L130"
                return ("Unauthorized" : go.GoString);
            } else if (__value__ == ((402 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L132"
                return ("Payment Required" : go.GoString);
            } else if (__value__ == ((403 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L134"
                return ("Forbidden" : go.GoString);
            } else if (__value__ == ((404 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L136"
                return ("Not Found" : go.GoString);
            } else if (__value__ == ((405 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L138"
                return ("Method Not Allowed" : go.GoString);
            } else if (__value__ == ((406 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L140"
                return ("Not Acceptable" : go.GoString);
            } else if (__value__ == ((407 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L142"
                return ("Proxy Authentication Required" : go.GoString);
            } else if (__value__ == ((408 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L144"
                return ("Request Timeout" : go.GoString);
            } else if (__value__ == ((409 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L146"
                return ("Conflict" : go.GoString);
            } else if (__value__ == ((410 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L148"
                return ("Gone" : go.GoString);
            } else if (__value__ == ((411 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L150"
                return ("Length Required" : go.GoString);
            } else if (__value__ == ((412 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L152"
                return ("Precondition Failed" : go.GoString);
            } else if (__value__ == ((413 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L154"
                return ("Request Entity Too Large" : go.GoString);
            } else if (__value__ == ((414 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L156"
                return ("Request URI Too Long" : go.GoString);
            } else if (__value__ == ((415 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L158"
                return ("Unsupported Media Type" : go.GoString);
            } else if (__value__ == ((416 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L160"
                return ("Requested Range Not Satisfiable" : go.GoString);
            } else if (__value__ == ((417 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L162"
                return ("Expectation Failed" : go.GoString);
            } else if (__value__ == ((418 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L164"
                return ("I\'m a teapot" : go.GoString);
            } else if (__value__ == ((421 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L166"
                return ("Misdirected Request" : go.GoString);
            } else if (__value__ == ((422 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L168"
                return ("Unprocessable Entity" : go.GoString);
            } else if (__value__ == ((423 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L170"
                return ("Locked" : go.GoString);
            } else if (__value__ == ((424 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L172"
                return ("Failed Dependency" : go.GoString);
            } else if (__value__ == ((425 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L174"
                return ("Too Early" : go.GoString);
            } else if (__value__ == ((426 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L176"
                return ("Upgrade Required" : go.GoString);
            } else if (__value__ == ((428 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L178"
                return ("Precondition Required" : go.GoString);
            } else if (__value__ == ((429 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L180"
                return ("Too Many Requests" : go.GoString);
            } else if (__value__ == ((431 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L182"
                return ("Request Header Fields Too Large" : go.GoString);
            } else if (__value__ == ((451 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L184"
                return ("Unavailable For Legal Reasons" : go.GoString);
            } else if (__value__ == ((500 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L186"
                return ("Internal Server Error" : go.GoString);
            } else if (__value__ == ((501 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L188"
                return ("Not Implemented" : go.GoString);
            } else if (__value__ == ((502 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L190"
                return ("Bad Gateway" : go.GoString);
            } else if (__value__ == ((503 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L192"
                return ("Service Unavailable" : go.GoString);
            } else if (__value__ == ((504 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L194"
                return ("Gateway Timeout" : go.GoString);
            } else if (__value__ == ((505 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L196"
                return ("HTTP Version Not Supported" : go.GoString);
            } else if (__value__ == ((506 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L198"
                return ("Variant Also Negotiates" : go.GoString);
            } else if (__value__ == ((507 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L200"
                return ("Insufficient Storage" : go.GoString);
            } else if (__value__ == ((508 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L202"
                return ("Loop Detected" : go.GoString);
            } else if (__value__ == ((510 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L204"
                return ("Not Extended" : go.GoString);
            } else if (__value__ == ((511 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L206"
                return ("Network Authentication Required" : go.GoString);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/status.go#L208"
                return (go.Go.str() : go.GoString)?.__copy__();
            };
        };
    }
