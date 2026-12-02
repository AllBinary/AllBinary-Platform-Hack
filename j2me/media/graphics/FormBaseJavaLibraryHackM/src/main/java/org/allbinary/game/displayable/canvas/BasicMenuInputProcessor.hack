// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class BasicMenuInputProcessor extends \org\allbinary\game\input\PlayerGameInput implements \org\allbinary\input\motion\gesture\observer\BaseMotionGestureEventListener {
    public dynamic $motionGestureEventList = null;
    public dynamic $canvas = null;
    public static bool $jci_BasicMenuInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_BasicMenuInputProcessor) {
            return;
        }
        self::$jci_BasicMenuInputProcessor = true;
    }

    public function initFields_BasicMenuInputProcessor(): this {
        $this->motionGestureEventList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->canvas = \javax\microedition\lcdui\NullCanvas::$NULL_CANVAS;
        return $this;
    }
    public function jinit_BasicMenuInputProcessor_3(dynamic $gameKeyEventList, int $playerInputId, dynamic $gameCanvas): this {
        $this->jinit_PlayerGameInput_3($gameKeyEventList, (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), $playerInputId);
        $this->initFields_BasicMenuInputProcessor();
        $this->canvas = $gameCanvas;
        return $this;
    }
    public function onMotionGestureEvent_1(dynamic $motionGestureEvent): void {
        $this->motionGestureEventList->add_1($motionGestureEvent);
    }
    public function onScrolledMotionGestureEvent_1(dynamic $motionGestureEvent): void {
    }
    public function setCanvas_1(dynamic $canvas): void {
        $this->canvas = $canvas;
    }
    public function getCanvas_0(): dynamic {
        return $this->canvas;
    }
    public function processInputList_0(): int {
        return -1;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicMenuInputProcessor(): void {
    \org\allbinary\game\displayable\canvas\BasicMenuInputProcessor::jclinit();
}

