package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
@:structInit @:using(go._internal.compress.gzip.Gzip_header_static_extension.Header_static_extension) @:using(go._internal.compress.gzip.Gzip_header_static_extension.Header_static_extension) class Header {
    public var comment : go.GoString = "";
    public var extra : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var modTime : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var name : go.GoString = "";
    public var oS : go.GoUInt8 = 0;
    public function new(?comment:go.GoString, ?extra:go.Slice<go.GoUInt8>, ?modTime:go._internal.time.Time_time.Time, ?name:go.GoString, ?oS:go.GoUInt8) {
        if (comment != null) this.comment = comment;
        if (extra != null) this.extra = extra;
        if (modTime != null) this.modTime = modTime;
        if (name != null) this.name = name;
        if (oS != null) this.oS = oS;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "comment", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "extra", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "modTime", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "oS", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new Header(comment, extra, modTime, name, oS);
    }
}
