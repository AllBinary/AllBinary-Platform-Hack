// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class SimpleFileUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $NULL_WRITER = null;
    public dynamic $NULL_READER = null;
    public dynamic $commonStrings = null;
    public dynamic $nullUtil = null;
    public dynamic $streamUtil = null;
    public static bool $jci_SimpleFileUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SimpleFileUtil) {
            return;
        }
        self::$jci_SimpleFileUtil = true;
        self::$instance = (new \org\allbinary\logic\io\file\SimpleFileUtil())->jinit_SimpleFileUtil_0();
    }

    public function initFields_SimpleFileUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->NULL_WRITER = \org\allbinary\logic\io\file\SimpleFileUtil::nullWriter_0();
        $this->NULL_READER = \org\allbinary\logic\io\file\SimpleFileUtil::nullReader_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->nullUtil = \org\allbinary\logic\NullUtil::getInstance_0();
        $this->streamUtil = \org\allbinary\logic\io\StreamUtil::getInstance_0();
        return $this;
    }

    public function jinit_SimpleFileUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SimpleFileUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public static function nullOutputStream_0(): dynamic {
        return \org\allbinary\logic\io\NullOutputStream::$NULL_OUTPUT_STREAM;
    }
    public static function nullWriter_0(): dynamic {
        return \org\allbinary\logic\io\NullWriter::$NULL_WRITER;
    }
    public static function nullReader_0(): dynamic {
        return \org\allbinary\logic\io\NullReader::$NULL_READER;
    }
    public function loadFileAsList_3(dynamic $inputStream, int $max, dynamic $byteArray1): dynamic {
        return $this->loadFileAsListReturnLine_4($inputStream, $max, $byteArray1, 0);
    }
    public function loadFileAsListReturnLine_4(dynamic $inputStream, int $max, dynamic $byteArray1, int $includeReturnLine): dynamic {
        $stringList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        if (($inputStream === null)) {
            return $stringList;
        }
        $byteArray = $this->nullUtil->NULL_BYTE_ARRAY;
        try {
            $outputStream2 = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_1($max);
            $byteArray = $this->streamUtil->getByteArray_3($inputStream, $outputStream2, $byteArray1);
            $this->streamUtil->close_1($inputStream);
        } catch (\Throwable $jxN70676) {
            $jcN70676 = \JR::caught($jxN70676);
            if (($jcN70676 is \java\lang\Exception)) {
                $e = $jcN70676;
            $this->streamUtil->close_1($inputStream);
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->ADD, $e);
            } else {
                throw $jxN70676;
            }
        }
        if (($byteArray === null)) {
            return $stringList;
        }
        $size = \JR::alen($byteArray);
        $index = 0;
        $startIndex = 0;
        $returnLine = 0;
        while (($index < $size)) {
            $startIndex = $index;
            while ((($index < \JR::i32($size - 1)) && ($byteArray->a[$index] != \JR::i8(10)))) {
                $index = \JR::i32($index + 1);
            }
            if (($includeReturnLine == 0)) {
                if ((($index > 0) && ($byteArray->a[\JR::i32($index - 1)] == \JR::i8(13)))) {
                    $returnLine = 1;
                } else {
                    $returnLine = 0;
                }
            }
            $s = \JR::newString($byteArray, $startIndex, (\JR::i32(\JR::i32(\JR::i32($index + $includeReturnLine) - $returnLine) - $startIndex)));
            $stringList->add_1($s);
            $index = \JR::i32($index + 1);
        }
        return $stringList;
    }
    public function createStringFromArrayOfStrings_1(dynamic $stringArray): dynamic {
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $size = \JR::alen($stringArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $stringMaker->append_1($stringArray->a[$index]);
        }
        return $stringMaker->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SimpleFileUtil(): void {
    \org\allbinary\logic\io\file\SimpleFileUtil::jclinit();
}

