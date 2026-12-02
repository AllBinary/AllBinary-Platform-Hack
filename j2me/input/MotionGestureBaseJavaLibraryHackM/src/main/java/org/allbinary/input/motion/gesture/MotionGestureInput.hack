// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture;

class MotionGestureInput extends \org\allbinary\game\input\Input {
    public static bool $jci_MotionGestureInput = false;

    public static function jclinit(): void {
        if (self::$jci_MotionGestureInput) {
            return;
        }
        self::$jci_MotionGestureInput = true;
    }

    public function initFields_MotionGestureInput(): this {
        return $this;
    }
    public function jinit_MotionGestureInput_2(int $id, dynamic $name): this {
        $this->jinit_Input_2($id, $name);
        $this->initFields_MotionGestureInput();
        $inputFactory = \org\allbinary\game\input\InputFactory::getInstance_0();
        $inputFactory->add_2($this->getId_0(), $this);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionGestureInput(): void {
    \org\allbinary\input\motion\gesture\MotionGestureInput::jclinit();
}

