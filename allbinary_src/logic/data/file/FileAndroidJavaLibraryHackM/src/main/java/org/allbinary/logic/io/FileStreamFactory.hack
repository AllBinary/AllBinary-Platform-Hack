// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class FileStreamFactory extends \java\lang\Object_ {
    public dynamic $context = null;
    public static bool $jci_FileStreamFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_FileStreamFactory) {
            return;
        }
        self::$jci_FileStreamFactory = true;
        self::$SINGLETON = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_FileStreamFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$SINGLETON, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$SINGLETON = (new \org\allbinary\logic\io\FileStreamFactory())->jinit_FileStreamFactory_1(\org\allbinary\data\resource\ResourceUtil::getInstance_0()->getContext_0());
        }
        return self::$SINGLETON;
    }
    public function jinit_FileStreamFactory_1(dynamic $context): this {
        $this->jinit_Object_0();
        $this->initFields_FileStreamFactory();
        $this->context = $context;
        return $this;
    }
    public function getFileInputStreamInstance_2(dynamic $path, dynamic $fileName): dynamic {
        return (new \org\allbinary\logic\io\AbFileInputStream())->jinit_AbFileInputStream_1($this->getContext_0()->openFileInput_1($fileName));
    }
    public function getFileOutputStreamInstance_2(dynamic $path, dynamic $fileName): dynamic {
        $context = $this->getContext_0();
        $context->deleteFile_1($fileName);
        return (new \org\allbinary\logic\io\AbFileOutputStream())->jinit_AbFileOutputStream_1($context->openFileOutput_2($fileName, 0));
    }
    public function delete_2(dynamic $path, dynamic $fileName): void {
        $this->getContext_0()->deleteFile_1($fileName);
    }
    public function getContext_0(): dynamic {
        return $this->context;
    }
}

<<__DynamicallyCallable>>
function jclinit_FileStreamFactory(): void {
    \org\allbinary\logic\io\FileStreamFactory::jclinit();
}

