// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class MapSelectionGameInputProcessor extends \org\allbinary\canvas\Processor implements \org\allbinary\game\input\GameInputProcessorInterface, \org\allbinary\game\input\PlayerGameInputCompositeInterface {
    public dynamic $logUtil = null;
    public dynamic $gameCanvas = null;
    public dynamic $raceTrackGeographicMapInterfaceFactoryInterface = null;
    public dynamic $preGameSelectorPaintable = null;
    public dynamic $inputTimeHelper = null;
    public dynamic $playerGameInput = null;
    public int $lockedIndex = 0;
    public dynamic $abRunnable = null;
    public static bool $jci_MapSelectionGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_MapSelectionGameInputProcessor) {
            return;
        }
        self::$jci_MapSelectionGameInputProcessor = true;
    }

    public function initFields_MapSelectionGameInputProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->inputTimeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(650);
        $this->abRunnable = (new \org\allbinary\game\input\MapSelectionGameInputProcessor_MapSelectionRunnable())->jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1($this, $this);
        return $this;
    }
    public function jinit_MapSelectionGameInputProcessor_4(dynamic $gameCanvas, dynamic $raceTrackGeographicMapInterfaceFactoryInterface, dynamic $mapSelectorPaintable, int $lockedIndex): this {
        $this->jinit_Processor_0();
        $this->initFields_MapSelectionGameInputProcessor();
        $this->gameCanvas = $gameCanvas;
        $this->raceTrackGeographicMapInterfaceFactoryInterface = $raceTrackGeographicMapInterfaceFactoryInterface;
        $this->preGameSelectorPaintable = $mapSelectorPaintable;
        $this->playerGameInput = (new \org\allbinary\game\input\GameInputProcessorComposite())->jinit_GameInputProcessorComposite_2('Map Selection', $this);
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
                    $this->preGameSelectorPaintable->getPreGameSelectionForm_0()->processInputKey_1($key);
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
            $list->clear_0();
        }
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

class MapSelectionGameInputProcessor_MapSelectionRunnable extends \org\allbinary\thread\ABRunnable {
    public dynamic $jouter = null;
    public dynamic $inputProcessor = null;
    public static bool $jci_MapSelectionGameInputProcessor_MapSelectionRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_MapSelectionGameInputProcessor_MapSelectionRunnable) {
            return;
        }
        self::$jci_MapSelectionGameInputProcessor_MapSelectionRunnable = true;
    }

    public function initFields_MapSelectionGameInputProcessor_MapSelectionRunnable(): this {
        return $this;
    }
        public function jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1(dynamic $jouter, dynamic $inputProcessor): this {
            $this->jouter = $jouter;
            $this->jinit_ABRunnable_0();
            $this->initFields_MapSelectionGameInputProcessor_MapSelectionRunnable();
            $this->inputProcessor = $inputProcessor;
            return $this;
        }
        public function run_0(): void {
            try {
                $this->setRunning_1(true);
                \org\allbinary\media\audio\SecondaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\media\audio\SelectSound::getInstance_0());
                $track = \JR::i32($this->inputProcessor->preGameSelectorPaintable->getPreGameSelectionForm_0()->getSelectedIndex_0() + 1);
                $wave = $this->inputProcessor->raceTrackGeographicMapInterfaceFactoryInterface->getFirstWaveWithTrack_1($track);
                $this->inputProcessor->gameCanvas->getLayerManager_0()->getGameInfo_0()->setCurrentLevel_1($wave);
                $this->inputProcessor->gameCanvas->buildGameInit_1(false);
                \org\allbinary\game\input\event\GameKeyEventHandler::getInstance_0()->removeListener_1($this->inputProcessor->getPlayerGameInput_0());
                $this->setRunning_1(false);
            } catch (\Throwable $jxN85098) {
                $jcN85098 = \JR::caught($jxN85098);
                if (($jcN85098 is \java\lang\Exception)) {
                    $e = $jcN85098;
                $this->setRunning_1(false);
                $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN85098;
                }
            }
        }
}

<<__DynamicallyCallable>>
function jclinit_MapSelectionGameInputProcessor(): void {
    \org\allbinary\game\input\MapSelectionGameInputProcessor::jclinit();
    \org\allbinary\game\input\MapSelectionGameInputProcessor_MapSelectionRunnable::jclinit();
}

