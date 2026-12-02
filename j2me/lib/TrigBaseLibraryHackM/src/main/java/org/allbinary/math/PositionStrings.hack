// Generated Code Do Not Modify
namespace org\allbinary\math;

class PositionStrings extends \java\lang\Object_ {
    public dynamic $X = null;
    public dynamic $Y = null;
    public dynamic $X_LABEL = null;
    public dynamic $Y_LABEL = null;
    public dynamic $Z_LABEL = null;
    public dynamic $DX_LABEL = null;
    public dynamic $DY_LABEL = null;
    public dynamic $DZ_LABEL = null;
    public static bool $jci_PositionStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PositionStrings) {
            return;
        }
        self::$jci_PositionStrings = true;
        self::$instance = (new \org\allbinary\math\PositionStrings())->jinit_PositionStrings_0();
    }

    public function initFields_PositionStrings(): this {
        $this->X = 'x';
        $this->Y = 'y';
        $this->X_LABEL = 'x: ';
        $this->Y_LABEL = 'y: ';
        $this->Z_LABEL = 'z: ';
        $this->DX_LABEL = 'dx: ';
        $this->DY_LABEL = 'dy: ';
        $this->DZ_LABEL = 'dz: ';
        return $this;
    }

    public function jinit_PositionStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PositionStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_PositionStrings(): void {
    \org\allbinary\math\PositionStrings::jclinit();
}

