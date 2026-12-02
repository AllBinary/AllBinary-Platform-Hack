// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\color;

class ColorData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_ColorData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ColorData) {
            return;
        }
        self::$jci_ColorData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\style\color\ColorData())->jinit_ColorData_0();
    }

    public function initFields_ColorData(): this {
        $this->NAME = 'COLOR_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ColorData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ColorData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorData(): void {
    \org\allbinary\logic\visual\dhtml\style\color\ColorData::jclinit();
}

