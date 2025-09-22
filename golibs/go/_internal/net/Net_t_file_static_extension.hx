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
@:keep @:allow(go._internal.net.Net.T_file_asInterface) class T_file_static_extension {
    @:keep
    @:tdfield
    static public function _stat( _f:go.Ref<go._internal.net.Net_t_file.T_file>):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.GoInt64; var _2 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.net.Net_t_file.T_file> = _f;
        var _mtime = ({} : go._internal.time.Time_time.Time), _size = (0 : go.GoInt64), _err = (null : go.Error);
        var __tmp__ = (@:checkr _f ?? throw "null pointer dereference")._file.stat(), _st:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L69"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L70"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.time.Time_time.Time; var _1 : go.GoInt64; var _2 : go.Error; } = { _0 : (new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time), _1 : (0i64 : go.GoInt64), _2 : _err };
                _mtime = __tmp__._0;
                _size = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L72"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.time.Time_time.Time; var _1 : go.GoInt64; var _2 : go.Error; } = { _0 : _st.modTime()?.__copy__(), _1 : _st.size(), _2 : (null : go.Error) };
            _mtime = __tmp__._0;
            _size = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readLine( _f:go.Ref<go._internal.net.Net_t_file.T_file>):{ var _0 : go.GoString; var _1 : Bool; } {
        @:recv var _f:go.Ref<go._internal.net.Net_t_file.T_file> = _f;
        var _s = ("" : go.GoString), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L50"
        {
            {
                var __tmp__ = _f._getLineFromData();
                _s = @:tmpset0 __tmp__._0?.__copy__();
                _ok = @:tmpset0 __tmp__._1;
            };
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L51"
                return { _0 : _s, _1 : _ok };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L53"
        if ((((@:checkr _f ?? throw "null pointer dereference")._data.length) < (@:checkr _f ?? throw "null pointer dereference")._data.capacity : Bool)) {
            var _ln = ((@:checkr _f ?? throw "null pointer dereference")._data.length : go.GoInt);
            var __tmp__ = go._internal.io.Io_readfull.readFull(go.Go.asInterface((@:checkr _f ?? throw "null pointer dereference")._file, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile })), ((@:checkr _f ?? throw "null pointer dereference")._data.__slice__(_ln, (@:checkr _f ?? throw "null pointer dereference")._data.capacity) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L56"
            if ((_n >= (0 : go.GoInt) : Bool)) {
                (@:checkr _f ?? throw "null pointer dereference")._data = ((@:checkr _f ?? throw "null pointer dereference")._data.__slice__((0 : go.GoInt), (_ln + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L59"
            if (((({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == ({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })) || (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == ({
                final __t__ = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })) : Bool)) {
                (@:checkr _f ?? throw "null pointer dereference")._atEOF = true;
            };
        };
        {
            var __tmp__ = _f._getLineFromData();
            _s = @:tmpset0 __tmp__._0?.__copy__();
            _ok = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L64"
        return { _0 : _s, _1 : _ok };
    }
    @:keep
    @:tdfield
    static public function _getLineFromData( _f:go.Ref<go._internal.net.Net_t_file.T_file>):{ var _0 : go.GoString; var _1 : Bool; } {
        @:recv var _f:go.Ref<go._internal.net.Net_t_file.T_file> = _f;
        var _s = ("" : go.GoString), _ok = false;
        var _data = (@:checkr _f ?? throw "null pointer dereference")._data;
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L28"
        {
            _i = (0 : go.GoInt);
            while ((_i < (_data.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L29"
                if (_data[(_i : go.GoInt)] == ((10 : go.GoUInt8))) {
                    _s = ((_data.__slice__((0 : go.GoInt), _i) : go.Slice<go.GoUInt8>) : go.GoString).__copy__();
                    _ok = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L33"
                    _i++;
                    var _n = ((_data.length) - _i : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L35"
                    (_data.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__((_data.__slice__(_i) : go.Slice<go.GoUInt8>));
                    (@:checkr _f ?? throw "null pointer dereference")._data = (_data.__slice__((0 : go.GoInt), _n) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L37"
                    return { _0 : _s, _1 : _ok };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L40"
        if (((@:checkr _f ?? throw "null pointer dereference")._atEOF && (((@:checkr _f ?? throw "null pointer dereference")._data.length) > (0 : go.GoInt) : Bool) : Bool)) {
            _s = (_data : go.GoString)?.__copy__();
            (@:checkr _f ?? throw "null pointer dereference")._data = ((@:checkr _f ?? throw "null pointer dereference")._data.__slice__((0 : go.GoInt), (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
            _ok = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L46"
        return { _0 : _s, _1 : _ok };
    }
    @:keep
    @:tdfield
    static public function _close( _f:go.Ref<go._internal.net.Net_t_file.T_file>):Void {
        @:recv var _f:go.Ref<go._internal.net.Net_t_file.T_file> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/parse.go#L23"
        (@:checkr _f ?? throw "null pointer dereference")._file.close();
    }
}
