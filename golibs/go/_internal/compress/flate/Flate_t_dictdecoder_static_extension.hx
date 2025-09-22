package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.T_dictDecoder_asInterface) class T_dictDecoder_static_extension {
    @:keep
    @:tdfield
    static public function _readFlush( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>):go.Slice<go.GoUInt8> {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        var _toRead = ((@:checkr _dd ?? throw "null pointer dereference")._hist.__slice__((@:checkr _dd ?? throw "null pointer dereference")._rdPos, (@:checkr _dd ?? throw "null pointer dereference")._wrPos) : go.Slice<go.GoUInt8>);
        (@:checkr _dd ?? throw "null pointer dereference")._rdPos = (@:checkr _dd ?? throw "null pointer dereference")._wrPos;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L177"
        if ((@:checkr _dd ?? throw "null pointer dereference")._wrPos == (((@:checkr _dd ?? throw "null pointer dereference")._hist.length))) {
            {
                final __tmp__0 = (0 : go.GoInt);
                final __tmp__1 = (0 : go.GoInt);
                (@:checkr _dd ?? throw "null pointer dereference")._wrPos = @:binopAssign __tmp__0;
                (@:checkr _dd ?? throw "null pointer dereference")._rdPos = @:binopAssign __tmp__1;
            };
            (@:checkr _dd ?? throw "null pointer dereference")._full = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L181"
        return _toRead;
    }
    @:keep
    @:tdfield
    static public function _tryWriteCopy( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>, _dist:go.GoInt, _length:go.GoInt):go.GoInt {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        var _dstPos = ((@:checkr _dd ?? throw "null pointer dereference")._wrPos : go.GoInt);
        var _endPos = (_dstPos + _length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L156"
        if (((_dstPos < _dist : Bool) || (_endPos > ((@:checkr _dd ?? throw "null pointer dereference")._hist.length) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L157"
            return (0 : go.GoInt);
        };
        var _dstBase = (_dstPos : go.GoInt);
        var _srcPos = (_dstPos - _dist : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L163"
        while ((_dstPos < _endPos : Bool)) {
            _dstPos = (_dstPos + (((@:checkr _dd ?? throw "null pointer dereference")._hist.__slice__(_dstPos, _endPos) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _dd ?? throw "null pointer dereference")._hist.__slice__(_srcPos, _dstPos) : go.Slice<go.GoUInt8>))) : go.GoInt);
        };
        (@:checkr _dd ?? throw "null pointer dereference")._wrPos = _dstPos;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L168"
        return (_dstPos - _dstBase : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _writeCopy( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>, _dist:go.GoInt, _length:go.GoInt):go.GoInt {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        var _dstBase = ((@:checkr _dd ?? throw "null pointer dereference")._wrPos : go.GoInt);
        var _dstPos = (_dstBase : go.GoInt);
        var _srcPos = (_dstPos - _dist : go.GoInt);
        var _endPos = (_dstPos + _length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L108"
        if ((_endPos > ((@:checkr _dd ?? throw "null pointer dereference")._hist.length) : Bool)) {
            _endPos = ((@:checkr _dd ?? throw "null pointer dereference")._hist.length);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L119"
        if ((_srcPos < (0 : go.GoInt) : Bool)) {
            _srcPos = (_srcPos + (((@:checkr _dd ?? throw "null pointer dereference")._hist.length)) : go.GoInt);
            _dstPos = (_dstPos + (((@:checkr _dd ?? throw "null pointer dereference")._hist.__slice__(_dstPos, _endPos) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _dd ?? throw "null pointer dereference")._hist.__slice__(_srcPos) : go.Slice<go.GoUInt8>))) : go.GoInt);
            _srcPos = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L139"
        while ((_dstPos < _endPos : Bool)) {
            _dstPos = (_dstPos + (((@:checkr _dd ?? throw "null pointer dereference")._hist.__slice__(_dstPos, _endPos) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _dd ?? throw "null pointer dereference")._hist.__slice__(_srcPos, _dstPos) : go.Slice<go.GoUInt8>))) : go.GoInt);
        };
        (@:checkr _dd ?? throw "null pointer dereference")._wrPos = _dstPos;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L144"
        return (_dstPos - _dstBase : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _writeByte( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>, _c:go.GoUInt8):Void {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        (@:checkr _dd ?? throw "null pointer dereference")._hist[((@:checkr _dd ?? throw "null pointer dereference")._wrPos : go.GoInt)] = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L95"
        (@:checkr _dd ?? throw "null pointer dereference")._wrPos++;
    }
    @:keep
    @:tdfield
    static public function _writeMark( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>, _cnt:go.GoInt):Void {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        (@:checkr _dd ?? throw "null pointer dereference")._wrPos = ((@:checkr _dd ?? throw "null pointer dereference")._wrPos + (_cnt) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _writeSlice( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>):go.Slice<go.GoUInt8> {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L80"
        return ((@:checkr _dd ?? throw "null pointer dereference")._hist.__slice__((@:checkr _dd ?? throw "null pointer dereference")._wrPos) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _availWrite( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>):go.GoInt {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L73"
        return (((@:checkr _dd ?? throw "null pointer dereference")._hist.length) - (@:checkr _dd ?? throw "null pointer dereference")._wrPos : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _availRead( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>):go.GoInt {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L68"
        return ((@:checkr _dd ?? throw "null pointer dereference")._wrPos - (@:checkr _dd ?? throw "null pointer dereference")._rdPos : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _histSize( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>):go.GoInt {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L60"
        if ((@:checkr _dd ?? throw "null pointer dereference")._full) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L61"
            return ((@:checkr _dd ?? throw "null pointer dereference")._hist.length);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L63"
        return (@:checkr _dd ?? throw "null pointer dereference")._wrPos;
    }
    @:keep
    @:tdfield
    static public function _init( _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder>, _size:go.GoInt, _dict:go.Slice<go.GoUInt8>):Void {
        @:recv var _dd:go.Ref<go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder> = _dd;
        {
            var __tmp__ = ({ _hist : (@:checkr _dd ?? throw "null pointer dereference")._hist } : go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder);
            var x = (_dd : go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder);
            x._hist = __tmp__?._hist;
            x._wrPos = __tmp__?._wrPos;
            x._rdPos = __tmp__?._rdPos;
            x._full = __tmp__?._full;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L42"
        if (((@:checkr _dd ?? throw "null pointer dereference")._hist.capacity < _size : Bool)) {
            (@:checkr _dd ?? throw "null pointer dereference")._hist = (new go.Slice<go.GoUInt8>((_size : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        (@:checkr _dd ?? throw "null pointer dereference")._hist = ((@:checkr _dd ?? throw "null pointer dereference")._hist.__slice__(0, _size) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L47"
        if (((_dict.length) > ((@:checkr _dd ?? throw "null pointer dereference")._hist.length) : Bool)) {
            _dict = (_dict.__slice__(((_dict.length) - ((@:checkr _dd ?? throw "null pointer dereference")._hist.length) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        (@:checkr _dd ?? throw "null pointer dereference")._wrPos = (@:checkr _dd ?? throw "null pointer dereference")._hist.__copyTo__(_dict);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/dict_decoder.go#L51"
        if ((@:checkr _dd ?? throw "null pointer dereference")._wrPos == (((@:checkr _dd ?? throw "null pointer dereference")._hist.length))) {
            (@:checkr _dd ?? throw "null pointer dereference")._wrPos = (0 : go.GoInt);
            (@:checkr _dd ?? throw "null pointer dereference")._full = true;
        };
        (@:checkr _dd ?? throw "null pointer dereference")._rdPos = (@:checkr _dd ?? throw "null pointer dereference")._wrPos;
    }
}
