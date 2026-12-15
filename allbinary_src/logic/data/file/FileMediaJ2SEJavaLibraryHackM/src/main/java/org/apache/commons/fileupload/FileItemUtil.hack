// Generated Code Do Not Modify
namespace org\apache\commons\fileupload;

class FileItemUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $DEFAULT_CHARSET = null;
    public static bool $jci_FileItemUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FileItemUtil) {
            return;
        }
        self::$jci_FileItemUtil = true;
        self::$instance = (new \org\apache\commons\fileupload\FileItemUtil())->jinit_FileItemUtil_0();
    }

    public function initFields_FileItemUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->DEFAULT_CHARSET = 'ISO-8859-1';
        return $this;
    }

    public function jinit_FileItemUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FileItemUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getString_1_byteA(dynamic $byteArray): dynamic {
        return \JR::newString($byteArray, $this->DEFAULT_CHARSET);
    }
    public function getString_1_FileItemStream(dynamic $fileItem): dynamic {
        return \JR::newString($this->getBytes_1($fileItem), $this->DEFAULT_CHARSET);
    }
    public function getBytes_1(dynamic $fileItem): dynamic {
        $streamUtil = \org\allbinary\logic\io\StreamUtil::getInstance_0();
        $inputStream = \JR::nul();
        $outputStream = \JR::nul();
        try {
            $inputStream = $fileItem->openStream_0();
            $outputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
            if ($fileItem->isFormField_0()) {
                $this->logUtil->putF_3(('FileItemStream FieldName: ' . \JR::str($fileItem->getFieldName_0())), $this, 'write()');
            } else {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Uploaded File FieldName: ');
                $stringBuffer->append_1($fileItem->getFieldName_0());
                $stringBuffer->append_1(' name = ');
                $stringBuffer->append_1($fileItem->getName_0());
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'write()');
            }
            $outputStream = $streamUtil->get_3($inputStream, $outputStream, \JR::newArray(16384, 0));
            return $outputStream->toByteArray_0();
        } finally {
            $streamUtil->close_1($outputStream);
            $streamUtil->close_1($inputStream);
        }
    }
    public function write_2(dynamic $fileItem, dynamic $file): void {
        $fileItem->write_1(\org\allbinary\logic\io\file\AbFileNativeUtil::get_1($file));
    }
    public function getString_1(dynamic $a1): dynamic {
        if ((\JR::isArr($a1) || $a1 === null)) {
            return $this->getString_1_byteA($a1);
        }
        if ((\JR::isA($a1, 'FileItemStream') || $a1 === null)) {
            return $this->getString_1_FileItemStream($a1);
        }
        return $this->getString_1_byteA($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_FileItemUtil(): void {
    \org\apache\commons\fileupload\FileItemUtil::jclinit();
}

