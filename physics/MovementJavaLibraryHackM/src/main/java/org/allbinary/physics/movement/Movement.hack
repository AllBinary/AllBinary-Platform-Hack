// Generated Code Do Not Modify
namespace org\allbinary\physics\movement;

class Movement extends \java\lang\Object_ implements \org\allbinary\physics\movement\MovementInterface {
    public static bool $jci_Movement = false;

    public static function jclinit(): void {
        if (self::$jci_Movement) {
            return;
        }
        self::$jci_Movement = true;
    }

    public function initFields_Movement(): this {
        return $this;
    }
    public function jinit_Movement_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Movement();
        return $this;
    }
    public function init_3(dynamic $speedBasicDecimal, int $angle, int $otherAngle): void {
    }
    public function process_1(dynamic $layer): void {
    }
    public function stop_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_Movement(): void {
    \org\allbinary\physics\movement\Movement::jclinit();
}

