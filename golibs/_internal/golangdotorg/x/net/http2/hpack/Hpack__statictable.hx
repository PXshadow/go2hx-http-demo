package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
var _staticTable : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable> = (go.Go.setRef(({ _evictCount : (0i64 : go.GoUInt64), _byName : ({
        final x = new go.GoMap.GoStringMap<go.GoUInt64>();
        x.__defaultValue__ = () -> (0 : go.GoUInt64);
        x.set((":authority" : go.GoString), (1i64 : go.GoUInt64));
x.set((":method" : go.GoString), (3i64 : go.GoUInt64));
x.set((":path" : go.GoString), (5i64 : go.GoUInt64));
x.set((":scheme" : go.GoString), (7i64 : go.GoUInt64));
x.set((":status" : go.GoString), (14i64 : go.GoUInt64));
x.set(("accept-charset" : go.GoString), (15i64 : go.GoUInt64));
x.set(("accept-encoding" : go.GoString), (16i64 : go.GoUInt64));
x.set(("accept-language" : go.GoString), (17i64 : go.GoUInt64));
x.set(("accept-ranges" : go.GoString), (18i64 : go.GoUInt64));
x.set(("accept" : go.GoString), (19i64 : go.GoUInt64));
x.set(("access-control-allow-origin" : go.GoString), (20i64 : go.GoUInt64));
x.set(("age" : go.GoString), (21i64 : go.GoUInt64));
x.set(("allow" : go.GoString), (22i64 : go.GoUInt64));
x.set(("authorization" : go.GoString), (23i64 : go.GoUInt64));
x.set(("cache-control" : go.GoString), (24i64 : go.GoUInt64));
x.set(("content-disposition" : go.GoString), (25i64 : go.GoUInt64));
x.set(("content-encoding" : go.GoString), (26i64 : go.GoUInt64));
x.set(("content-language" : go.GoString), (27i64 : go.GoUInt64));
x.set(("content-length" : go.GoString), (28i64 : go.GoUInt64));
x.set(("content-location" : go.GoString), (29i64 : go.GoUInt64));
x.set(("content-range" : go.GoString), (30i64 : go.GoUInt64));
x.set(("content-type" : go.GoString), (31i64 : go.GoUInt64));
x.set(("cookie" : go.GoString), (32i64 : go.GoUInt64));
x.set(("date" : go.GoString), (33i64 : go.GoUInt64));
x.set(("etag" : go.GoString), (34i64 : go.GoUInt64));
x.set(("expect" : go.GoString), (35i64 : go.GoUInt64));
x.set(("expires" : go.GoString), (36i64 : go.GoUInt64));
x.set(("from" : go.GoString), (37i64 : go.GoUInt64));
x.set(("host" : go.GoString), (38i64 : go.GoUInt64));
x.set(("if-match" : go.GoString), (39i64 : go.GoUInt64));
x.set(("if-modified-since" : go.GoString), (40i64 : go.GoUInt64));
x.set(("if-none-match" : go.GoString), (41i64 : go.GoUInt64));
x.set(("if-range" : go.GoString), (42i64 : go.GoUInt64));
x.set(("if-unmodified-since" : go.GoString), (43i64 : go.GoUInt64));
x.set(("last-modified" : go.GoString), (44i64 : go.GoUInt64));
x.set(("link" : go.GoString), (45i64 : go.GoUInt64));
x.set(("location" : go.GoString), (46i64 : go.GoUInt64));
x.set(("max-forwards" : go.GoString), (47i64 : go.GoUInt64));
x.set(("proxy-authenticate" : go.GoString), (48i64 : go.GoUInt64));
x.set(("proxy-authorization" : go.GoString), (49i64 : go.GoUInt64));
x.set(("range" : go.GoString), (50i64 : go.GoUInt64));
x.set(("referer" : go.GoString), (51i64 : go.GoUInt64));
x.set(("refresh" : go.GoString), (52i64 : go.GoUInt64));
x.set(("retry-after" : go.GoString), (53i64 : go.GoUInt64));
x.set(("server" : go.GoString), (54i64 : go.GoUInt64));
x.set(("set-cookie" : go.GoString), (55i64 : go.GoUInt64));
x.set(("strict-transport-security" : go.GoString), (56i64 : go.GoUInt64));
x.set(("transfer-encoding" : go.GoString), (57i64 : go.GoUInt64));
x.set(("user-agent" : go.GoString), (58i64 : go.GoUInt64));
x.set(("vary" : go.GoString), (59i64 : go.GoUInt64));
x.set(("via" : go.GoString), (60i64 : go.GoUInt64));
x.set(("www-authenticate" : go.GoString), (61i64 : go.GoUInt64));
        x;
    } : go.GoMap<go.GoString, go.GoUInt64>), _byNameValue : ({
        final x = new go.GoMap.GoObjectMap<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue, go.GoUInt64>();
        x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_t_pairnamevaluedott_pairnamevalue.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_t_pairnamevaluedotT_pairNameValue);
        x.__defaultValue__ = () -> (0 : go.GoUInt64);
        x.set(({ _name : (":authority" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (1i64 : go.GoUInt64));
x.set(({ _name : (":method" : go.GoString), _value : ("GET" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (2i64 : go.GoUInt64));
x.set(({ _name : (":method" : go.GoString), _value : ("POST" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (3i64 : go.GoUInt64));
x.set(({ _name : (":path" : go.GoString), _value : ("/" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (4i64 : go.GoUInt64));
x.set(({ _name : (":path" : go.GoString), _value : ("/index.html" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (5i64 : go.GoUInt64));
x.set(({ _name : (":scheme" : go.GoString), _value : ("http" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (6i64 : go.GoUInt64));
x.set(({ _name : (":scheme" : go.GoString), _value : ("https" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (7i64 : go.GoUInt64));
x.set(({ _name : (":status" : go.GoString), _value : ("200" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (8i64 : go.GoUInt64));
x.set(({ _name : (":status" : go.GoString), _value : ("204" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (9i64 : go.GoUInt64));
x.set(({ _name : (":status" : go.GoString), _value : ("206" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (10i64 : go.GoUInt64));
x.set(({ _name : (":status" : go.GoString), _value : ("304" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (11i64 : go.GoUInt64));
x.set(({ _name : (":status" : go.GoString), _value : ("400" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (12i64 : go.GoUInt64));
x.set(({ _name : (":status" : go.GoString), _value : ("404" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (13i64 : go.GoUInt64));
x.set(({ _name : (":status" : go.GoString), _value : ("500" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (14i64 : go.GoUInt64));
x.set(({ _name : ("accept-charset" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (15i64 : go.GoUInt64));
x.set(({ _name : ("accept-encoding" : go.GoString), _value : ("gzip, deflate" : go.GoString) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (16i64 : go.GoUInt64));
x.set(({ _name : ("accept-language" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (17i64 : go.GoUInt64));
x.set(({ _name : ("accept-ranges" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (18i64 : go.GoUInt64));
x.set(({ _name : ("accept" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (19i64 : go.GoUInt64));
x.set(({ _name : ("access-control-allow-origin" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (20i64 : go.GoUInt64));
x.set(({ _name : ("age" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (21i64 : go.GoUInt64));
x.set(({ _name : ("allow" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (22i64 : go.GoUInt64));
x.set(({ _name : ("authorization" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (23i64 : go.GoUInt64));
x.set(({ _name : ("cache-control" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (24i64 : go.GoUInt64));
x.set(({ _name : ("content-disposition" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (25i64 : go.GoUInt64));
x.set(({ _name : ("content-encoding" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (26i64 : go.GoUInt64));
x.set(({ _name : ("content-language" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (27i64 : go.GoUInt64));
x.set(({ _name : ("content-length" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (28i64 : go.GoUInt64));
x.set(({ _name : ("content-location" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (29i64 : go.GoUInt64));
x.set(({ _name : ("content-range" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (30i64 : go.GoUInt64));
x.set(({ _name : ("content-type" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (31i64 : go.GoUInt64));
x.set(({ _name : ("cookie" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (32i64 : go.GoUInt64));
x.set(({ _name : ("date" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (33i64 : go.GoUInt64));
x.set(({ _name : ("etag" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (34i64 : go.GoUInt64));
x.set(({ _name : ("expect" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (35i64 : go.GoUInt64));
x.set(({ _name : ("expires" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (36i64 : go.GoUInt64));
x.set(({ _name : ("from" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (37i64 : go.GoUInt64));
x.set(({ _name : ("host" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (38i64 : go.GoUInt64));
x.set(({ _name : ("if-match" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (39i64 : go.GoUInt64));
x.set(({ _name : ("if-modified-since" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (40i64 : go.GoUInt64));
x.set(({ _name : ("if-none-match" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (41i64 : go.GoUInt64));
x.set(({ _name : ("if-range" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (42i64 : go.GoUInt64));
x.set(({ _name : ("if-unmodified-since" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (43i64 : go.GoUInt64));
x.set(({ _name : ("last-modified" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (44i64 : go.GoUInt64));
x.set(({ _name : ("link" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (45i64 : go.GoUInt64));
x.set(({ _name : ("location" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (46i64 : go.GoUInt64));
x.set(({ _name : ("max-forwards" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (47i64 : go.GoUInt64));
x.set(({ _name : ("proxy-authenticate" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (48i64 : go.GoUInt64));
x.set(({ _name : ("proxy-authorization" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (49i64 : go.GoUInt64));
x.set(({ _name : ("range" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (50i64 : go.GoUInt64));
x.set(({ _name : ("referer" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (51i64 : go.GoUInt64));
x.set(({ _name : ("refresh" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (52i64 : go.GoUInt64));
x.set(({ _name : ("retry-after" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (53i64 : go.GoUInt64));
x.set(({ _name : ("server" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (54i64 : go.GoUInt64));
x.set(({ _name : ("set-cookie" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (55i64 : go.GoUInt64));
x.set(({ _name : ("strict-transport-security" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (56i64 : go.GoUInt64));
x.set(({ _name : ("transfer-encoding" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (57i64 : go.GoUInt64));
x.set(({ _name : ("user-agent" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (58i64 : go.GoUInt64));
x.set(({ _name : ("vary" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (59i64 : go.GoUInt64));
x.set(({ _name : ("via" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (60i64 : go.GoUInt64));
x.set(({ _name : ("www-authenticate" : go.GoString), _value : (go.Go.str() : go.GoString)?.__copy__() } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue), (61i64 : go.GoUInt64));
        cast x;
    } : go.GoMap<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue, go.GoUInt64>), _ents : (new go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>(61, 61, ...[
({ name : (":authority" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":method" : go.GoString), value : ("GET" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":method" : go.GoString), value : ("POST" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":path" : go.GoString), value : ("/" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":path" : go.GoString), value : ("/index.html" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":scheme" : go.GoString), value : ("http" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":scheme" : go.GoString), value : ("https" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":status" : go.GoString), value : ("200" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":status" : go.GoString), value : ("204" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":status" : go.GoString), value : ("206" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":status" : go.GoString), value : ("304" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":status" : go.GoString), value : ("400" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":status" : go.GoString), value : ("404" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : (":status" : go.GoString), value : ("500" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("accept-charset" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("accept-encoding" : go.GoString), value : ("gzip, deflate" : go.GoString), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("accept-language" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("accept-ranges" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("accept" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("access-control-allow-origin" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("age" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("allow" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("authorization" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("cache-control" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("content-disposition" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("content-encoding" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("content-language" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("content-length" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("content-location" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("content-range" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("content-type" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("cookie" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("date" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("etag" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("expect" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("expires" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("from" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("host" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("if-match" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("if-modified-since" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("if-none-match" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("if-range" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("if-unmodified-since" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("last-modified" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("link" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("location" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("max-forwards" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("proxy-authenticate" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("proxy-authorization" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("range" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("referer" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("refresh" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("retry-after" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("server" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("set-cookie" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("strict-transport-security" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("transfer-encoding" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("user-agent" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("vary" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("via" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField),
({ name : ("www-authenticate" : go.GoString), value : (go.Go.str() : go.GoString)?.__copy__(), sensitive : false } : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField)].concat([for (i in 61 ... (61 > 61 ? 61 : 61 : go.GoInt).toBasic()) ({} : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField)])) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>) } : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_t_headerfieldtabledott_headerfieldtable.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_t_headerfieldtabledotT_headerFieldTable })) : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable.T_headerFieldTable>);
