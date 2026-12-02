// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class PopupCommandFormInputProcessor extends \org\allbinary\game\displayable\canvas\CommandFormInputProcessor {
    public static bool $jci_PopupCommandFormInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_PopupCommandFormInputProcessor) {
            return;
        }
        self::$jci_PopupCommandFormInputProcessor = true;
    }

    public function initFields_PopupCommandFormInputProcessor(): this {
        return $this;
    }
    public function jinit_PopupCommandFormInputProcessor_5(dynamic $gameKeyEventList, int $playerInputId, dynamic $gameCanvas, dynamic $form, dynamic $popupMenuInputProcessor): this {
        $this->jinit_CommandFormInputProcessor_4($gameKeyEventList, $playerInputId, $gameCanvas, $form);
        $this->initFields_PopupCommandFormInputProcessor();
        return $this;
    }
    public function processInput_1(int $key): int {
        return parent::processInput_1($key);
    }
    public function processMotionInput_1(dynamic $motionGestureEvent): void {
        parent::processMotionInput_1($motionGestureEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_PopupCommandFormInputProcessor(): void {
    \org\allbinary\game\displayable\canvas\PopupCommandFormInputProcessor::jclinit();
}

