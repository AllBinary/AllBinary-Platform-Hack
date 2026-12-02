// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\css\property;

class CssPropertyData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $VALUES = null;
    public static bool $jci_CssPropertyData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CssPropertyData) {
            return;
        }
        self::$jci_CssPropertyData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\style\css\property\CssPropertyData())->jinit_CssPropertyData_0();
    }

    public function initFields_CssPropertyData(): this {
        $this->NAME = 'CSS_PROPERTY_NAME';
        $this->VALUES = 'CSS_PROPERTY_VALUES';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_CssPropertyData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CssPropertyData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CssPropertyData(): void {
    \org\allbinary\logic\visual\dhtml\style\css\property\CssPropertyData::jclinit();
}

