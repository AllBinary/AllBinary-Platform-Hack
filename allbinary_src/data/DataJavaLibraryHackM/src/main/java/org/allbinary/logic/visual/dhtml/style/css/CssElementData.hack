// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\css;

class CssElementData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_CssElementData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CssElementData) {
            return;
        }
        self::$jci_CssElementData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\style\css\CssElementData())->jinit_CssElementData_0();
    }

    public function initFields_CssElementData(): this {
        $this->NAME = 'CSS_ELEMENT_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_CssElementData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CssElementData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CssElementData(): void {
    \org\allbinary\logic\visual\dhtml\style\css\CssElementData::jclinit();
}

