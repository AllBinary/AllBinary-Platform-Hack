// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\css\property;

class CssPropertyValueData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_CssPropertyValueData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CssPropertyValueData) {
            return;
        }
        self::$jci_CssPropertyValueData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\style\css\property\CssPropertyValueData())->jinit_CssPropertyValueData_0();
    }

    public function initFields_CssPropertyValueData(): this {
        $this->NAME = 'CSS_PROPERTY_VALUE';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_CssPropertyValueData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CssPropertyValueData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CssPropertyValueData(): void {
    \org\allbinary\logic\visual\dhtml\style\css\property\CssPropertyValueData::jclinit();
}

