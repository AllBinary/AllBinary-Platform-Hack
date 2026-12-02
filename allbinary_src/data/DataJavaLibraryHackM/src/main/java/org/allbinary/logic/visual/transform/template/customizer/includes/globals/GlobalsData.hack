// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\includes\globals;

class GlobalsData extends \java\lang\Object_ {
    public static bool $jci_GlobalsData = false;
    public static dynamic $NAME = 'GLOBALS_NAME';

    public static function jclinit(): void {
        if (self::$jci_GlobalsData) {
            return;
        }
        self::$jci_GlobalsData = true;
    }

    public function initFields_GlobalsData(): this {
        return $this;
    }
    public function jinit_GlobalsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GlobalsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GlobalsData(): void {
    \org\allbinary\logic\visual\transform\template\customizer\includes\globals\GlobalsData::jclinit();
}

