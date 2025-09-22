package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
function _parseNSSConf(_f:go.Ref<go._internal.net.Net_t_file.T_file>):go.Ref<go._internal.net.Net_t_nssconf.T_nssConf> {
        var _conf = (go.Go.setRef(({} : go._internal.net.Net_t_nssconf.T_nssConf), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_nssconfdott_nssconf.__type__godot_internaldotnetdotNet_t_nssconfdotT_nssConf })) : go.Ref<go._internal.net.Net_t_nssconf.T_nssConf>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L167"
        {
            var __tmp__ = _f._readLine(), _line:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
            while (_ok) {
                _line = go._internal.net.Net__trimspace._trimSpace(go._internal.net.Net__removecomment._removeComment(_line.__copy__()).__copy__()).__copy__();
//"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L169"
                if ((_line.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L170"
                    {
                        {
                            var __tmp__ = _f._readLine();
                            _line = @:tmpset0 __tmp__._0?.__copy__();
                            _ok = @:tmpset0 __tmp__._1;
                        };
                        continue;
                    };
                };
var _colon = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_line.__copy__(), (58 : go.GoUInt8)) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L173"
                if (_colon == ((-1 : go.GoInt))) {
                    (@:checkr _conf ?? throw "null pointer dereference")._err = go._internal.errors.Errors_new_.new_(("no colon on line" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L175"
                    return _conf;
                };
var _db = (go._internal.net.Net__trimspace._trimSpace((_line.__slice__(0, _colon) : go.GoString).__copy__()).__copy__() : go.GoString);
var _srcs = ((_line.__slice__((_colon + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L179"
                while (true) {
                    _srcs = go._internal.net.Net__trimspace._trimSpace(_srcs?.__copy__())?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L181"
                    if ((_srcs.length) == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L182"
                        break;
                    };
                    var _sp = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_srcs?.__copy__(), (32 : go.GoUInt8)) : go.GoInt);
                    var _src:go.GoString = ("" : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L186"
                    if (_sp == ((-1 : go.GoInt))) {
                        _src = _srcs?.__copy__();
                        _srcs = (go.Go.str() : go.GoString)?.__copy__();
                    } else {
                        _src = (_srcs.__slice__(0, _sp) : go.GoString)?.__copy__();
                        _srcs = go._internal.net.Net__trimspace._trimSpace((_srcs.__slice__((_sp + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__())?.__copy__();
                    };
                    var _criteria:go.Slice<go._internal.net.Net_t_nsscriterion.T_nssCriterion> = (null : go.Slice<go._internal.net.Net_t_nsscriterion.T_nssCriterion>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L195"
                    if ((((_srcs.length) > (0 : go.GoInt) : Bool) && (_srcs[(0 : go.GoInt)] == (91 : go.GoUInt8)) : Bool)) {
                        var _bclose = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_srcs?.__copy__(), (93 : go.GoUInt8)) : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L197"
                        if (_bclose == ((-1 : go.GoInt))) {
                            (@:checkr _conf ?? throw "null pointer dereference")._err = go._internal.errors.Errors_new_.new_(("unclosed criterion bracket" : go.GoString));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L199"
                            return _conf;
                        };
                        var _err:go.Error = (null : go.Error);
                        {
                            var __tmp__ = go._internal.net.Net__parsecriteria._parseCriteria((_srcs.__slice__((1 : go.GoInt), _bclose) : go.GoString)?.__copy__());
                            _criteria = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L203"
                        if (_err != null) {
                            (@:checkr _conf ?? throw "null pointer dereference")._err = go._internal.errors.Errors_new_.new_((("invalid criteria: " : go.GoString) + (_srcs.__slice__((1 : go.GoInt), _bclose) : go.GoString)?.__copy__() : go.GoString)?.__copy__());
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L205"
                            return _conf;
                        };
                        _srcs = (_srcs.__slice__((_bclose + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L209"
                    if ((@:checkr _conf ?? throw "null pointer dereference")._sources == null) {
                        (@:checkr _conf ?? throw "null pointer dereference")._sources = (({
                            final x = new go.GoMap.GoStringMap<go.Slice<go._internal.net.Net_t_nsssource.T_nssSource>>();
                            x.__defaultValue__ = () -> (null : go.Slice<go._internal.net.Net_t_nsssource.T_nssSource>);
                            {};
                            x;
                        } : go.GoMap<go.GoString, go.Slice<go._internal.net.Net_t_nsssource.T_nssSource>>) : go.GoMap<go.GoString, go.Slice<go._internal.net.Net_t_nsssource.T_nssSource>>);
                    };
                    (@:checkr _conf ?? throw "null pointer dereference")._sources[_db] = (((@:checkr _conf ?? throw "null pointer dereference")._sources[_db] ?? (null : go.Slice<go._internal.net.Net_t_nsssource.T_nssSource>)).__append__(({ _source : _src?.__copy__(), _criteria : _criteria } : go._internal.net.Net_t_nsssource.T_nssSource)) : go.Slice<go._internal.net.Net_t_nsssource.T_nssSource>);
                };
                {
                    var __tmp__ = _f._readLine();
                    _line = @:tmpset0 __tmp__._0?.__copy__();
                    _ok = @:tmpset0 __tmp__._1;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L218"
        return _conf;
    }
