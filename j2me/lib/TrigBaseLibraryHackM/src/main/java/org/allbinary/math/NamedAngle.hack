// Generated Code Do Not Modify
namespace org\allbinary\math;

class NamedAngle extends \org\allbinary\math\Angle {
    public dynamic $name = null;
    public static bool $jci_NamedAngle = false;

    public static function jclinit(): void {
        if (self::$jci_NamedAngle) {
            return;
        }
        self::$jci_NamedAngle = true;
    }

    public function initFields_NamedAngle(): this {
        return $this;
    }
    public function jinit_NamedAngle_2(int $angle, dynamic $name): this {
        $this->jinit_Angle_1($angle);
        $this->initFields_NamedAngle();
        $this->name = $name;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NamedAngle(): void {
    \org\allbinary\math\NamedAngle::jclinit();
}

