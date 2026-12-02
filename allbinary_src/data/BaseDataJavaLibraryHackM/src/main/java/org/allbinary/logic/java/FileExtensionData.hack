// Generated Code Do Not Modify
namespace org\allbinary\logic\java;

class FileExtensionData extends \java\lang\Object_ {
    public dynamic $DOT_JAVA_SOURCE = null;
    public dynamic $JAVA_SOURCE = null;
    public static bool $jci_FileExtensionData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FileExtensionData) {
            return;
        }
        self::$jci_FileExtensionData = true;
        self::$instance = (new \org\allbinary\logic\java\FileExtensionData())->jinit_FileExtensionData_0();
    }

    public function initFields_FileExtensionData(): this {
        $this->DOT_JAVA_SOURCE = '.java';
        $this->JAVA_SOURCE = 'java';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_FileExtensionData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FileExtensionData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_FileExtensionData(): void {
    \org\allbinary\logic\java\FileExtensionData::jclinit();
}

