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
@:keep class PacketConn_static_extension {
    @:interfacetypeffun
    static public function setWriteDeadline(t:go._internal.net.Net_packetconn.PacketConn, _t:go._internal.time.Time_time.Time):go.Error return t.setWriteDeadline(_t);
    @:interfacetypeffun
    static public function setReadDeadline(t:go._internal.net.Net_packetconn.PacketConn, _t:go._internal.time.Time_time.Time):go.Error return t.setReadDeadline(_t);
    @:interfacetypeffun
    static public function setDeadline(t:go._internal.net.Net_packetconn.PacketConn, _t:go._internal.time.Time_time.Time):go.Error return t.setDeadline(_t);
    @:interfacetypeffun
    static public function localAddr(t:go._internal.net.Net_packetconn.PacketConn):go._internal.net.Net_addr.Addr return t.localAddr();
    @:interfacetypeffun
    static public function close(t:go._internal.net.Net_packetconn.PacketConn):go.Error return t.close();
    @:interfacetypeffun
    static public function writeTo(t:go._internal.net.Net_packetconn.PacketConn, _p:go.Slice<go.GoUInt8>, _addr:go._internal.net.Net_addr.Addr):{ var _0 : go.GoInt; var _1 : go.Error; } return t.writeTo(_p, _addr);
    @:interfacetypeffun
    static public function readFrom(t:go._internal.net.Net_packetconn.PacketConn, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.net.Net_addr.Addr; var _2 : go.Error; } return t.readFrom(_p);
}
