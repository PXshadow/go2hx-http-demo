package go.compress.gzip;
/**
    * These constants are copied from the flate package, so that code that imports
    * "compress/gzip" does not also have to import "compress/flate".
    
    
**/
var noCompression : go.GoUInt64 = 0i64;
/**
    * These constants are copied from the flate package, so that code that imports
    * "compress/gzip" does not also have to import "compress/flate".
    
    
**/
var bestSpeed : go.GoUInt64 = 1i64;
/**
    * These constants are copied from the flate package, so that code that imports
    * "compress/gzip" does not also have to import "compress/flate".
    
    
**/
var bestCompression : go.GoUInt64 = 9i64;
/**
    * These constants are copied from the flate package, so that code that imports
    * "compress/gzip" does not also have to import "compress/flate".
    
    
**/
var defaultCompression : go.GoUInt64 = -1i64;
/**
    * These constants are copied from the flate package, so that code that imports
    * "compress/gzip" does not also have to import "compress/flate".
    
    
**/
var huffmanOnly : go.GoUInt64 = -2i64;
/**
    * ErrChecksum is returned when reading GZIP data that has an invalid checksum.
    
    
**/
var errChecksum(get, set) : go.Error;
private function get_errChecksum():go.Error return go._internal.compress.gzip.Gzip_errchecksum.errChecksum;
private function set_errChecksum(v:go.Error):go.Error {
    go._internal.compress.gzip.Gzip_errchecksum.errChecksum = v;
    return v;
}
/**
    * ErrHeader is returned when reading GZIP data that has an invalid header.
    
    
**/
var errHeader(get, set) : go.Error;
private function get_errHeader():go.Error return go._internal.compress.gzip.Gzip_errheader.errHeader;
private function set_errHeader(v:go.Error):go.Error {
    go._internal.compress.gzip.Gzip_errheader.errHeader = v;
    return v;
}
/**
    * The gzip file stores a header giving metadata about the compressed file.
    * That header is exposed as the fields of the Writer and Reader structs.
    * 
    * Strings must be UTF-8 encoded and may only contain Unicode code points
    * U+0001 through U+00FF, due to limitations of the GZIP file format.
    
    
    * @see https://pkg.go.dev/compress/gzip/#Header
**/
@:eager typedef Header = go._internal.compress.gzip.Gzip_header.Header;
/**
    * A Reader is an io.Reader that can be read to retrieve
    * uncompressed data from a gzip-format compressed file.
    * 
    * In general, a gzip file can be a concatenation of gzip files,
    * each with its own header. Reads from the Reader
    * return the concatenation of the uncompressed data of each.
    * Only the first header is recorded in the Reader fields.
    * 
    * Gzip files store a length and checksum of the uncompressed data.
    * The Reader will return an ErrChecksum when Read
    * reaches the end of the uncompressed data if it does not
    * have the expected length or checksum. Clients should treat data
    * returned by Read as tentative until they receive the io.EOF
    * marking the end of the data.
    
    
    * @see https://pkg.go.dev/compress/gzip/#Reader
**/
@:eager typedef Reader = go._internal.compress.gzip.Gzip_reader.Reader;
/**
    * A Writer is an io.WriteCloser.
    * Writes to a Writer are compressed and written to w.
    
    
    * @see https://pkg.go.dev/compress/gzip/#Writer
**/
@:eager typedef Writer = go._internal.compress.gzip.Gzip_writer.Writer;
@:eager typedef Header_asInterface = go._internal.compress.gzip.Gzip_header_asinterface.Header_asInterface;
@:eager typedef HeaderPointer = go._internal.compress.gzip.Gzip_headerpointer.HeaderPointer;
@:eager typedef Reader_asInterface = go._internal.compress.gzip.Gzip_reader_asinterface.Reader_asInterface;
@:eager typedef ReaderPointer = go._internal.compress.gzip.Gzip_readerpointer.ReaderPointer;
@:eager typedef Writer_asInterface = go._internal.compress.gzip.Gzip_writer_asinterface.Writer_asInterface;
@:eager typedef WriterPointer = go._internal.compress.gzip.Gzip_writerpointer.WriterPointer;
@:eager typedef HeaderPointer_asInterface = go._internal.compress.gzip.Gzip_headerpointer_asinterface.HeaderPointer_asInterface;
@:eager typedef HeaderPointerPointer = go._internal.compress.gzip.Gzip_headerpointerpointer.HeaderPointerPointer;
@:eager typedef ReaderPointer_asInterface = go._internal.compress.gzip.Gzip_readerpointer_asinterface.ReaderPointer_asInterface;
@:eager typedef ReaderPointerPointer = go._internal.compress.gzip.Gzip_readerpointerpointer.ReaderPointerPointer;
@:eager typedef WriterPointer_asInterface = go._internal.compress.gzip.Gzip_writerpointer_asinterface.WriterPointer_asInterface;
@:eager typedef WriterPointerPointer = go._internal.compress.gzip.Gzip_writerpointerpointer.WriterPointerPointer;
/**
    * Package gzip implements reading and writing of gzip format compressed files,
    * as specified in RFC 1952.
**/
class Gzip {
    /**
        * NewReader creates a new Reader reading the given reader.
        * If r does not also implement io.ByteReader,
        * the decompressor may read more data than necessary from r.
        * 
        * It is the caller's responsibility to call Close on the Reader when done.
        * 
        * The Reader.Header fields will be valid in the Reader returned.
        * @see https://pkg.go.dev/compress/gzip/#NewReader
    **/
    static public inline function newReader(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>; var _1 : go.Error; } return go._internal.compress.gzip.Gzip_newreader.newReader(_r);
    /**
        * NewWriter returns a new Writer.
        * Writes to the returned writer are compressed and written to w.
        * 
        * It is the caller's responsibility to call Close on the Writer when done.
        * Writes may be buffered and not flushed until Close.
        * 
        * Callers that wish to set the fields in Writer.Header must do so before
        * the first call to Write, Flush, or Close.
        * @see https://pkg.go.dev/compress/gzip/#NewWriter
    **/
    static public inline function newWriter(_w:go._internal.io.Io_writer.Writer):go.Ref<go._internal.compress.gzip.Gzip_writer.Writer> return go._internal.compress.gzip.Gzip_newwriter.newWriter(_w);
    /**
        * NewWriterLevel is like NewWriter but specifies the compression level instead
        * of assuming DefaultCompression.
        * 
        * The compression level can be DefaultCompression, NoCompression, HuffmanOnly
        * or any integer value between BestSpeed and BestCompression inclusive.
        * The error returned will be nil if the level is valid.
        * @see https://pkg.go.dev/compress/gzip/#NewWriterLevel
    **/
    static public inline function newWriterLevel(_w:go._internal.io.Io_writer.Writer, _level:go.GoInt):{ var _0 : go.Ref<go._internal.compress.gzip.Gzip_writer.Writer>; var _1 : go.Error; } return go._internal.compress.gzip.Gzip_newwriterlevel.newWriterLevel(_w, _level);
}
