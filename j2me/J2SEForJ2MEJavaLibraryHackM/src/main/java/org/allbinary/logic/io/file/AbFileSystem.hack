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
        $file = (new \java\io\File())->jinit_File_1($path);
        return ($file->isDirectory_0() || $file->isFile_0());
    }
    public function isDirectory_1(dynamic $path): bool {
        return (new \java\io\File())->jinit_File_1($path)->isDirectory_0();
    }
    public function getFilesAsStringArrayForPath_1(dynamic $currentDirPath): dynamic {
        $file = (new \java\io\File())->jinit_File_1($currentDirPath);
        if ($file->exists_0()) {
            return $file->list_0();
        } else {
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0();
        }
    }
    public function readAsString_1(dynamic $fileName): dynamic {
        $bytes = \JR::newArray(1000000, 0);
        return $this->readAsString_2($fileName, $bytes);
    }
    public function readAsString_2(dynamic $fileName, dynamic $bytes): dynamic {
        $closeable = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
        try {
            $idFile = (new \java\io\FileInputStream())->jinit_FileInputStream_1($fileName);
            $closeable = $idFile;
            $size = $idFile->read_1($bytes);
            if (($size > 0)) {
                return \JR::newString($bytes, 0, $size);
            }
        } catch (\Throwable $jxN70589) {
            $jcN70589 = \JR::caught($jxN70589);
            if (($jcN70589 is \java\lang\Exception)) {
                $e = $jcN70589;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'readAsString', $e);
            } else {
                throw $jxN70589;
            }
        } finally {
            $this->close_1($closeable);
        }
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function close_1(dynamic $closeable): bool {
        try {
            if (($closeable !== null)) {
                $inputStream = ($closeable);
                $inputStream->close_0();
            }
            return true;
        } catch (\Throwable $jxN71045) {
            $jcN71045 = \JR::caught($jxN71045);
            if (($jcN71045 is \java\lang\Exception)) {
                $e = $jcN71045;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CLOSE, $e);
            return false;
            } else {
                throw $jxN71045;
            }
        }
    }
    public static function main_1(dynamic $args): void {
        $isDirectory = \org\allbinary\logic\io\file\AbFileSystem::getInstance_0()->isDirectory_1('c:');
        \java\lang\System::$out->println_1(('isDirectory: ' . \JR::bstr($isDirectory)));
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFileSystem(): void {
    \org\allbinary\logic\io\file\AbFileSystem::jclinit();
}

