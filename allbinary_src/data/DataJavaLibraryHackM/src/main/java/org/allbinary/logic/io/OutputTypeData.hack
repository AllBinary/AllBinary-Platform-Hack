// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class OutputTypeData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public static bool $jci_OutputTypeData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OutputTypeData) {
            return;
        }
        self::$jci_OutputTypeData = true;
        self::$instance = (new \org\allbinary\logic\io\OutputTypeData())->jinit_OutputTypeData_0();
    }

    public function initFields_OutputTypeData(): this {
        $this->NAME = 'OUTPUT_TYPE_NAME';
        return $this;
    }
    public function jinit_OutputTypeData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OutputTypeData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_OutputTypeData(): void {
    \org\allbinary\logic\io\OutputTypeData::jclinit();
}

