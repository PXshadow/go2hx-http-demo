package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
@:structInit @:using(go._internal.math.big.Big_t_bytereader_static_extension.T_byteReader_static_extension) @:using(go._internal.math.big.Big_t_bytereader_static_extension.T_byteReader_static_extension) class T_byteReader {
    @:embedded
    public var scanState : go._internal.fmt.Fmt_scanstate.ScanState = (null : go._internal.fmt.Fmt_scanstate.ScanState);
    public function new(?scanState:go._internal.fmt.Fmt_scanstate.ScanState) {
        if (scanState != null) this.scanState = scanState;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "scanState", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_scanstatedotscanstate.__type__godot_internaldotfmtdotFmt_scanstatedotScanState }, optional : false }])));
    public var read(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_read():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check31 (this.scanState ?? throw "null pointer dereference").read;
    public var readRune(get, never) : () -> { var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readRune():() -> { var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return @:check31 (this.scanState ?? throw "null pointer dereference").readRune;
    public var skipSpace(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_skipSpace():() -> Void return @:check31 (this.scanState ?? throw "null pointer dereference").skipSpace;
    public var token(get, never) : (Bool, go.GoInt32 -> Bool) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_token():(Bool, go.GoInt32 -> Bool) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check31 (this.scanState ?? throw "null pointer dereference").token;
    public var unreadRune(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unreadRune():() -> go.Error return @:check31 (this.scanState ?? throw "null pointer dereference").unreadRune;
    public var width(get, never) : () -> { var _0 : go.GoInt; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_width():() -> { var _0 : go.GoInt; var _1 : Bool; } return @:check31 (this.scanState ?? throw "null pointer dereference").width;
    public function __copy__() {
        return new T_byteReader(scanState);
    }
}
