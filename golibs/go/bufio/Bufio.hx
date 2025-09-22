package go.bufio;
/**
    * MaxScanTokenSize is the maximum size used to buffer a token
    * unless the user provides an explicit buffer with Scanner.Buffer.
    * The actual maximum token size may be smaller as the buffer
    * may need to include, for instance, a newline.
    
    
**/
var maxScanTokenSize : go.GoUInt64 = 65536i64;
/**
    
    
    
**/
var errInvalidUnreadByte(get, set) : go.Error;
private function get_errInvalidUnreadByte():go.Error return go._internal.bufio.Bufio_errinvalidunreadbyte.errInvalidUnreadByte;
private function set_errInvalidUnreadByte(v:go.Error):go.Error {
    go._internal.bufio.Bufio_errinvalidunreadbyte.errInvalidUnreadByte = v;
    return v;
}
/**
    
    
    
**/
var errInvalidUnreadRune(get, set) : go.Error;
private function get_errInvalidUnreadRune():go.Error return go._internal.bufio.Bufio_errinvalidunreadrune.errInvalidUnreadRune;
private function set_errInvalidUnreadRune(v:go.Error):go.Error {
    go._internal.bufio.Bufio_errinvalidunreadrune.errInvalidUnreadRune = v;
    return v;
}
/**
    
    
    
**/
var errBufferFull(get, set) : go.Error;
private function get_errBufferFull():go.Error return go._internal.bufio.Bufio_errbufferfull.errBufferFull;
private function set_errBufferFull(v:go.Error):go.Error {
    go._internal.bufio.Bufio_errbufferfull.errBufferFull = v;
    return v;
}
/**
    
    
    
**/
var errNegativeCount(get, set) : go.Error;
private function get_errNegativeCount():go.Error return go._internal.bufio.Bufio_errnegativecount.errNegativeCount;
private function set_errNegativeCount(v:go.Error):go.Error {
    go._internal.bufio.Bufio_errnegativecount.errNegativeCount = v;
    return v;
}
/**
    * Errors returned by Scanner.
    
    
**/
var errTooLong(get, set) : go.Error;
private function get_errTooLong():go.Error return go._internal.bufio.Bufio_errtoolong.errTooLong;
private function set_errTooLong(v:go.Error):go.Error {
    go._internal.bufio.Bufio_errtoolong.errTooLong = v;
    return v;
}
/**
    * Errors returned by Scanner.
    
    
**/
var errNegativeAdvance(get, set) : go.Error;
private function get_errNegativeAdvance():go.Error return go._internal.bufio.Bufio_errnegativeadvance.errNegativeAdvance;
private function set_errNegativeAdvance(v:go.Error):go.Error {
    go._internal.bufio.Bufio_errnegativeadvance.errNegativeAdvance = v;
    return v;
}
/**
    * Errors returned by Scanner.
    
    
**/
var errAdvanceTooFar(get, set) : go.Error;
private function get_errAdvanceTooFar():go.Error return go._internal.bufio.Bufio_erradvancetoofar.errAdvanceTooFar;
private function set_errAdvanceTooFar(v:go.Error):go.Error {
    go._internal.bufio.Bufio_erradvancetoofar.errAdvanceTooFar = v;
    return v;
}
/**
    * Errors returned by Scanner.
    
    
**/
var errBadReadCount(get, set) : go.Error;
private function get_errBadReadCount():go.Error return go._internal.bufio.Bufio_errbadreadcount.errBadReadCount;
private function set_errBadReadCount(v:go.Error):go.Error {
    go._internal.bufio.Bufio_errbadreadcount.errBadReadCount = v;
    return v;
}
/**
    * ErrFinalToken is a special sentinel error value. It is intended to be
    * returned by a Split function to indicate that the token being delivered
    * with the error is the last token and scanning should stop after this one.
    * After ErrFinalToken is received by Scan, scanning stops with no error.
    * The value is useful to stop processing early or when it is necessary to
    * deliver a final empty token. One could achieve the same behavior
    * with a custom error value but providing one here is tidier.
    * See the emptyFinalToken example for a use of this value.
    
    
**/
var errFinalToken(get, set) : go.Error;
private function get_errFinalToken():go.Error return go._internal.bufio.Bufio_errfinaltoken.errFinalToken;
private function set_errFinalToken(v:go.Error):go.Error {
    go._internal.bufio.Bufio_errfinaltoken.errFinalToken = v;
    return v;
}
/**
    * Reader implements buffering for an io.Reader object.
    
    
    * @see https://pkg.go.dev/bufio/#Reader
**/
@:eager typedef Reader = go._internal.bufio.Bufio_reader.Reader;
/**
    * Writer implements buffering for an io.Writer object.
    * If an error occurs writing to a Writer, no more data will be
    * accepted and all subsequent writes, and Flush, will return the error.
    * After all data has been written, the client should call the
    * Flush method to guarantee all data has been forwarded to
    * the underlying io.Writer.
    
    
    * @see https://pkg.go.dev/bufio/#Writer
**/
@:eager typedef Writer = go._internal.bufio.Bufio_writer.Writer;
/**
    * ReadWriter stores pointers to a Reader and a Writer.
    * It implements io.ReadWriter.
    
    
    * @see https://pkg.go.dev/bufio/#ReadWriter
**/
@:eager typedef ReadWriter = go._internal.bufio.Bufio_readwriter.ReadWriter;
/**
    * Scanner provides a convenient interface for reading data such as
    * a file of newline-delimited lines of text. Successive calls to
    * the Scan method will step through the 'tokens' of a file, skipping
    * the bytes between the tokens. The specification of a token is
    * defined by a split function of type SplitFunc; the default split
    * function breaks the input into lines with line termination stripped. Split
    * functions are defined in this package for scanning a file into
    * lines, bytes, UTF-8-encoded runes, and space-delimited words. The
    * client may instead provide a custom split function.
    * 
    * Scanning stops unrecoverably at EOF, the first I/O error, or a token too
    * large to fit in the buffer. When a scan stops, the reader may have
    * advanced arbitrarily far past the last token. Programs that need more
    * control over error handling or large tokens, or must run sequential scans
    * on a reader, should use bufio.Reader instead.
    
    
    * @see https://pkg.go.dev/bufio/#Scanner
**/
@:eager typedef Scanner = go._internal.bufio.Bufio_scanner.Scanner;
/**
    * SplitFunc is the signature of the split function used to tokenize the
    * input. The arguments are an initial substring of the remaining unprocessed
    * data and a flag, atEOF, that reports whether the Reader has no more data
    * to give. The return values are the number of bytes to advance the input
    * and the next token to return to the user, if any, plus an error, if any.
    * 
    * Scanning stops if the function returns an error, in which case some of
    * the input may be discarded. If that error is ErrFinalToken, scanning
    * stops with no error.
    * 
    * Otherwise, the Scanner advances the input. If the token is not nil,
    * the Scanner returns it to the user. If the token is nil, the
    * Scanner reads more data and continues scanning; if there is no more
    * data--if atEOF was true--the Scanner returns. If the data does not
    * yet hold a complete token, for instance if it has no newline while
    * scanning lines, a SplitFunc can return (0, nil, nil) to signal the
    * Scanner to read more data into the slice and try again with a
    * longer slice starting at the same point in the input.
    * 
    * The function is never called with an empty data slice unless atEOF
    * is true. If atEOF is true, however, data may be non-empty and,
    * as always, holds unprocessed text.
    * @see https://pkg.go.dev/bufio/#SplitFunc
**/
@:eager typedef SplitFunc = go._internal.bufio.Bufio_splitfunc.SplitFunc;
@:eager typedef Reader_asInterface = go._internal.bufio.Bufio_reader_asinterface.Reader_asInterface;
@:eager typedef ReaderPointer = go._internal.bufio.Bufio_readerpointer.ReaderPointer;
@:eager typedef Writer_asInterface = go._internal.bufio.Bufio_writer_asinterface.Writer_asInterface;
@:eager typedef WriterPointer = go._internal.bufio.Bufio_writerpointer.WriterPointer;
@:eager typedef ReadWriter_asInterface = go._internal.bufio.Bufio_readwriter_asinterface.ReadWriter_asInterface;
@:eager typedef ReadWriterPointer = go._internal.bufio.Bufio_readwriterpointer.ReadWriterPointer;
@:eager typedef Scanner_asInterface = go._internal.bufio.Bufio_scanner_asinterface.Scanner_asInterface;
@:eager typedef ScannerPointer = go._internal.bufio.Bufio_scannerpointer.ScannerPointer;
@:eager typedef SplitFunc_asInterface = go._internal.bufio.Bufio_splitfunc_asinterface.SplitFunc_asInterface;
@:eager typedef SplitFuncPointer = go._internal.bufio.Bufio_splitfuncpointer.SplitFuncPointer;
@:eager typedef ReaderPointer_asInterface = go._internal.bufio.Bufio_readerpointer_asinterface.ReaderPointer_asInterface;
@:eager typedef ReaderPointerPointer = go._internal.bufio.Bufio_readerpointerpointer.ReaderPointerPointer;
@:eager typedef WriterPointer_asInterface = go._internal.bufio.Bufio_writerpointer_asinterface.WriterPointer_asInterface;
@:eager typedef WriterPointerPointer = go._internal.bufio.Bufio_writerpointerpointer.WriterPointerPointer;
@:eager typedef ReadWriterPointer_asInterface = go._internal.bufio.Bufio_readwriterpointer_asinterface.ReadWriterPointer_asInterface;
@:eager typedef ReadWriterPointerPointer = go._internal.bufio.Bufio_readwriterpointerpointer.ReadWriterPointerPointer;
@:eager typedef ScannerPointer_asInterface = go._internal.bufio.Bufio_scannerpointer_asinterface.ScannerPointer_asInterface;
@:eager typedef ScannerPointerPointer = go._internal.bufio.Bufio_scannerpointerpointer.ScannerPointerPointer;
@:eager typedef SplitFuncPointer_asInterface = go._internal.bufio.Bufio_splitfuncpointer_asinterface.SplitFuncPointer_asInterface;
@:eager typedef SplitFuncPointerPointer = go._internal.bufio.Bufio_splitfuncpointerpointer.SplitFuncPointerPointer;
/**
    * Package bufio implements buffered I/O. It wraps an io.Reader or io.Writer
    * object, creating another object (Reader or Writer) that also implements
    * the interface but provides buffering and some help for textual I/O.
**/
class Bufio {
    /**
        * NewReaderSize returns a new Reader whose buffer has at least the specified
        * size. If the argument io.Reader is already a Reader with large enough
        * size, it returns the underlying Reader.
        * @see https://pkg.go.dev/bufio/#NewReaderSize
    **/
    static public inline function newReaderSize(_rd:go._internal.io.Io_reader.Reader, _size:go.GoInt):go.Ref<go._internal.bufio.Bufio_reader.Reader> return go._internal.bufio.Bufio_newreadersize.newReaderSize(_rd, _size);
    /**
        * NewReader returns a new Reader whose buffer has the default size.
        * @see https://pkg.go.dev/bufio/#NewReader
    **/
    static public inline function newReader(_rd:go._internal.io.Io_reader.Reader):go.Ref<go._internal.bufio.Bufio_reader.Reader> return go._internal.bufio.Bufio_newreader.newReader(_rd);
    /**
        * NewWriterSize returns a new Writer whose buffer has at least the specified
        * size. If the argument io.Writer is already a Writer with large enough
        * size, it returns the underlying Writer.
        * @see https://pkg.go.dev/bufio/#NewWriterSize
    **/
    static public inline function newWriterSize(_w:go._internal.io.Io_writer.Writer, _size:go.GoInt):go.Ref<go._internal.bufio.Bufio_writer.Writer> return go._internal.bufio.Bufio_newwritersize.newWriterSize(_w, _size);
    /**
        * NewWriter returns a new Writer whose buffer has the default size.
        * If the argument io.Writer is already a Writer with large enough buffer size,
        * it returns the underlying Writer.
        * @see https://pkg.go.dev/bufio/#NewWriter
    **/
    static public inline function newWriter(_w:go._internal.io.Io_writer.Writer):go.Ref<go._internal.bufio.Bufio_writer.Writer> return go._internal.bufio.Bufio_newwriter.newWriter(_w);
    /**
        * NewReadWriter allocates a new ReadWriter that dispatches to r and w.
        * @see https://pkg.go.dev/bufio/#NewReadWriter
    **/
    static public inline function newReadWriter(_r:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _w:go.Ref<go._internal.bufio.Bufio_writer.Writer>):go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter> return go._internal.bufio.Bufio_newreadwriter.newReadWriter(_r, _w);
    /**
        * NewScanner returns a new Scanner to read from r.
        * The split function defaults to ScanLines.
        * @see https://pkg.go.dev/bufio/#NewScanner
    **/
    static public inline function newScanner(_r:go._internal.io.Io_reader.Reader):go.Ref<go._internal.bufio.Bufio_scanner.Scanner> return go._internal.bufio.Bufio_newscanner.newScanner(_r);
    /**
        * ScanBytes is a split function for a Scanner that returns each byte as a token.
        * @see https://pkg.go.dev/bufio/#ScanBytes
    **/
    static public inline function scanBytes(_data:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } return go._internal.bufio.Bufio_scanbytes.scanBytes(_data, _atEOF);
    /**
        * ScanRunes is a split function for a Scanner that returns each
        * UTF-8-encoded rune as a token. The sequence of runes returned is
        * equivalent to that from a range loop over the input as a string, which
        * means that erroneous UTF-8 encodings translate to U+FFFD = "\xef\xbf\xbd".
        * Because of the Scan interface, this makes it impossible for the client to
        * distinguish correctly encoded replacement runes from encoding errors.
        * @see https://pkg.go.dev/bufio/#ScanRunes
    **/
    static public inline function scanRunes(_data:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } return go._internal.bufio.Bufio_scanrunes.scanRunes(_data, _atEOF);
    /**
        * ScanLines is a split function for a Scanner that returns each line of
        * text, stripped of any trailing end-of-line marker. The returned line may
        * be empty. The end-of-line marker is one optional carriage return followed
        * by one mandatory newline. In regular expression notation, it is `\r?\n`.
        * The last non-empty line of input will be returned even if it has no
        * newline.
        * @see https://pkg.go.dev/bufio/#ScanLines
    **/
    static public inline function scanLines(_data:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } return go._internal.bufio.Bufio_scanlines.scanLines(_data, _atEOF);
    /**
        * ScanWords is a split function for a Scanner that returns each
        * space-separated word of text, with surrounding spaces deleted. It will
        * never return an empty string. The definition of space is set by
        * unicode.IsSpace.
        * @see https://pkg.go.dev/bufio/#ScanWords
    **/
    static public inline function scanWords(_data:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } return go._internal.bufio.Bufio_scanwords.scanWords(_data, _atEOF);
}
