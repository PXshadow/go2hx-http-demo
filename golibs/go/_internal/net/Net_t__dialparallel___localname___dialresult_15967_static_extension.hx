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
@:keep @:allow(go._internal.net.Net.T__dialParallel___localname___dialResult_15967_asInterface) class T__dialParallel___localname___dialResult_15967_static_extension {
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.Net_t__dialparallel___localname___dialresult_15967.T__dialParallel___localname___dialResult_15967, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteDeadline( __self__:go._internal.net.Net_t__dialparallel___localname___dialresult_15967.T__dialParallel___localname___dialResult_15967, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadDeadline( __self__:go._internal.net.Net_t__dialparallel___localname___dialresult_15967.T__dialParallel___localname___dialResult_15967, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setDeadline( __self__:go._internal.net.Net_t__dialparallel___localname___dialresult_15967.T__dialParallel___localname___dialResult_15967, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function remoteAddr( __self__:go._internal.net.Net_t__dialparallel___localname___dialresult_15967.T__dialParallel___localname___dialResult_15967):go._internal.net.Net_addr.Addr return @:_5 __self__.remoteAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.net.Net_t__dialparallel___localname___dialresult_15967.T__dialParallel___localname___dialResult_15967, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function localAddr( __self__:go._internal.net.Net_t__dialparallel___localname___dialresult_15967.T__dialParallel___localname___dialResult_15967):go._internal.net.Net_addr.Addr return @:_5 __self__.localAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function error( __self__:go._internal.net.Net_t__dialparallel___localname___dialresult_15967.T__dialParallel___localname___dialResult_15967):go.GoString return @:_5 __self__.error();
    @:embedded
    @:embeddededffieldsffun
    public static function close( __self__:go._internal.net.Net_t__dialparallel___localname___dialresult_15967.T__dialParallel___localname___dialResult_15967):go.Error return @:_5 __self__.close();
}
