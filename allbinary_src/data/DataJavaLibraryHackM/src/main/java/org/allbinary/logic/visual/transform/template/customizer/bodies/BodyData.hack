// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\bodies;

class BodyData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $VIEWNAMEKEY = null;
    public int $MIN = 0;
    public static bool $jci_BodyData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BodyData) {
            return;
        }
        self::$jci_BodyData = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData())->jinit_BodyData_0();
    }

    public function initFields_BodyData(): this {
        $this->NAME = 'BODY_NAME';
        $this->VIEWNAMEKEY = 'Body';
        $this->MIN = 0;
        return $this;
    }
    public function jinit_BodyData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BodyData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_BodyData(): void {
    \org\allbinary\logic\visual\transform\template\customizer\bodies\BodyData::jclinit();
}

