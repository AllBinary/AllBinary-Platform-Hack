// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style;

class StyleData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public int $NAMEMAXLEN = 0;
    public static bool $jci_StyleData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StyleData) {
            return;
        }
        self::$jci_StyleData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\style\StyleData())->jinit_StyleData_0();
    }

    public function initFields_StyleData(): this {
        $this->NAME = 'STYLE_NAME';
        $this->NAMEMAXLEN = 255;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StyleData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StyleData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StyleData(): void {
    \org\allbinary\logic\visual\dhtml\style\StyleData::jclinit();
}

