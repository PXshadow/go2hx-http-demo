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
function _requestBodyRemains(_rc:go._internal.io.Io_readcloser.ReadCloser):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2115"
        if (({
            final __t__ = _rc;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody)))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2116"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2118"
        {
            final __type__ = _rc;
            if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_expectcontinuereaderdott_expectcontinuereader.__type__godot_internaldotnetdothttpdotHttp_t_expectcontinuereaderdotT_expectContinueReader }))) {
                var _v:go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2120"
                return go._internal.net.http.Http__requestbodyremains._requestBodyRemains((@:checkr _v ?? throw "null pointer dereference")._readCloser);
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body }))) {
                var _v:go.Ref<go._internal.net.http.Http_t_body.T_body> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_body.T_body>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_body.T_body>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_body.T_body>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2122"
                return _v._bodyRemains();
            } else {
                var _v:go._internal.io.Io_readcloser.ReadCloser = __type__ == null ? (null : go._internal.io.Io_readcloser.ReadCloser) : cast __type__;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2124"
                throw new go.AnyInterface((("unexpected type " : go.GoString) + go._internal.fmt.Fmt_sprintf.sprintf(("%T" : go.GoString), ({
                    final __t__ = _rc;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
    }
