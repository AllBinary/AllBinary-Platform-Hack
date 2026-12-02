// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class PathData extends \java\lang\Object_ {
    public int $OFFSET = 0;
    public static bool $jci_PathData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PathData) {
            return;
        }
        self::$jci_PathData = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\PathData())->jinit_PathData_0();
    }

    public function initFields_PathData(): this {
        $this->OFFSET = 400;
        return $this;
    }

    public function jinit_PathData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PathData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_PathData(): void {
    \org\allbinary\media\graphics\geography\map\PathData::jclinit();
}

