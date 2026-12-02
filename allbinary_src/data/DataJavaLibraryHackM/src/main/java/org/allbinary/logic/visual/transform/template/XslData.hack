// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template;

class XslData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $ROOT_IMPORT_URI = null;
    public static bool $jci_XslData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_XslData) {
            return;
        }
        self::$jci_XslData = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\template\XslData())->jinit_XslData_0();
    }

    public function initFields_XslData(): this {
        $this->NAME = 'XSL_NAME';
        $this->ROOT_IMPORT_URI = 'ROOT_IMPORT_URI';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_XslData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_XslData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_XslData(): void {
    \org\allbinary\logic\visual\transform\template\XslData::jclinit();
}

