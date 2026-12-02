// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\color;

class ColorsData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_ColorsData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ColorsData) {
            return;
        }
        self::$jci_ColorsData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\style\color\ColorsData())->jinit_ColorsData_0();
    }

    public function initFields_ColorsData(): this {
        $this->NAME = 'COLORS_NAME';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ColorsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ColorsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorsData(): void {
    \org\allbinary\logic\visual\dhtml\style\color\ColorsData::jclinit();
}

