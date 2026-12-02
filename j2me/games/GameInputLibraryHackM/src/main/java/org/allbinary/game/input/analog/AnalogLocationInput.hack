// Generated Code Do Not Modify
namespace org\allbinary\game\input\analog;

class AnalogLocationInput extends \java\lang\Object_ {
    public int $playerId = 0;
    public dynamic $customGPoint = null;
    public int $rz = 0;
    public int $rightTrigger = 0;
    public int $leftTrigger = 0;
    public static bool $jci_AnalogLocationInput = false;
    public static dynamic $NULL_ANALOG_LOCATION_INPUT = null;

    public static function jclinit(): void {
        if (self::$jci_AnalogLocationInput) {
            return;
        }
        self::$jci_AnalogLocationInput = true;
        self::$NULL_ANALOG_LOCATION_INPUT = (new \org\allbinary\game\input\analog\AnalogLocationInput())->jinit_AnalogLocationInput_1(-1);
    }

    public function initFields_AnalogLocationInput(): this {
        return $this;
    }
    public function jinit_AnalogLocationInput_1(int $playerId): this {
        $this->jinit_Object_0();
        $this->initFields_AnalogLocationInput();
        $this->playerId = $playerId;
        $this->customGPoint = (new \org\allbinary\graphics\CustomGPoint())->jinit_CustomGPoint_3(0, 0, 0);
        return $this;
    }
    public function getPlayerId_0(): int {
        return $this->playerId;
    }
    public function getCustomGPoint_0(): dynamic {
        return $this->customGPoint;
    }
    public function getRz_0(): int {
        return $this->rz;
    }
    public function setRz_1(int $rz): void {
        $this->rz = $rz;
    }
    public function getRightTrigger_0(): int {
        return $this->rightTrigger;
    }
    public function setRightTrigger_1(int $rightTrigger): void {
        $this->rightTrigger = $rightTrigger;
    }
    public function getLeftTrigger_0(): int {
        return $this->leftTrigger;
    }
    public function setLeftTrigger_1(int $leftTrigger): void {
        $this->leftTrigger = $leftTrigger;
    }
}

<<__DynamicallyCallable>>
function jclinit_AnalogLocationInput(): void {
    \org\allbinary\game\input\analog\AnalogLocationInput::jclinit();
}

