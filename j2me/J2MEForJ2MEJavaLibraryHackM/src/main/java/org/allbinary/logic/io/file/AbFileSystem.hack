// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class AbFileSystem extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_AbFileSystem = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AbFileSystem) {
            return;
        }
        self::$jci_AbFileSystem = true;
        self::$instance = (new \org\allbinary\logic\io\file\AbFileSystem())->jinit_AbFileSystem_0();
    }

    public function initFields_AbFileSystem(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_AbFileSystem_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbFileSystem();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function isDirectoryOrFile_1(dynamic $path): bool {
        return false;
    }
    public function isDirectory_1(dynamic $path): bool {
        return false;
    }
    public function getFilesAsStringArrayForPath_1(dynamic $currentDirPath): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0();
    }
    public function readAsString_1(dynamic $fileName): dynamic {
        $bytes = \JR::newArray(1000000, 0);
        return $this->readAsString_2($fileName, $bytes);
    }
    public function readAsString_2(dynamic $fileName, dynamic $bytes): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function close_1(dynamic $closeable): bool {
        try {
            if (($closeable !== null)) {
                $inputStream = ($closeable);
                $inputStream->close_0();
            }
            return true;
        } catch (\Throwable $jxN69537) {
            $jcN69537 = \JR::caught($jxN69537);
            if (($jcN69537 is \java\lang\Exception)) {
                $e = $jcN69537;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CLOSE, $e);
            return false;
            } else {
                throw $jxN69537;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFileSystem(): void {
    \org\allbinary\logic\io\file\AbFileSystem::jclinit();
}

