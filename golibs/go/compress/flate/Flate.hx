package go.compress.flate;
/**
    
    
    
**/
var noCompression : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var bestSpeed : go.GoUInt64 = 1i64;
/**
    
    
    
**/
var bestCompression : go.GoUInt64 = 9i64;
/**
    
    
    
**/
var defaultCompression : go.GoUInt64 = -1i64;
/**
    * HuffmanOnly disables Lempel-Ziv match searching and only performs Huffman
    * entropy encoding. This mode is useful in compressing data that has
    * already been compressed with an LZ style algorithm (e.g. Snappy or LZ4)
    * that lacks an entropy encoder. Compression gains are achieved when
    * certain bytes in the input stream occur more frequently than others.
    * 
    * Note that HuffmanOnly produces a compressed output that is
    * RFC 1951 compliant. That is, any valid DEFLATE decompressor will
    * continue to be able to decompress this output.
    
    
**/
var huffmanOnly : go.GoUInt64 = -2i64;
/**
    * Resetter resets a ReadCloser returned by NewReader or NewReaderDict
    * to switch to a new underlying Reader. This permits reusing a ReadCloser
    * instead of allocating a new one.
    
    
    * @see https://pkg.go.dev/compress/flate/#Resetter
**/
@:eager typedef Resetter = go._internal.compress.flate.Flate_resetter.Resetter;
/**
    * The actual read interface needed by NewReader.
    * If the passed in io.Reader does not also have ReadByte,
    * the NewReader will introduce its own buffering.
    
    
    * @see https://pkg.go.dev/compress/flate/#Reader
**/
@:eager typedef Reader = go._internal.compress.flate.Flate_reader.Reader;
/**
    * A Writer takes data written to it and writes the compressed
    * form of that data to an underlying writer (see NewWriter).
    
    
    * @see https://pkg.go.dev/compress/flate/#Writer
**/
@:eager typedef Writer = go._internal.compress.flate.Flate_writer.Writer;
/**
    * A ReadError reports an error encountered while reading input.
    * 
    * Deprecated: No longer returned.
    
    
    * @see https://pkg.go.dev/compress/flate/#ReadError
**/
@:eager typedef ReadError = go._internal.compress.flate.Flate_readerror.ReadError;
/**
    * A WriteError reports an error encountered while writing output.
    * 
    * Deprecated: No longer returned.
    
    
    * @see https://pkg.go.dev/compress/flate/#WriteError
**/
@:eager typedef WriteError = go._internal.compress.flate.Flate_writeerror.WriteError;
/**
    * A CorruptInputError reports the presence of corrupt input at a given offset.
    * @see https://pkg.go.dev/compress/flate/#CorruptInputError
**/
@:eager typedef CorruptInputError = go._internal.compress.flate.Flate_corruptinputerror.CorruptInputError;
/**
    * An InternalError reports an error in the flate code itself.
    * @see https://pkg.go.dev/compress/flate/#InternalError
**/
@:eager typedef InternalError = go._internal.compress.flate.Flate_internalerror.InternalError;
@:eager typedef Writer_asInterface = go._internal.compress.flate.Flate_writer_asinterface.Writer_asInterface;
@:eager typedef WriterPointer = go._internal.compress.flate.Flate_writerpointer.WriterPointer;
@:eager typedef ReadError_asInterface = go._internal.compress.flate.Flate_readerror_asinterface.ReadError_asInterface;
@:eager typedef ReadErrorPointer = go._internal.compress.flate.Flate_readerrorpointer.ReadErrorPointer;
@:eager typedef WriteError_asInterface = go._internal.compress.flate.Flate_writeerror_asinterface.WriteError_asInterface;
@:eager typedef WriteErrorPointer = go._internal.compress.flate.Flate_writeerrorpointer.WriteErrorPointer;
@:eager typedef CorruptInputError_asInterface = go._internal.compress.flate.Flate_corruptinputerror_asinterface.CorruptInputError_asInterface;
@:eager typedef CorruptInputErrorPointer = go._internal.compress.flate.Flate_corruptinputerrorpointer.CorruptInputErrorPointer;
@:eager typedef InternalError_asInterface = go._internal.compress.flate.Flate_internalerror_asinterface.InternalError_asInterface;
@:eager typedef InternalErrorPointer = go._internal.compress.flate.Flate_internalerrorpointer.InternalErrorPointer;
@:eager typedef WriterPointer_asInterface = go._internal.compress.flate.Flate_writerpointer_asinterface.WriterPointer_asInterface;
@:eager typedef WriterPointerPointer = go._internal.compress.flate.Flate_writerpointerpointer.WriterPointerPointer;
@:eager typedef ReadErrorPointer_asInterface = go._internal.compress.flate.Flate_readerrorpointer_asinterface.ReadErrorPointer_asInterface;
@:eager typedef ReadErrorPointerPointer = go._internal.compress.flate.Flate_readerrorpointerpointer.ReadErrorPointerPointer;
@:eager typedef WriteErrorPointer_asInterface = go._internal.compress.flate.Flate_writeerrorpointer_asinterface.WriteErrorPointer_asInterface;
@:eager typedef WriteErrorPointerPointer = go._internal.compress.flate.Flate_writeerrorpointerpointer.WriteErrorPointerPointer;
@:eager typedef CorruptInputErrorPointer_asInterface = go._internal.compress.flate.Flate_corruptinputerrorpointer_asinterface.CorruptInputErrorPointer_asInterface;
@:eager typedef CorruptInputErrorPointerPointer = go._internal.compress.flate.Flate_corruptinputerrorpointerpointer.CorruptInputErrorPointerPointer;
@:eager typedef InternalErrorPointer_asInterface = go._internal.compress.flate.Flate_internalerrorpointer_asinterface.InternalErrorPointer_asInterface;
@:eager typedef InternalErrorPointerPointer = go._internal.compress.flate.Flate_internalerrorpointerpointer.InternalErrorPointerPointer;
/**
    * Package flate implements the DEFLATE compressed data format, described in
    * RFC 1951.  The gzip and zlib packages implement access to DEFLATE-based file
    * formats.
**/
class Flate {
    /**
        * NewWriter returns a new Writer compressing data at the given level.
        * Following zlib, levels range from 1 (BestSpeed) to 9 (BestCompression);
        * higher levels typically run slower but compress more. Level 0
        * (NoCompression) does not attempt any compression; it only adds the
        * necessary DEFLATE framing.
        * Level -1 (DefaultCompression) uses the default compression level.
        * Level -2 (HuffmanOnly) will use Huffman compression only, giving
        * a very fast compression for all types of input, but sacrificing considerable
        * compression efficiency.
        * 
        * If level is in the range [-2, 9] then the error returned will be nil.
        * Otherwise the error returned will be non-nil.
        * @see https://pkg.go.dev/compress/flate/#NewWriter
    **/
    static public inline function newWriter(_w:go._internal.io.Io_writer.Writer, _level:go.GoInt):{ var _0 : go.Ref<go._internal.compress.flate.Flate_writer.Writer>; var _1 : go.Error; } return go._internal.compress.flate.Flate_newwriter.newWriter(_w, _level);
    /**
        * NewWriterDict is like NewWriter but initializes the new
        * Writer with a preset dictionary. The returned Writer behaves
        * as if the dictionary had been written to it without producing
        * any compressed output. The compressed data written to w
        * can only be decompressed by a Reader initialized with the
        * same dictionary.
        * @see https://pkg.go.dev/compress/flate/#NewWriterDict
    **/
    static public inline function newWriterDict(_w:go._internal.io.Io_writer.Writer, _level:go.GoInt, _dict:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.compress.flate.Flate_writer.Writer>; var _1 : go.Error; } return go._internal.compress.flate.Flate_newwriterdict.newWriterDict(_w, _level, _dict);
    /**
        * NewReader returns a new ReadCloser that can be used
        * to read the uncompressed version of r.
        * If r does not also implement io.ByteReader,
        * the decompressor may read more data than necessary from r.
        * The reader returns io.EOF after the final block in the DEFLATE stream has
        * been encountered. Any trailing data after the final block is ignored.
        * 
        * The ReadCloser returned by NewReader also implements Resetter.
        * @see https://pkg.go.dev/compress/flate/#NewReader
    **/
    static public inline function newReader(_r:go._internal.io.Io_reader.Reader):go._internal.io.Io_readcloser.ReadCloser return go._internal.compress.flate.Flate_newreader.newReader(_r);
    /**
        * NewReaderDict is like NewReader but initializes the reader
        * with a preset dictionary. The returned Reader behaves as if
        * the uncompressed data stream started with the given dictionary,
        * which has already been read. NewReaderDict is typically used
        * to read data compressed by NewWriterDict.
        * 
        * The ReadCloser returned by NewReader also implements Resetter.
        * @see https://pkg.go.dev/compress/flate/#NewReaderDict
    **/
    static public inline function newReaderDict(_r:go._internal.io.Io_reader.Reader, _dict:go.Slice<go.GoUInt8>):go._internal.io.Io_readcloser.ReadCloser return go._internal.compress.flate.Flate_newreaderdict.newReaderDict(_r, _dict);
}
