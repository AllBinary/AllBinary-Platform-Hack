// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class FileUtil2 extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $streamUtil = null;
    public static bool $jci_FileUtil2 = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FileUtil2) {
            return;
        }
        self::$jci_FileUtil2 = true;
        self::$instance = (new \org\allbinary\logic\io\file\FileUtil2())->jinit_FileUtil2_0();
    }

    public function initFields_FileUtil2(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->streamUtil = \org\allbinary\logic\io\StreamUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_FileUtil2_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FileUtil2();
        return $this;
    }
    public function loadFileAsList_3(dynamic $file, int $max, dynamic $byteArray1): dynamic {
        $inputStream = \JR::nul();
        try {
            $inputStream = \org\allbinary\logic\io\AbFileInputStream::createFromAbFile_1($file);
        } catch (\Throwable $jxN70929) {
            $jcN70929 = \JR::caught($jxN70929);
            if (($jcN70929 is \java\lang\Exception)) {
                $e = $jcN70929;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->ADD, $e);
            } else {
                throw $jxN70929;
            }
        }
        return \org\allbinary\logic\io\file\SimpleFileUtil::getInstance_0()->loadFileAsList_3($inputStream, $max, $byteArray1);
    }
}

<<__DynamicallyCallable>>
function jclinit_FileUtil2(): void {
    \org\allbinary\logic\io\file\FileUtil2::jclinit();
}

