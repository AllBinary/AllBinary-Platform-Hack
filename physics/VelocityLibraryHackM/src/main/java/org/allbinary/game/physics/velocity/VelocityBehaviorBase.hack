// Generated Code Do Not Modify
namespace org\allbinary\game\physics\velocity;

class VelocityBehaviorBase extends \java\lang\Object_ {
    public static bool $jci_VelocityBehaviorBase = false;

    public static function jclinit(): void {
        if (self::$jci_VelocityBehaviorBase) {
            return;
        }
        self::$jci_VelocityBehaviorBase = true;
    }

    public function initFields_VelocityBehaviorBase(): this {
        return $this;
    }

    public function jinit_VelocityBehaviorBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_VelocityBehaviorBase();
        return $this;
    }
    public function reduce_3(dynamic $velocityProperties, int $nominator, int $denominator): void {
    }
    public function reduceX_3(dynamic $velocityProperties, int $nominator, int $denominator): void {
    }
    public function reduceY_3(dynamic $velocityProperties, int $nominator, int $denominator): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_VelocityBehaviorBase(): void {
    \org\allbinary\game\physics\velocity\VelocityBehaviorBase::jclinit();
}

