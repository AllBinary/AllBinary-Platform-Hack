// Generated Code Do Not Modify
namespace org\allbinary\math;

class Angle extends \java\lang\Object_ {
    public int $value = 0;
    public static bool $jci_Angle = false;

    public static function jclinit(): void {
        if (self::$jci_Angle) {
            return;
        }
        self::$jci_Angle = true;
    }

    public function initFields_Angle(): this {
        return $this;
    }
    public function jinit_Angle_1(int $angle): this {
        $this->jinit_Object_0();
        $this->initFields_Angle();
        $this->value = $angle;
        return $this;
    }
    public function getValue_0(): int {
        return $this->value;
    }
}

<<__DynamicallyCallable>>
function jclinit_Angle(): void {
    \org\allbinary\math\Angle::jclinit();
}

