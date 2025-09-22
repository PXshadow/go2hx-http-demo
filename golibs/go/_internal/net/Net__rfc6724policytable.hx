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
var _rfc6724policyTable : go._internal.net.Net_t_policytable.T_policyTable = (new go.Slice<go._internal.net.Net_t_policytableentry.T_policyTableEntry>(9, 9, ...[({ prefix : go._internal.net.netip.Netip_prefixfrom.prefixFrom(go._internal.net.netip.Netip_addrfrom16.addrFrom16((new go.GoArray<go.GoUInt8>(16, 16, ...[
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(1 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), (128 : go.GoInt))?.__copy__(), precedence : (50 : go.GoUInt8), label : (0 : go.GoUInt8) } : go._internal.net.Net_t_policytableentry.T_policyTableEntry), ({ prefix : go._internal.net.netip.Netip_prefixfrom.prefixFrom(go._internal.net.netip.Netip_addrfrom16.addrFrom16((new go.GoArray<go.GoUInt8>(16, 16, ...[
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(0 : go.GoUInt8),
(255 : go.GoUInt8),
(255 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), (96 : go.GoInt))?.__copy__(), precedence : (35 : go.GoUInt8), label : (4 : go.GoUInt8) } : go._internal.net.Net_t_policytableentry.T_policyTableEntry), ({ prefix : go._internal.net.netip.Netip_prefixfrom.prefixFrom(go._internal.net.netip.Netip_addrfrom16.addrFrom16((new go.GoArray<go.GoUInt8>(16, 16, ...[]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), (96 : go.GoInt))?.__copy__(), precedence : (1 : go.GoUInt8), label : (3 : go.GoUInt8) } : go._internal.net.Net_t_policytableentry.T_policyTableEntry), ({ prefix : go._internal.net.netip.Netip_prefixfrom.prefixFrom(go._internal.net.netip.Netip_addrfrom16.addrFrom16((new go.GoArray<go.GoUInt8>(16, 16, ...[(32 : go.GoUInt8), (1 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), (32 : go.GoInt))?.__copy__(), precedence : (5 : go.GoUInt8), label : (5 : go.GoUInt8) } : go._internal.net.Net_t_policytableentry.T_policyTableEntry), ({ prefix : go._internal.net.netip.Netip_prefixfrom.prefixFrom(go._internal.net.netip.Netip_addrfrom16.addrFrom16((new go.GoArray<go.GoUInt8>(16, 16, ...[(32 : go.GoUInt8), (2 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), (16 : go.GoInt))?.__copy__(), precedence : (30 : go.GoUInt8), label : (2 : go.GoUInt8) } : go._internal.net.Net_t_policytableentry.T_policyTableEntry), ({ prefix : go._internal.net.netip.Netip_prefixfrom.prefixFrom(go._internal.net.netip.Netip_addrfrom16.addrFrom16((new go.GoArray<go.GoUInt8>(16, 16, ...[(63 : go.GoUInt8), (254 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), (16 : go.GoInt))?.__copy__(), precedence : (1 : go.GoUInt8), label : (12 : go.GoUInt8) } : go._internal.net.Net_t_policytableentry.T_policyTableEntry), ({ prefix : go._internal.net.netip.Netip_prefixfrom.prefixFrom(go._internal.net.netip.Netip_addrfrom16.addrFrom16((new go.GoArray<go.GoUInt8>(16, 16, ...[(254 : go.GoUInt8), (192 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), (10 : go.GoInt))?.__copy__(), precedence : (1 : go.GoUInt8), label : (11 : go.GoUInt8) } : go._internal.net.Net_t_policytableentry.T_policyTableEntry), ({ prefix : go._internal.net.netip.Netip_prefixfrom.prefixFrom(go._internal.net.netip.Netip_addrfrom16.addrFrom16((new go.GoArray<go.GoUInt8>(16, 16, ...[(252 : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), (7 : go.GoInt))?.__copy__(), precedence : (3 : go.GoUInt8), label : (13 : go.GoUInt8) } : go._internal.net.Net_t_policytableentry.T_policyTableEntry), ({ prefix : go._internal.net.netip.Netip_prefixfrom.prefixFrom(go._internal.net.netip.Netip_addrfrom16.addrFrom16((new go.GoArray<go.GoUInt8>(16, 16, ...[]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__())?.__copy__(), (0 : go.GoInt))?.__copy__(), precedence : (40 : go.GoUInt8), label : (1 : go.GoUInt8) } : go._internal.net.Net_t_policytableentry.T_policyTableEntry)].concat([for (i in 9 ... (9 > 9 ? 9 : 9 : go.GoInt).toBasic()) ({} : go._internal.net.Net_t_policytableentry.T_policyTableEntry)])) : go._internal.net.Net_t_policytable.T_policyTable);
