// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class FileFactory extends \java\lang\Object_ {
    public dynamic $context = null;
    public static bool $jci_FileFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_FileFactory) {
            return;
        }
        self::$jci_FileFactory = true;
        self::$SINGLETON = (new \org\allbinary\logic\io\file\FileFactory())->jinit_FileFactory_1(\org\allbinary\data\resource\ResourceUtil::getInstance_0()->getContext_0());
    }

    public function initFields_FileFactory(): this {
        return $this;
    }
    public function jinit_FileFactory_1(dynamic $context): this {
        $this->jinit_Object_0();
        $this->initFields_FileFactory();
        $this->context = $context;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function isFile_1(dynamic $path): bool {
        try {
            $this->context->openFileInput_1($path);
            return true;
        } catch (\Throwable $jxN68151) {
            $jcN68151 = \JR::caught($jxN68151);
            if (($jcN68151 is \java\io\FileNotFoundException)) {
                $e = $jcN68151;
            return false;
            } else {
                throw $jxN68151;
            }
        }
    }
    public function getContext_0(): dynamic {
        return $this->context;
    }
    public function getFile_1(dynamic $filePath): dynamic {
        return \org\allbinary\logic\io\file\AbFile::createAbFileFromRawPath_1($filePath);
    }
    public function getInstance_2(dynamic $file, dynamic $childFilePath): dynamic {
        return \org\allbinary\logic\io\file\AbFile::createAbFileWithChild_2($file, $childFilePath);
    }
}

<<__DynamicallyCallable>>
function jclinit_FileFactory(): void {
    \org\allbinary\logic\io\file\FileFactory::jclinit();
}

