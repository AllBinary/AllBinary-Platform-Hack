// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LicenseServerInitFileUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $NULL_OUTPUT_STREAM = null;
    public static bool $jci_LicenseServerInitFileUtil = false;

    public static function jclinit(): void {
        if (self::$jci_LicenseServerInitFileUtil) {
            return;
        }
        self::$jci_LicenseServerInitFileUtil = true;
    }

    public function initFields_LicenseServerInitFileUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->NULL_OUTPUT_STREAM = \org\allbinary\logic\io\file\SimpleFileUtil::nullOutputStream_0();
        return $this;
    }

    public function jinit_LicenseServerInitFileUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseServerInitFileUtil();
        return $this;
    }
    public function init_0(): void {
        try {
            $filePath = \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0()->INITFILENAME;
            \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0()->setFilePath_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            if (\org\allbinary\logic\io\file\FileFactory::getInstance_0()->isFile_1($filePath)) {
                $this->logUtil->putF_3('Using Existing License File', $this, $this->commonStrings->INIT);
            } else {
                $this->write_0();
            }
        } catch (\Throwable $jxN71248) {
            $jcN71248 = \JR::caught($jxN71248);
            if (($jcN71248 is \java\lang\Exception)) {
                $e = $jcN71248;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e);
            } else {
                throw $jxN71248;
            }
        }
    }
    public function write_0(): void {
        $fileOutputStream = $this->NULL_OUTPUT_STREAM;
        try {
            $resourceUtil = \org\allbinary\data\resource\ResourceUtil::getInstance_0();
            $filePath = \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0()->INITFILENAME;
            $inputStream = $resourceUtil->getResourceAsStream_1($filePath);
            $this->logUtil->putF_3('Writing Default License File', $this, $this->commonStrings->INIT);
            $fileStreamFactory = \org\allbinary\logic\io\FileStreamFactory::getInstance_0();
            $fileOutputStream = $fileStreamFactory->getFileOutputStreamInstance_2(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, $filePath);
            $b = 0;
            $index = 0;
            while (true) {
                $b = $inputStream->read_0();
                if (($b == -1)) {
                    break;
                }
                $fileOutputStream->write_1($b);
                $index = \JR::i32($index + 1);
            }
            $this->logUtil->putF_3(('Wrote Bytes: ' . ($index)), $this, $this->commonStrings->INIT);
            $fileOutputStream->flush_0();
        } catch (\Throwable $jxN71674) {
            $jcN71674 = \JR::caught($jxN71674);
            if (($jcN71674 is \java\lang\Exception)) {
                $e = $jcN71674;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e);
            } else {
                throw $jxN71674;
            }
        } finally {
            \org\allbinary\logic\io\StreamUtil::getInstance_0()->close_1($fileOutputStream);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseServerInitFileUtil(): void {
    \org\allbinary\logic\system\security\licensing\LicenseServerInitFileUtil::jclinit();
}

