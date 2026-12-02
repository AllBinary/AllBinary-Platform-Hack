// Generated Code Do Not Modify
namespace org\allbinary\game\physics\velocity;

class NoDragVelocityBehavior extends \org\allbinary\game\physics\velocity\VelocityBehaviorBase {
    public static bool $jci_NoDragVelocityBehavior = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NoDragVelocityBehavior) {
            return;
        }
        self::$jci_NoDragVelocityBehavior = true;
        self::$instance = (new \org\allbinary\game\physics\velocity\NoDragVelocityBehavior())->jinit_NoDragVelocityBehavior_0();
    }

    public function initFields_NoDragVelocityBehavior(): this {
        return $this;
    }

    public function jinit_NoDragVelocityBehavior_0(): this {
        $this->jinit_VelocityBehaviorBase_0();
        $this->initFields_NoDragVelocityBehavior();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoDragVelocityBehavior(): void {
    \org\allbinary\game\physics\velocity\NoDragVelocityBehavior::jclinit();
}

