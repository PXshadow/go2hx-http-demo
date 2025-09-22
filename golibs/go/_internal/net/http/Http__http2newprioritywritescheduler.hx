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
function _http2NewPriorityWriteScheduler(_cfg:go.Ref<go._internal.net.http.Http_t_http2prioritywriteschedulerconfig.T_http2PriorityWriteSchedulerConfig>):go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10919"
        if (({
            final value = _cfg;
            (value == null || (value : Dynamic).__nil__);
        })) {
            _cfg = (go.Go.setRef(({ maxClosedNodesInTree : (10 : go.GoInt), maxIdleNodesInTree : (10 : go.GoInt), throttleOutOfOrderWrites : false } : go._internal.net.http.Http_t_http2prioritywriteschedulerconfig.T_http2PriorityWriteSchedulerConfig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritywriteschedulerconfigdott_http2prioritywriteschedulerconfig.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritywriteschedulerconfigdotT_http2PriorityWriteSchedulerConfig })) : go.Ref<go._internal.net.http.Http_t_http2prioritywriteschedulerconfig.T_http2PriorityWriteSchedulerConfig>);
        };
        var _ws = (go.Go.setRef(({ _nodes : (({
            final x = new go.GoMap.GoIntMap<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>();
            x.__defaultValue__ = () -> (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
            {};
            x;
        } : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>) : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>), _maxClosedNodesInTree : (@:checkr _cfg ?? throw "null pointer dereference").maxClosedNodesInTree, _maxIdleNodesInTree : (@:checkr _cfg ?? throw "null pointer dereference").maxIdleNodesInTree, _enableWriteThrottle : (@:checkr _cfg ?? throw "null pointer dereference").throttleOutOfOrderWrites } : go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritywriteschedulerdott_http2prioritywritescheduler.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritywriteschedulerdotT_http2priorityWriteScheduler })) : go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler>);
        (@:checkr _ws ?? throw "null pointer dereference")._nodes[(0u32 : go.GoUInt32)] = (go.Go.setRef((@:checkr _ws ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode })) : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10936"
        if ((@:checkr _cfg ?? throw "null pointer dereference").throttleOutOfOrderWrites) {
            (@:checkr _ws ?? throw "null pointer dereference")._writeThrottleLimit = (1024 : go.GoInt32);
        } else {
            (@:checkr _ws ?? throw "null pointer dereference")._writeThrottleLimit = (2147483647 : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10941"
        return go.Go.asInterface(_ws, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritywriteschedulerdott_http2prioritywritescheduler.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritywriteschedulerdotT_http2priorityWriteScheduler }));
    }
