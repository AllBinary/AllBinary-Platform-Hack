// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class ProgressCanvas extends \org\allbinary\canvas\RunnableCanvas implements \org\allbinary\graphics\paint\PaintableInterface, \org\allbinary\graphics\font\UpdateMyFontInterface {
    public bool $hasPainted = false;
    public dynamic $backgroundBasicColor = null;
    public dynamic $GAUGE_PAINTABLE = null;
    public num $maxValue = 0.0;
    public dynamic $gauge = null;
    public dynamic $TEXT = null;
    public dynamic $updateMyFontProcessor = null;
    public dynamic $myFontProcessor = null;
    public dynamic $allbinaryMidlet = null;
    public num $value = 0.0;
    public dynamic $text = null;
    public bool $background = false;
    public dynamic $paintable = null;
    public bool $inProgress = false;
    public dynamic $IN_GAME_PROCESSOR = null;
    public dynamic $inGameProcessor = null;
    public dynamic $progressEndListener = null;
    public dynamic $backgroundLabel = null;
    public dynamic $START_BACKGROUND = null;
    public dynamic $ADD_PORTION = null;
    public dynamic $ADD_EARLY_PORTION = null;
    public static bool $jci_ProgressCanvas = false;

    public static function jclinit(): void {
        if (self::$jci_ProgressCanvas) {
            return;
        }
        self::$jci_ProgressCanvas = true;
    }

    public function initFields_ProgressCanvas(): this {
        $this->GAUGE_PAINTABLE = (new \org\allbinary\graphics\canvas\transition\progress\ProgressPaintable())->jinit_ProgressPaintable_1($this);
        $this->maxValue = \JR::f32(100.0);
        $this->TEXT = $this->commonStrings->LOADING;
        $this->updateMyFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->myFontProcessor = $this->updateMyFontProcessor;
        $this->allbinaryMidlet = \org\allbinary\midlet\AllBinaryMidlet::getNullInstance_0();
        $this->text = $this->TEXT;
        $this->background = true;
        $this->paintable = $this->GAUGE_PAINTABLE;
        $this->inProgress = false;
        $this->IN_GAME_PROCESSOR = (new \org\allbinary\graphics\canvas\transition\progress\ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1())->jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0();
        $this->inGameProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->progressEndListener = \org\allbinary\graphics\canvas\transition\progress\ProgressEndListener::$instance;
        $this->backgroundLabel = 'Background AI Game Loading...';
        $this->START_BACKGROUND = 'startBackground';
        $this->ADD_PORTION = 'addPortion';
        $this->ADD_EARLY_PORTION = 'addEarlyPortion';
        return $this;
    }
    public function jinit_ProgressCanvas_3(dynamic $title, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_RunnableCanvas_3(\javax\microedition\lcdui\NullCommandListener::$NULL_COMMAND_LISTENER, \org\allbinary\graphics\displayable\CanvasStrings::getInstance_0()->EMPTY_CHILD_NAME_LIST, false);
        $this->initFields_ProgressCanvas();
        $this->backgroundBasicColor = $backgroundBasicColor;
        $this->gauge = (new \org\allbinary\graphics\form\item\ABCustomGaugeItem())->jinit_ABCustomGaugeItem_5(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \JR::d2i($this->maxValue), 0, $backgroundBasicColor, $foregroundBasicColor);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->gauge->setHeight_1(\JR::i32($font->getHeight_0() + 2));
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function init_1(dynamic $gameMidlet): void {
        $this->allbinaryMidlet = $gameMidlet;
    }
    public function update_1(dynamic $graphics): void {
    }
    public function initCommands_1(dynamic $cmdListener): void {
    }
    public function getMaxValue_0(): num {
        return $this->maxValue;
    }
    public function start_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->START_METHOD_NAME);
        $this->setBackground_1(true);
        $this->gauge->setHeight_1(30);
        $this->gauge->setLabel_1($this->commonStrings->PLEASE_WAIT);
        $this->setText_1($this->TEXT);
        $this->setValue_1(0);
        $this->inGameProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->paintable = $this->GAUGE_PAINTABLE;
        $this->inProgress = true;
    }
    public function startBackground_1(bool $background): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->START_BACKGROUND);
        $this->setBackground_1($background);
        $this->myFontProcessor = $this->updateMyFontProcessor;
        $this->gauge->setLabel_1($this->backgroundLabel);
        $this->setText_1($this->TEXT);
        $this->setValue_1(0);
        $this->inGameProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->paintable = $this->GAUGE_PAINTABLE;
    }
    public function endActual_0(): void {
        $this->allbinaryMidlet->commandAction_2(\org\allbinary\game\commands\GameCommandsFactory::getInstance_0()->SHOW_GAME_CANVAS, \javax\microedition\lcdui\NullCanvas::$NULL_CANVAS);
        $this->inProgress = false;
        $this->inGame_0();
    }
    public function inGame_0(): void {
        $this->progressEndListener->onEndEvent_0();
        $this->inGameProcessor = $this->IN_GAME_PROCESSOR;
    }
    public function end_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->END_METHOD_NAME);
        $this->gauge->setValue_1($this->getMaxValue_0());
        $this->endActual_0();
        $this->paintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
    }
    public function endFromInitialLazyLoadingComplete_0(): void {
        $this->progressEndListener->onEndEvent_0();
        $this->gauge->setValue_1($this->getMaxValue_0());
        $this->inGameProcessor = $this->IN_GAME_PROCESSOR;
    }
    public function isInGame_0(): bool {
        if (($this->inGameProcessor === $this->IN_GAME_PROCESSOR)) {
            return true;
        }
        return false;
    }
    public function endIfPaintedSinceStart_0(): void {
    }
    public function addEarlyPortion_3(int $value, dynamic $text, int $index): void {
        $this->setText_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($text)->append_1(\JV::toString_0(\org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1($index)))->toString_0());
        $this->gauge->setValue_1(($this->gauge->getValue_0() + \JR::f32(\JR::ddiv($this->getMaxValue_0(), \JR::f32($value)))));
    }
    public function addPortion_3(int $value, dynamic $text, int $index): void {
        $this->setText_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($text)->append_1(\JV::toString_0(\org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1($index)))->toString_0());
        \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->text, $this, $this->ADD_PORTION);
        $this->gauge->setValue_1(($this->gauge->getValue_0() + \JR::f32(\JR::ddiv($this->getMaxValue_0(), \JR::f32($value)))));
    }
    public function addNormalPortion_2(int $value, dynamic $text): void {
        if (($this->text !== $text)) {
            \org\allbinary\logic\communication\log\PreLogUtil::put_3($text, $this, $this->ADD_PORTION);
        }
        $this->setText_1($text);
        $this->gauge->setValue_1(($this->gauge->getValue_0() + \JR::f32(\JR::ddiv($this->getMaxValue_0(), \JR::f32($value)))));
    }
    public function setValue_1(int $value): void {
        $this->value = \JR::f32($value);
        $this->gauge->setValue_1(\JR::f32($value));
    }
    public function paint_1(dynamic $graphics): void {
        $this->paintable->paint_1($graphics);
    }
    public function paint2_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $graphics->setColor_1($this->backgroundBasicColor->intValue_0());
        $graphics->fillRect_4(0, 0, $this->displayInfo->getLastWidth_0(), $this->displayInfo->getLastHeight_0());
        $this->gauge->paintXY_3($graphics, 0, 0);
        $this->hasPainted = true;
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
    public function getValue_0(): num {
        return $this->value;
    }
    public function setText_1(dynamic $text): void {
        $this->text = $text;
    }
    public function getText_0(): dynamic {
        return $this->text;
    }
    public function setBackground_1(bool $background): void {
        $this->background = $background;
    }
    public function isBackground_0(): bool {
        return $this->background;
    }
}

class ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 extends \org\allbinary\canvas\Processor {
    public dynamic $pathFindingThreadPool = null;
    public static bool $jci_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1) {
            return;
        }
        self::$jci_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 = true;
    }

    public function initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1(): this {
        return $this;
    }
        public function jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0(): this {
            $this->jinit_Processor_0();
            $this->initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1();
            $this->pathFindingThreadPool = \org\allbinary\thread\PathFindingThreadPool::getInstance_0();
            return $this;
        }
        public function process_0(): void {
            $this->pathFindingThreadPool->runAPriorityTask_0();
        }
}

<<__DynamicallyCallable>>
function jclinit_ProgressCanvas(): void {
    \org\allbinary\graphics\canvas\transition\progress\ProgressCanvas::jclinit();
    \org\allbinary\graphics\canvas\transition\progress\ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1::jclinit();
}

