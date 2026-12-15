// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class PreGameSelectionGameInputProcessor extends \org\allbinary\canvas\Processor implements \org\allbinary\game\input\GameInputProcessorInterface, \org\allbinary\game\input\PlayerGameInputCompositeInterface {
    public dynamic $logUtil = null;
    public dynamic $gameCanvas = null;
    public dynamic $preGameSelectorPaintable = null;
    public dynamic $inputTimeHelper = null;
    public dynamic $nextGameState = null;
    public dynamic $playerGameInput = null;
    public int $lockedIndex = 0;
    public dynamic $abRunnable = null;
    public static bool $jci_PreGameSelectionGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_PreGameSelectionGameInputProcessor) {
            return;
        }
        self::$jci_PreGameSelectionGameInputProcessor = true;
    }

    public function initFields_PreGameSelectionGameInputProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->inputTimeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(650);
        $this->abRunnable = (new \org\allbinary\game\input\PreGameSelectionGameInputProcessor_PreGameSelectionRunnable())->jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_1($this, $this);
        return $this;
    }
    public function jinit_PreGameSelectionGameInputProcessor_4(dynamic $gameCanvas, dynamic $preGameSelectorPaintable, dynamic $nextGameState, int $lockedIndex): this {
        $this->jinit_Processor_0();
        $this->initFields_PreGameSelectionGameInputProcessor();
        $this->gameCanvas = $gameCanvas;
        $this->preGameSelectorPaintable = $preGameSelectorPaintable;
        $this->nextGameState = $nextGameState;
        $this->playerGameInput = (new \org\allbinary\game\input\GameInputProcessorComposite())->jinit_GameInputProcessorComposite_2('Pre Game Selection', $this);
        $this->lockedIndex = $lockedIndex;
        return $this;
    }
    public function process_0(): void {
        $this->getPlayerGameInput_0()->update_0();
    }
    public function onInput_1(dynamic $list): void {
        $size = $list->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $anyType = $list->get_1($index);
            $key = \org\allbinary\game\input\event\GameKeyEventUtil::getKey_1($anyType);
            if ((((($key == \javax\microedition\lcdui\Canvas::$LEFT) || ($key == \javax\microedition\lcdui\Canvas::$RIGHT)) || ($key == \javax\microedition\lcdui\Canvas::$UP)) || ($key == \javax\microedition\lcdui\Canvas::$DOWN))) {
                if ($this->inputTimeHelper->isTimeTNT_0()) {
                    \org\allbinary\media\audio\SecondaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\media\audio\SelectSound::getInstance_0());
                    $this->getPreGameSelectorPaintable_0()->getPreGameSelectionForm_0()->processInputKey_1($key);
                    break;
                }
            } else if (($key == \javax\microedition\lcdui\Canvas::$KEY_NUM0)) {
                $selectedIndex = $this->preGameSelectorPaintable->getPreGameSelectionForm_0()->getSelectedIndex_0();
                if ((($selectedIndex < $this->lockedIndex) || (!\org\allbinary\logic\system\security\licensing\LockedUtil::getInstance_0()->isLocked_0()))) {
                    if ((!$this->abRunnable->isRunning_0())) {
                        $this->abRunnable->setRunning_1(true);
                        \org\allbinary\thread\ThreadObjectUtil::getInstance_0()->processThread_1($this->abRunnable);
                    }
                    break;
                } else {
                    \org\allbinary\logic\system\security\licensing\LockedFeatureNotificationUtil::getInstance_0()->fire_0();
                }
            }
        }
        $list->clear_0();
    }
    public function getPreGameSelectorPaintable_0(): dynamic {
        return $this->preGameSelectorPaintable;
    }
    public function processInput_1(dynamic $layerManager): void {
    }
    public function initInputProcessors_0(): void {
    }
    public function getName_0(): dynamic {
        return $this->toString_0();
    }
    public function getPlayerGameInput_0(): dynamic {
        return $this->playerGameInput;
    }
}

class PreGameSelectionGameInputProcessor_PreGameSelectionRunnable extends \org\allbinary\thread\ABRunnable {
    public dynamic $jouter = null;
    public dynamic $inputProcessor = null;
    public static bool $jci_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable) {
            return;
        }
        self::$jci_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable = true;
    }

    public function initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable(): this {
        return $this;
    }
        public function jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_1(dynamic $jouter, dynamic $inputProcessor): this {
            $this->jouter = $jouter;
            $this->jinit_ABRunnable_0();
            $this->initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable();
            $this->inputProcessor = $inputProcessor;
            return $this;
        }
        public function run_0(): void {
            try {
                $this->setRunning_1(true);
                \org\allbinary\media\audio\SecondaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\media\audio\SelectSound::getInstance_0());
                $this->inputProcessor->gameCanvas->setGameState_1($this->inputProcessor->nextGameState);
                \org\allbinary\game\input\event\GameKeyEventHandler::getInstance_0()->removeListener_1($this->inputProcessor->getPlayerGameInput_0());
                $this->setRunning_1(false);
            } catch (\Throwable $jxN84501) {
                $jcN84501 = \JR::caught($jxN84501);
                if (($jcN84501 is \java\lang\Exception)) {
                    $e = $jcN84501;
                $this->setRunning_1(false);
                $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN84501;
                }
            }
        }
}

<<__DynamicallyCallable>>
function jclinit_PreGameSelectionGameInputProcessor(): void {
    \org\allbinary\game\input\PreGameSelectionGameInputProcessor::jclinit();
    \org\allbinary\game\input\PreGameSelectionGameInputProcessor_PreGameSelectionRunnable::jclinit();
}

