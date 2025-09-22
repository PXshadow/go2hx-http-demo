package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function _initCommonHeader():Void {
        go._internal.net.textproto.Textproto__commonheader._commonHeader = (({
            final x = new go.GoMap.GoStringMap<go.GoString>();
            x.__defaultValue__ = () -> ("" : go.GoString);
            {};
            x;
        } : go.GoMap<go.GoString, go.GoString>) : go.GoMap<go.GoString, go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L779"
        if ((new go.Slice<go.GoString>(39, 39, ...[
("Accept" : go.GoString),
("Accept-Charset" : go.GoString),
("Accept-Encoding" : go.GoString),
("Accept-Language" : go.GoString),
("Accept-Ranges" : go.GoString),
("Cache-Control" : go.GoString),
("Cc" : go.GoString),
("Connection" : go.GoString),
("Content-Id" : go.GoString),
("Content-Language" : go.GoString),
("Content-Length" : go.GoString),
("Content-Transfer-Encoding" : go.GoString),
("Content-Type" : go.GoString),
("Cookie" : go.GoString),
("Date" : go.GoString),
("Dkim-Signature" : go.GoString),
("Etag" : go.GoString),
("Expires" : go.GoString),
("From" : go.GoString),
("Host" : go.GoString),
("If-Modified-Since" : go.GoString),
("If-None-Match" : go.GoString),
("In-Reply-To" : go.GoString),
("Last-Modified" : go.GoString),
("Location" : go.GoString),
("Message-Id" : go.GoString),
("Mime-Version" : go.GoString),
("Pragma" : go.GoString),
("Received" : go.GoString),
("Return-Path" : go.GoString),
("Server" : go.GoString),
("Set-Cookie" : go.GoString),
("Subject" : go.GoString),
("To" : go.GoString),
("User-Agent" : go.GoString),
("Via" : go.GoString),
("X-Forwarded-For" : go.GoString),
("X-Imforwards" : go.GoString),
("X-Powered-By" : go.GoString)]).__setString__() : go.Slice<go.GoString>) != null) for (__0 => _v in (new go.Slice<go.GoString>(39, 39, ...[
("Accept" : go.GoString),
("Accept-Charset" : go.GoString),
("Accept-Encoding" : go.GoString),
("Accept-Language" : go.GoString),
("Accept-Ranges" : go.GoString),
("Cache-Control" : go.GoString),
("Cc" : go.GoString),
("Connection" : go.GoString),
("Content-Id" : go.GoString),
("Content-Language" : go.GoString),
("Content-Length" : go.GoString),
("Content-Transfer-Encoding" : go.GoString),
("Content-Type" : go.GoString),
("Cookie" : go.GoString),
("Date" : go.GoString),
("Dkim-Signature" : go.GoString),
("Etag" : go.GoString),
("Expires" : go.GoString),
("From" : go.GoString),
("Host" : go.GoString),
("If-Modified-Since" : go.GoString),
("If-None-Match" : go.GoString),
("In-Reply-To" : go.GoString),
("Last-Modified" : go.GoString),
("Location" : go.GoString),
("Message-Id" : go.GoString),
("Mime-Version" : go.GoString),
("Pragma" : go.GoString),
("Received" : go.GoString),
("Return-Path" : go.GoString),
("Server" : go.GoString),
("Set-Cookie" : go.GoString),
("Subject" : go.GoString),
("To" : go.GoString),
("User-Agent" : go.GoString),
("Via" : go.GoString),
("X-Forwarded-For" : go.GoString),
("X-Imforwards" : go.GoString),
("X-Powered-By" : go.GoString)]).__setString__() : go.Slice<go.GoString>)) {
            go._internal.net.textproto.Textproto__commonheader._commonHeader[_v] = _v?.__copy__();
        };
    }
