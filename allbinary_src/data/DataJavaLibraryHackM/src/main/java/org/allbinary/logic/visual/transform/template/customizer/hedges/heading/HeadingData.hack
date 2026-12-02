// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\hedges\heading;

class HeadingData extends \java\lang\Object_ {
    public static bool $jci_HeadingData = false;
    public static dynamic $NAME = 'HEADER_NAME';

    public static function jclinit(): void {
        if (self::$jci_HeadingData) {
            return;
        }
        self::$jci_HeadingData = true;
    }

    public function initFields_HeadingData(): this {
        return $this;
    }
    public function jinit_HeadingData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HeadingData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HeadingData(): void {
    \org\allbinary\logic\visual\transform\template\customizer\hedges\heading\HeadingData::jclinit();
}

