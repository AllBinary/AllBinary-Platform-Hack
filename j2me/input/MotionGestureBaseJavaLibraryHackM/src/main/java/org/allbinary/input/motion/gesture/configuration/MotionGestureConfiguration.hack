// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\configuration;

class MotionGestureConfiguration extends \java\lang\Object_ {
    public bool $diagonalMotionGestureAllowed = false;
    public int $diagonalTolerance = 0;
    public int $minimumMotionGesture = 0;
    public dynamic $button = null;
    public dynamic $color = null;
    public bool $executingActions = false;
    public int $mouseButtonMask = 0;
    public dynamic $activeCommands = null;
    public static bool $jci_MotionGestureConfiguration = false;

    public static function jclinit(): void {
        if (self::$jci_MotionGestureConfiguration) {
            return;
        }
        self::$jci_MotionGestureConfiguration = true;
    }

    public function initFields_MotionGestureConfiguration(): this {
        $this->diagonalMotionGestureAllowed = true;
        $this->diagonalTolerance = 7;
        $this->minimumMotionGesture = 9;
        $this->button = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->color = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLUE;
        $this->executingActions = true;
        $this->mouseButtonMask = 0;
        $this->activeCommands = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_MotionGestureConfiguration_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MotionGestureConfiguration();
        return $this;
    }
    public function addMotionGestureAction_2(dynamic $list, dynamic $commandAction): void {
        $this->activeCommands->add_1((new \org\allbinary\input\motion\gesture\MotionGestureToMotionGestureActionAssociation())->jinit_MotionGestureToMotionGestureActionAssociation_2($list, $commandAction));
    }
    public function clearMotionGestureAction_0(): void {
        $this->activeCommands->clear_0();
    }
    public function getAssociateCommandActionsList_0(): dynamic {
        return $this->activeCommands;
    }
    public function isDiagonalMotionGestureAllowed_0(): bool {
        return $this->diagonalMotionGestureAllowed;
    }
    public function isExecutingActionsAllowed_0(): bool {
        return $this->executingActions;
    }
    public function setExecutingActionsAllowed_1(bool $executingActionAllowed): void {
        $this->executingActions = $executingActionAllowed;
    }
    public function setDiagonalMotionGestureAllowed_1(bool $diagonalMotionGestureAllowed): void {
        $this->diagonalMotionGestureAllowed = $diagonalMotionGestureAllowed;
    }
    public function getDiagonalTolerance_0(): int {
        return $this->diagonalTolerance;
    }
    public function setDiagonalTolerance_1(int $diagonalTolerance): void {
        $this->diagonalTolerance = $diagonalTolerance;
    }
    public function getMinimumMotionGesture_0(): int {
        return $this->minimumMotionGesture;
    }
    public function setMinimumMotionGesture_1(int $minimumMotionGesture): void {
        $this->minimumMotionGesture = $minimumMotionGesture;
    }
    public function getButton_0(): dynamic {
        return $this->button;
    }
    public function setButton_1(dynamic $button): void {
        $this->button = $button;
    }
    public function getColor_0(): dynamic {
        return $this->color;
    }
    public function setColor_1(dynamic $color): void {
        $this->color = $color;
    }
    public function getMouseButtonMask_0(): int {
        return $this->mouseButtonMask;
    }
    public function setMouseButtonMask_1(int $mouseButtonMask): void {
        $this->mouseButtonMask = $mouseButtonMask;
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionGestureConfiguration(): void {
    \org\allbinary\input\motion\gesture\configuration\MotionGestureConfiguration::jclinit();
}

