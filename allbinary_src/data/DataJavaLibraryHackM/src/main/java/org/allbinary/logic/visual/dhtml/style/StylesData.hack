// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style;

class StylesData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_StylesData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StylesData) {
            return;
        }
        self::$jci_StylesData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\style\StylesData())->jinit_StylesData_0();
    }

    public function initFields_StylesData(): this {
        $this->NAME = 'STYLES_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StylesData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StylesData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StylesData(): void {
    \org\allbinary\logic\visual\dhtml\style\StylesData::jclinit();
}

