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
function _readHosts():Void {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _now = (go._internal.time.Time_now.now()?.__copy__() : go._internal.time.Time_time.Time);
            var _hp = (go._internal.net.Net__testhookhostspath._testHookHostsPath?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L56"
            if (((_now.before(go._internal.net.Net__hosts._hosts._expire?.__copy__()) && go._internal.net.Net__hosts._hosts._path == (_hp) : Bool) && ((go._internal.net.Net__hosts._hosts._byName.length) > (0 : go.GoInt) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L57"
                return;
            };
            var __tmp__ = go._internal.net.Net__stat._stat(_hp?.__copy__()), _mtime:go._internal.time.Time_time.Time = __tmp__._0, _size:go.GoInt64 = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L60"
            if ((((_err == null && go._internal.net.Net__hosts._hosts._path == (_hp) : Bool) && go._internal.net.Net__hosts._hosts._mtime.equal(_mtime?.__copy__()) : Bool) && (go._internal.net.Net__hosts._hosts._size == _size) : Bool)) {
                go._internal.net.Net__hosts._hosts._expire = _now.add((5000000000i64 : go._internal.time.Time_duration.Duration))?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L62"
                return;
            };
            var _hs = (({
                final x = new go.GoMap.GoStringMap<go._internal.net.Net_t_byname.T_byName>();
                x.__defaultValue__ = () -> ({} : go._internal.net.Net_t_byname.T_byName);
                {};
                x;
            } : go.GoMap<go.GoString, go._internal.net.Net_t_byname.T_byName>) : go.GoMap<go.GoString, go._internal.net.Net_t_byname.T_byName>);
            var _is = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go.GoMap<go.GoString, go.Slice<go.GoString>>);
            var __tmp__ = go._internal.net.Net__open._open(_hp?.__copy__()), _file:go.Ref<go._internal.net.Net_t_file.T_file> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L69"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L70"
                if ((!go._internal.errors.Errors_is_.is_(_err, go._internal.io.fs.Fs_errnotexist.errNotExist) && !go._internal.errors.Errors_is_.is_(_err, go._internal.io.fs.Fs_errpermission.errPermission) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L71"
                    return;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L75"
            if (({
                final value = _file;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                {
                    final __f__ = _file._close;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L77"
                {
                    var __tmp__ = _file._readLine(), _line:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                    while (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L78"
                        {
                            var _i = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_line.__copy__(), (35 : go.GoUInt8)) : go.GoInt);
                            if ((_i >= (0 : go.GoInt) : Bool)) {
                                _line = (_line.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__();
                            };
                        };
var _f = go._internal.net.Net__getfields._getFields(_line.__copy__());
//"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L83"
                        if (((_f.length) < (2 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L84"
                            {
                                {
                                    var __tmp__ = _file._readLine();
                                    _line = @:tmpset0 __tmp__._0?.__copy__();
                                    _ok = @:tmpset0 __tmp__._1;
                                };
                                continue;
                            };
                        };
var _addr = (go._internal.net.Net__parseliteralip._parseLiteralIP(_f[(0 : go.GoInt)].__copy__()).__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L87"
                        if (_addr == ((go.Go.str() : go.GoString))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L88"
                            {
                                {
                                    var __tmp__ = _file._readLine();
                                    _line = @:tmpset0 __tmp__._0?.__copy__();
                                    _ok = @:tmpset0 __tmp__._1;
                                };
                                continue;
                            };
                        };
var _canonical:go.GoString = ("" : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L92"
                        {
                            var _i = (1 : go.GoInt);
                            while ((_i < (_f.length) : Bool)) {
                                var _name = (go._internal.net.Net__absdomainname._absDomainName(_f[(_i : go.GoInt)].__copy__()).__copy__() : go.GoString);
var _h = (_f[(_i : go.GoInt)] : go.Slice<go.GoUInt8>);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L95"
                                go._internal.net.Net__lowerasciibytes._lowerASCIIBytes(_h);
var _key = (go._internal.net.Net__absdomainname._absDomainName((_h : go.GoString).__copy__()).__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L98"
                                if (_i == ((1 : go.GoInt))) {
                                    _canonical = _key.__copy__();
                                };
_is[_addr] = ((_is[_addr] ?? (null : go.Slice<go.GoString>)).__append__(_name.__copy__()) : go.Slice<go.GoString>);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L104"
                                {
                                    var __tmp__ = (_hs != null && _hs.__exists__(_key.__copy__()) ? { _0 : _hs[_key.__copy__()], _1 : true } : { _0 : ({} : go._internal.net.Net_t_byname.T_byName), _1 : false }), _v:go._internal.net.Net_t_byname.T_byName = __tmp__._0, _ok:Bool = __tmp__._1;
                                    if (_ok) {
                                        _hs[_key] = ({ _addrs : (_v._addrs.__append__(_addr.__copy__()) : go.Slice<go.GoString>), _canonicalName : _v._canonicalName.__copy__() } : go._internal.net.Net_t_byname.T_byName);
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/hosts.go#L109"
                                        {
                                            _i++;
                                            continue;
                                        };
                                    };
                                };
_hs[_key] = ({ _addrs : (new go.Slice<go.GoString>(1, 1, ...[_addr.__copy__()]).__setString__() : go.Slice<go.GoString>), _canonicalName : _canonical.__copy__() } : go._internal.net.Net_t_byname.T_byName);
                                _i++;
                            };
                        };
                        {
                            var __tmp__ = _file._readLine();
                            _line = @:tmpset0 __tmp__._0?.__copy__();
                            _ok = @:tmpset0 __tmp__._1;
                        };
                    };
                };
            };
            go._internal.net.Net__hosts._hosts._expire = _now.add((5000000000i64 : go._internal.time.Time_duration.Duration))?.__copy__();
            go._internal.net.Net__hosts._hosts._path = _hp?.__copy__();
            go._internal.net.Net__hosts._hosts._byName = _hs;
            go._internal.net.Net__hosts._hosts._byAddr = _is;
            go._internal.net.Net__hosts._hosts._mtime = _mtime?.__copy__();
            go._internal.net.Net__hosts._hosts._size = _size;
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return;
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return;
            };
        };
    }
