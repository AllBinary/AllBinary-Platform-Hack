// Generated Code Do Not Modify
namespace org\allbinary\game\physics\friction;

class FrictionData extends \java\lang\Object_ {
    public static bool $jci_FrictionData = false;
    public static int $FRICTION_DENOMINATOR = 100;

    public static function jclinit(): void {
        if (self::$jci_FrictionData) {
            return;
        }
        self::$jci_FrictionData = true;
    }

    public function initFields_FrictionData(): this {
        return $this;
    }
    public function jinit_FrictionData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FrictionData();
        return $this;
    }
    public static function getFrictionDenominator_0(): int {
        return self::$FRICTION_DENOMINATOR;
    }
}

<<__DynamicallyCallable>>
function jclinit_FrictionData(): void {
    \org\allbinary\game\physics\friction\FrictionData::jclinit();
}

