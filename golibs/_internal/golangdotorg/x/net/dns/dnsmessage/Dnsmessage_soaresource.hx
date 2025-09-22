package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource_static_extension.SOAResource_static_extension) @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource_static_extension.SOAResource_static_extension) class SOAResource {
    public var nS : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name = ({} : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name);
    public var mBox : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name = ({} : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name);
    public var serial : go.GoUInt32 = 0;
    public var refresh : go.GoUInt32 = 0;
    public var retry : go.GoUInt32 = 0;
    public var expire : go.GoUInt32 = 0;
    public var minTTL : go.GoUInt32 = 0;
    public function new(?nS:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name, ?mBox:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name, ?serial:go.GoUInt32, ?refresh:go.GoUInt32, ?retry:go.GoUInt32, ?expire:go.GoUInt32, ?minTTL:go.GoUInt32) {
        if (nS != null) this.nS = nS;
        if (mBox != null) this.mBox = mBox;
        if (serial != null) this.serial = serial;
        if (refresh != null) this.refresh = refresh;
        if (retry != null) this.retry = retry;
        if (expire != null) this.expire = expire;
        if (minTTL != null) this.minTTL = minTTL;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "nS", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_namedotname.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_namedotName }, optional : false }, { name : "mBox", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_namedotname.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_namedotName }, optional : false }, { name : "serial", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "refresh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "retry", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "expire", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "minTTL", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new SOAResource(nS, mBox, serial, refresh, retry, expire, minTTL);
    }
}
