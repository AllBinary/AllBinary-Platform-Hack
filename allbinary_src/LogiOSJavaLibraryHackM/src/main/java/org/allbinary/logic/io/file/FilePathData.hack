// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class FilePathData extends \java\lang\Object_ {
    public int $SEPARATORCHAR = 0;
    public dynamic $PATH_START = null;
    public static bool $jci_FilePathData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FilePathData) {
            return;
        }
        self::$jci_FilePathData = true;
        self::$instance = (new \org\allbinary\logic\io\file\FilePathData())->jinit_FilePathData_0();
    }

    public function initFields_FilePathData(): this {
        $this->SEPARATORCHAR = \java\io\File::$separatorChar;
        $this->PATH_START = \java\io\File::$separator;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_FilePathData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FilePathData();
        if ((\java\io\File::$separatorChar == 92)) {
            $this->PATH_START = (\JR::s(\java\io\File::$separator) . \JR::s(\java\io\File::$separator));
        }
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_FilePathData(): void {
    \org\allbinary\logic\io\file\FilePathData::jclinit();
}

