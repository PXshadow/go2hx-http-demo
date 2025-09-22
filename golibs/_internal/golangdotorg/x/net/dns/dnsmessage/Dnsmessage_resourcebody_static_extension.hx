package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep class ResourceBody_static_extension {
    @:interfacetypeffun
    static public function goString(t:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourcebody.ResourceBody):go.GoString return t.goString();
    @:interfacetypeffun
    static public function _realType(t:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourcebody.ResourceBody):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_ return t._realType();
    @:interfacetypeffun
    static public function _pack(t:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourcebody.ResourceBody, _msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return t._pack(_msg, _compression, _compressionOff);
}
