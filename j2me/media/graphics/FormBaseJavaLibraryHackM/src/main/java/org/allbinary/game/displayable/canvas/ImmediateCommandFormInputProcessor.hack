// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class ImmediateCommandFormInputProcessor extends \org\allbinary\game\displayable\canvas\CommandFormInputProcessor {
    public dynamic $timeHelper = null;
    public dynamic $gameCommandCanvas = null;
    public static bool $jci_ImmediateCommandFormInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ImmediateCommandFormInputProcessor) {
            return;
        }
        self::$jci_ImmediateCommandFormInputProcessor = true;
    }

    public function initFields_ImmediateCommandFormInputProcessor(): this {
        $this->timeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(25);
        return $this;
    }
    public function jinit_ImmediateCommandFormInputProcessor_4(dynamic $gameKeyEventList, int $playerInputId, dynamic $gameCommandCanvas, dynamic $form): this {
        $this->jinit_CommandFormInputProcessor_4($gameKeyEventList, $playerInputId, $gameCommandCanvas, $form);
        $this->initFields_ImmediateCommandFormInputProcessor();
        $this->gameCommandCanvas = $gameCommandCanvas;
        return $this;
    }
    public function onPressGameKeyEvent_1(dynamic $gameKeyEvent): void {
        try {
            parent::onPressGameKeyEvent_1($gameKeyEvent);
            if ($this->timeHelper->isTimeTNT_0()) {
                $this->processInputList_0();
                $this->gameCommandCanvas->repaintBehavior->onChangeRepaint_1($this->getCanvas_0());
            }
        } catch (\Throwable $jxN80686) {
            $jcN80686 = \JR::caught($jxN80686);
            if (($jcN80686 is \java\lang\Exception)) {
                $e = $jcN80686;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->gameInputStrings->ON_PRESS_GAME_KEY, $e);
            } else {
                throw $jxN80686;
            }
        }
    }
    public function onDownGameKeyEvent_1(dynamic $gameKeyEvent): void {
        try {
            parent::onDownGameKeyEvent_1($gameKeyEvent);
            if ($this->timeHelper->isTimeTNT_0()) {
                $this->processInputList_0();
                $this->gameCommandCanvas->repaintBehavior->onChangeRepaint_1($this->getCanvas_0());
            }
        } catch (\Throwable $jxN80984) {
            $jcN80984 = \JR::caught($jxN80984);
            if (($jcN80984 is \java\lang\Exception)) {
                $e = $jcN80984;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->gameInputStrings->ON_DOWN_GAME_KEY, $e);
            } else {
                throw $jxN80984;
            }
        }
    }
    public function onUpGameKeyEvent_1(dynamic $gameKeyEvent): void {
        try {
            parent::onUpGameKeyEvent_1($gameKeyEvent);
            if ($this->timeHelper->isTimeTNT_0()) {
                $this->processInputList_0();
                $this->gameCommandCanvas->repaintBehavior->onChangeRepaint_1($this->getCanvas_0());
            }
        } catch (\Throwable $jxN81282) {
            $jcN81282 = \JR::caught($jxN81282);
            if (($jcN81282 is \java\lang\Exception)) {
                $e = $jcN81282;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->gameInputStrings->ON_UP_GAME_KEY, $e);
            } else {
                throw $jxN81282;
            }
        }
    }
    public function onMotionGestureEvent_1(dynamic $motionGestureEvent): void {
        try {
            parent::onMotionGestureEvent_1($motionGestureEvent);
            if ($this->timeHelper->isTimeTNT_0()) {
                $this->processInputList_0();
                $this->gameCommandCanvas->repaintBehavior->onChangeRepaint_1($this->getCanvas_0());
            }
        } catch (\Throwable $jxN81580) {
            $jcN81580 = \JR::caught($jxN81580);
            if (($jcN81580 is \java\lang\Exception)) {
                $e = $jcN81580;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'onMotionGestureEvent', $e);
            } else {
                throw $jxN81580;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ImmediateCommandFormInputProcessor(): void {
    \org\allbinary\game\displayable\canvas\ImmediateCommandFormInputProcessor::jclinit();
}

