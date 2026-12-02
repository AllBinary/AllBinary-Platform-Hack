// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class StartCanvas extends \org\allbinary\canvas\RunnableCanvas implements \org\allbinary\game\displayable\canvas\GameCanvasRunnableInterface, \org\allbinary\game\displayable\canvas\MenuListener, \org\allbinary\graphics\displayable\event\DisplayChangeEventListener {
    public dynamic $basicColorFactory = null;
    public dynamic $features = null;
    public dynamic $openGLFeatureFactory = null;
    public dynamic $myCommandsFactory = null;
    public dynamic $gameAdStateFactory = null;
    public dynamic $gameStateFactory = null;
    public dynamic $gameInputStrings = null;
    public dynamic $formUtil = null;
    public dynamic $basicGameDemoPaintable = null;
    public dynamic $specialAnimationInterface = null;
    public dynamic $paintedSpecialAnimationInterface = null;
    public dynamic $fullScreenUtil = null;
    public dynamic $highScoresHelper = null;
    public dynamic $realHighScoresPaintable = null;
    public dynamic $highScoresPaintable = null;
    public int $state = 0;
    public dynamic $timeDelayHelper = null;
    public dynamic $highScoresFactoryInterface = null;
    public dynamic $menuInputProcessor = null;
    public dynamic $menuForm = null;
    public dynamic $gameInitializationInterfaceFactoryInterface = null;
    public bool $initialized = false;
    public dynamic $defaultPaintableInterface = null;
    public dynamic $paintableInterface = null;
    public dynamic $overlayPaintable = null;
    public int $tempWait = 0;
    public dynamic $inputToGameKeyMapping = null;
    public dynamic $gameRunnable = null;
    public dynamic $progressPaintable = null;
    public bool $isSingleKeyRepeatableProcessing = false;
    public dynamic $NONE = null;
    public dynamic $gameKeyEventFactory = null;
    public dynamic $SET_STATE = null;
    public dynamic $baseGameStatistics = null;
    public static bool $jci_StartCanvas = false;
    public static int $id = 0;
    public static dynamic $BOT_GAME_STATS = 'Bot Game Statistics: ';

    public static function jclinit(): void {
        if (self::$jci_StartCanvas) {
            return;
        }
        self::$jci_StartCanvas = true;
    }

    public function initFields_StartCanvas(): this {
        $this->basicColorFactory = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0();
        $this->features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $this->openGLFeatureFactory = \org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0();
        $this->myCommandsFactory = \org\allbinary\graphics\displayable\command\MyCommandsFactory::getInstance_0();
        $this->gameAdStateFactory = \org\allbinary\business\advertisement\GameAdStateFactory::getInstance_0();
        $this->gameStateFactory = \org\allbinary\game\state\GameStateFactory::getInstance_0();
        $this->gameInputStrings = \org\allbinary\game\input\GameInputStrings::getInstance_0();
        $this->formUtil = \org\allbinary\game\displayable\canvas\FormUtil::getInstance_0();
        $this->basicGameDemoPaintable = \org\allbinary\graphics\paint\StatePaintableFactory::getInstance_0();
        $this->specialAnimationInterface = \org\allbinary\animation\special\SpecialAnimation::getInstance_0();
        $this->paintedSpecialAnimationInterface = \org\allbinary\animation\special\SpecialAnimation::getInstance_0();
        $this->fullScreenUtil = \org\allbinary\canvas\FullScreenUtil::getInstance_0();
        $this->highScoresHelper = (new \org\allbinary\game\score\HighScoresHelper())->jinit_HighScoresHelper_0();
        $this->realHighScoresPaintable = (new \org\allbinary\game\score\HighScoresPaintable())->jinit_HighScoresPaintable_0();
        $this->highScoresPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->state = 0;
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(6000);
        $this->menuInputProcessor = \org\allbinary\game\displayable\canvas\NoMenuInputProcessor::getInstance_0();
        $this->menuForm = \org\allbinary\graphics\form\ScrollSelectionForm::getNullScrollSelectionForm_0();
        $this->defaultPaintableInterface = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->paintableInterface = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->tempWait = \org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0()->WAIT;
        $this->inputToGameKeyMapping = \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0();
        $this->gameRunnable = \org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0();
        $this->progressPaintable = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getLazyInstance_0();
        $this->isSingleKeyRepeatableProcessing = $this->features->isFeature_1(\org\allbinary\game\configuration\feature\InputFeatureFactory::getInstance_0()->SINGLE_KEY_REPEAT_PRESS);
        $this->NONE = \org\allbinary\game\input\GameKeyFactory::getInstance_0()->NONE;
        $this->gameKeyEventFactory = \org\allbinary\game\input\event\GameKeyEventFactory::getInstance_0();
        $this->SET_STATE = 'setState';
        $this->baseGameStatistics = \org\allbinary\canvas\GameStatisticsFactory::getInstance_0();
        return $this;
    }
    public function jinit_StartCanvas_7(dynamic $abeClientInformation, dynamic $commandListener, dynamic $highScoresFactoryInterface, dynamic $paintable, dynamic $overlayPaintable, dynamic $gameInitializationInterfaceFactoryInterface, bool $isContinue): this {
        $this->jinit_RunnableCanvas_3($commandListener, \org\allbinary\graphics\opengles\CurrentDisplayableFactory::getInstance_0()->DEFAULT_CHILD_NAME_LIST, true);
        $this->initFields_StartCanvas();
        $this->setWait_1(\org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0()->WAIT);
        $this->gameInitializationInterfaceFactoryInterface = $gameInitializationInterfaceFactoryInterface;
        \org\allbinary\game\init\GameInitializationUtil::getInstance_0()->initDemo_3($abeClientInformation, $this, $gameInitializationInterfaceFactoryInterface);
        \org\allbinary\graphics\ResizableListenerHandler::getInstance_0()->fireEvent_1(false);
        $this->overlayPaintable = $overlayPaintable;
        $this->highScoresFactoryInterface = $highScoresFactoryInterface;
        $this->setDefaultPaintableInterface_1($paintable);
        $this->setPaintableInterface_1($this->getDefaultPaintableInterface_0());
        if ($isContinue) {
            $this->addCommand_1(\org\allbinary\game\commands\GameCommandsFactory::getInstance_0()->CONTINUE_COMMAND);
        }
        if (\org\allbinary\game\configuration\event\ChangedGameFeatureListener::getInstance_0()->isChangedFeature_1(\org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0()->SOUND)) {
            $this->mediaInit_0();
        }
        \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler::getInstance_0()->addListenerInterface_1($this);
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onDisplayChangeEvent_1(dynamic $displayChangeEvent): void {
        try {
            $scrollSelectionForm = $this->getMenuForm_0();
            if (($scrollSelectionForm !== null)) {
                $formType = \org\allbinary\graphics\form\FormTypeFactory::getInstance_0()->getFormType_0();
                $rectangle = $this->formUtil->createFormRectangle_0();
                $scrollSelectionForm->init_2($rectangle, $formType);
            }
            $this->overlayPaintable->init_0();
        } catch (\Throwable $jxN99402) {
            $jcN99402 = \JR::caught($jxN99402);
            if (($jcN99402 is \java\lang\Exception)) {
                $e = $jcN99402;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->canvasStrings->ON_DISPLAY_CHANGE_EVENT, $e);
            } else {
                throw $jxN99402;
            }
        }
    }
    public function getCustomCommands_0(): dynamic {
        $gameCommandsFactory = \org\allbinary\game\commands\GameCommandsFactory::getInstance_0();
        if (\org\allbinary\J2MEUtil::isHTML_0()) {
            $commandArray = \JR::arr(vec[$gameCommandsFactory->START_COMMAND, \org\allbinary\game\score\HighScoreCommands::getInstance_0()->DISPLAY, \org\allbinary\game\displayable\canvas\GameInputMappingCanvas::$DISPLAY, $gameCommandsFactory->DISPLAY_ABOUT]);
            return $commandArray;
        } else {
            $commandList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $commandList->add_1($gameCommandsFactory->START_COMMAND);
            $inApplicationPurchaseFactory = \org\allbinary\logic\system\security\licensing\InApplicationPurchaseFactory::getInstance_0();
            if ($inApplicationPurchaseFactory->isEnabled_0()) {
                $list = \org\allbinary\logic\system\security\licensing\LockableFeatureFactory::getInstance_0()->getList_0();
                if ((($list->size_0() > 0) && (!$inApplicationPurchaseFactory->isPurchased_1($list->get_1(0))))) {
                    $commandList->add_1($gameCommandsFactory->BUY_COMMAND);
                }
            }
            $commandList->add_1(\org\allbinary\game\score\HighScoreCommands::getInstance_0()->DISPLAY);
            try {
                $isOverScan = \org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0()->isOverScan_0();
                if (\org\allbinary\game\layer\SWTUtil::$isSWT) {
                    $commandList->add_1(\org\allbinary\game\displayable\canvas\GameInputMappingCanvas::$DISPLAY);
                } else if ((!$isOverScan)) {
                    $commandList->add_1($gameCommandsFactory->DISPLAY_OPTIONS);
                    $commandList->add_1($gameCommandsFactory->DISPLAY_LOAD_FORM);
                    $commandList->add_1(\org\allbinary\game\displayable\canvas\GameInputMappingCanvas::$DISPLAY);
                }
            } catch (\Throwable $jxN100284) {
                $jcN100284 = \JR::caught($jxN100284);
                if (($jcN100284 is \java\lang\Exception)) {
                    $e = $jcN100284;
                } else {
                    throw $jxN100284;
                }
            }
            $commandList->add_1($gameCommandsFactory->DISPLAY_ABOUT);
            $commandArray = $commandList->toArray_0();
            return $commandArray;
        }
    }
    public function initCommands_1(dynamic $cmdListener): void {
        $this->removeAllCommands_0();
        $commandArray = $this->getCustomCommands_0();
        $size = \JR::alen($commandArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->addCommand_1($commandArray->a[$index]);
        }
        \org\allbinary\canvas\CustomGameMenuUtil::add_1($this);
        $this->setCommandListener_1($cmdListener);
    }
    public function initPostPaint_0(): void {
    }
    public function mediaInit_0(): void {
        \org\allbinary\media\audio\AllBinaryMediaManager::init_1(\org\allbinary\media\audio\EarlySoundsFactory::getInstance_0());
    }
    public function itemStateChanged_1(dynamic $item): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2($this->commonStrings->NOT_IMPLEMENTED, $this);
    }
    public function initMenu_0(): void {
        $this->close_0();
        $this->open_0();
    }
    public function open_0(): void {
        \org\allbinary\input\motion\gesture\observer\BasicMotionGesturesHandler::getInstance_0()->addListenerInterface_1($this->getMenuInputProcessor_0());
        \org\allbinary\game\input\event\GameKeyEventHandler::getInstance_0()->addListener_1($this->getMenuInputProcessor_0());
    }
    public function close_0(): void {
        \org\allbinary\input\motion\gesture\observer\BasicMotionGesturesHandler::getInstance_0()->removeListener_1($this->getMenuInputProcessor_0());
        \org\allbinary\game\input\event\GameKeyEventHandler::getInstance_0()->removeListener_1($this->getMenuInputProcessor_0());
    }
    public function getSourceId_0(): int {
        return self::$id;
    }
    public function keyPressed_1(int $keyCode): void {
        $this->keyPressedByDevice_2($keyCode, 0);
    }
    public function keyReleased_1(int $keyCode): void {
        $this->keyReleasedByDevice_2($keyCode, 0);
    }
    public function keyRepeated_1(int $keyCode): void {
        $this->keyRepeatedByDevice_2($keyCode, 0);
    }
    public function keyPressedByDevice_2(int $keyCode, int $deviceId): void {
        $this->addGameKeyEvent_2($keyCode, false);
    }
    public function keyReleasedByDevice_2(int $keyCode, int $deviceId): void {
        $this->removeGameKeyEvent_2($keyCode, false);
    }
    public function keyRepeatedByDevice_2(int $keyCode, int $deviceId): void {
        if ($this->isSingleKeyRepeatableProcessing) {
            $this->addGameKeyEvent_2($keyCode, true);
        }
    }
    public function addGameKeyEvent_2(int $keyCode, bool $repeated): void {
        try {
            $gameKey = $this->inputToGameKeyMapping->getInstanceForCanvas_2($this, $keyCode);
            if (($gameKey !== $this->NONE)) {
                $gameKeyEvent = $this->gameKeyEventFactory->getInstanceForInput_2($this, $gameKey);
                \org\allbinary\game\input\event\DownGameKeyEventHandler::getInstance_0()->fireEvent_1($gameKeyEvent);
            } else {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->gameInputStrings->NO_KEY)->appendint_1($keyCode)->toString_0(), $this, $this->gameInputStrings->ADD_KEY_EVENT);
            }
        } catch (\Throwable $jxN102611) {
            $jcN102611 = \JR::caught($jxN102611);
            if (($jcN102611 is \java\lang\Exception)) {
                $e = $jcN102611;
            $this->logUtil->put_4('Key Event Error', $this, $this->gameInputStrings->ADD_KEY_EVENT, $e);
            } else {
                throw $jxN102611;
            }
        }
    }
    public function removeGameKeyEvent_2(int $keyCode, bool $repeated): void {
        try {
            $gameKey = $this->inputToGameKeyMapping->getInstanceForCanvas_2($this, $keyCode);
            if (($gameKey !== $this->NONE)) {
                $gameKeyEvent = $this->gameKeyEventFactory->getInstanceForInput_2($this, $gameKey);
                \org\allbinary\game\input\event\UpGameKeyEventHandler::getInstance_0()->fireEvent_1($gameKeyEvent);
            } else {
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->gameInputStrings->NO_KEY)->appendint_1($keyCode)->toString_0(), $this, $this->gameInputStrings->REMOVE_KEY_EVENT);
            }
        } catch (\Throwable $jxN103098) {
            $jcN103098 = \JR::caught($jxN103098);
            if (($jcN103098 is \java\lang\Exception)) {
                $e = $jcN103098;
            $this->logUtil->put_4('Key Event Error', $this, $this->gameInputStrings->REMOVE_KEY_EVENT, $e);
            } else {
                throw $jxN103098;
            }
        }
    }
    public function pause_0(): void {
        $this->close_0();
        $this->setPaused_1(true);
    }
    public function unPause_0(): void {
        $this->open_0();
        $this->setPaused_1(false);
    }
    public function isPausable_0(): bool {
        if ((\JR::same(\org\allbinary\graphics\opengles\CurrentDisplayableFactory::getInstance_0()->getUsedRunnable_0(), \org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0()))) {
            return true;
        } else {
            return false;
        }
    }
    public function isGameOver_0(): bool {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonStrings->NOT_IMPLEMENTED)->append_1(' since not a game')->toString_0(), $this, 'isGameOver');
        return false;
    }
    public function setLoadStateHashtable_1(dynamic $hashtable): void {
        $this->logUtil->putF_3('Trying to continue a demo lol - only continue a game canvas not the demo', $this, 'setLoadStateHashtable');
    }
    public function getLoadStateHashtable_0(): dynamic {
        $this->logUtil->putF_3('Trying to continue a demo lol - only continue a game canvas not the demo', $this, 'getLoadStateHashtable');
        return $this->stdUtil->NULL_TABLE;
    }
    public function getCurrentStateHashtable_0(): dynamic {
        $this->logUtil->putF_3('Trying to save the AI lol', $this, 'getCurrentStateHashtable');
        return $this->stdUtil->NULL_TABLE;
    }
    public function setHighScoreSubmitted_1(bool $isNotUsed): void {
    }
    public function paint_1(dynamic $graphics): void {
        $this->paintableInterface->paint_1($graphics);
        $this->paintedSpecialAnimationInterface->paintXY_3($graphics, 0, 0);
        $this->highScoresPaintable->paint_1($graphics);
        $this->getBasicGameDemoPaintable_0()->paint_1($graphics);
        $this->overlayPaintable->paint_1($graphics);
        $this->progressPaintable->paint_1($graphics);
    }
    public function paintThreed_1(dynamic $graphics): void {
        $this->paintableInterface->paintThreed_1($graphics);
        $this->paintedSpecialAnimationInterface->paintThreedXYZ_4($graphics, 0, 0, 0);
    }
    public function processGameOver_0(): void {
        $this->logUtil->putF_3('Not Implemented since not a game', $this, 'setGameOver');
    }
    public function demoStateChange_0(): void {
        $newState = \JR::i32($this->state + 1);
        if (($newState > 2)) {
            $newState = 0;
        } else if (($newState == 2)) {
            if ((!$this->highScoresHelper->isAnyHighScores_0())) {
                $newState = 0;
            } else {
                $highScores = $this->highScoresHelper->getNextHighScores_0();
                if ((\JR::same($highScores, \org\allbinary\game\score\NullHighScoresSingletonFactory::getInstance_0()))) {
                    $newState = 0;
                } else {
                    $this->getRealHighScoresPaintable_0()->setHighScores_1($highScores);
                }
            }
        }
        $this->setState_1($newState);
        $this->updateDemoState_0();
    }
    public function updateDemoState_0(): void {
        \org\allbinary\logic\communication\log\PreLogUtil::put_3(\JV::toString_0(\org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->createInstance_1($this->state)), $this, $this->SET_STATE);
        $this->getBasicGameDemoPaintable_0()->setState_1($this->state);
        if (($this->state == 0)) {
            $this->highScoresPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
            $this->paintedSpecialAnimationInterface = $this->getSpecialAnimationInterface_0();
            $this->getSpecialAnimationInterface_0()->reset_0();
        } else if (($this->state == 1)) {
            $this->paintedSpecialAnimationInterface = \org\allbinary\animation\special\SpecialAnimation::getInstance_0();
        } else if (($this->state == 2)) {
            $this->highScoresPaintable = $this->getRealHighScoresPaintable_0();
        }
        $gameAdState = $this->gameAdStateFactory->getCurrentInstance_0();
        $gameAdState->processPageAdState_0();
    }
    public function getNextRandom_0(): int {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function createGameLayerManager_1(int $randomValue): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function createRunnable_1(int $randomLevel): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function createCanvas_0(): void {
        $this->highScoresPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $randomLevel = $this->getNextRandom_0();
    }
    public function start_0(): void {
    }
    public function preDemoProcess_0(): void {
        $this->overlayPaintable->update_0();
    }
    public function process_0(): void {
        $this->getMenuInputProcessor_0()->processInputList_0();
        $this->preDemoProcess_0();
        if (($this->state == 0)) {
            $indexedAnimationBehavior = $this->getSpecialAnimationInterface_0()->getAnimationBehavior_0();
            if (($indexedAnimationBehavior->loopIndex < 1)) {
                $this->timeDelayHelper->setStartTimeTNT_0();
            }
            $demoGameMidlet = $this->getCustomCommandListener_0();
        }
    }
    public function startDemoGame_0(): void {
    }
    public function processGame_0(): void {
        $this->gameRunnable->run_0();
        $this->specialAnimationInterface->nextFrame_0();
        $this->process_0();
    }
    public function run_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START_RUNNABLE, $this, $this->commonStrings->RUN);
        try {
            $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
            $progressCanvas->addNormalPortion_2(50, 'Demo Thread');
            $this->setCurrentThread_0();
            $this->setRunning_1(true);
            if ($this->features->isFeature_1(\org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0()->LOAD_ONDEMAND)) {
                $progressCanvas->end_0();
            } else {
                $progressCanvas->addNormalPortion_2(50, 'Demo Thread Running');
            }
            $this->fullScreenUtil->initOnRun_2($this, $this->getCustomCommandListener_0());
            $this->initMenu_0();
            $this->initPostPaint_0();
            $this->updateDemoState_0();
            if ($this->features->isDefault_1($this->openGLFeatureFactory->OPENGL_AS_GAME_THREAD)) {
                \org\allbinary\graphics\opengles\OpenGLThreadUtil::getInstance_0()->onResume_0();
            }
            if (($this->features->isDefault_1($this->openGLFeatureFactory->OPENGL_AS_GAME_THREAD) || \org\allbinary\J2MEUtil::isHTML_0())) {
            } else {
                while ($this->isRunning_0()) {
                    $this->loopTimeHelper->setStartTimeTNT_0();
                    $this->processGame_0();
                    $this->processLoopSleep_0();
                }
                $this->end_0();
            }
        } catch (\Throwable $jxN106854) {
            $jcN106854 = \JR::caught($jxN106854);
            if (($jcN106854 is \java\lang\Exception)) {
                $e = $jcN106854;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN106854;
            }
        }
        $this->logUtil->putF_3($this->commonStrings->END_RUNNABLE, $this, $this->commonStrings->RUN);
    }
    public function setRunning_1(bool $running): void {
        parent::setRunning_1($running);
        try {
            if (((($this->features->isDefault_1($this->openGLFeatureFactory->OPENGL) || \org\allbinary\J2MEUtil::isHTML_0())) && (!$running))) {
                $currentDisplayableFactory = \org\allbinary\graphics\opengles\CurrentDisplayableFactory::getInstance_0();
                $currentDisplayableFactory->clearRunnable_0();
                $this->end_0();
            }
        } catch (\Throwable $jxN107681) {
            $jcN107681 = \JR::caught($jxN107681);
            if (($jcN107681 is \java\lang\Exception)) {
                $e = $jcN107681;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->SET_RUNNING, $e);
            } else {
                throw $jxN107681;
            }
        }
    }
    public function end_0(): void {
        $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        $this->baseGameStatistics->add_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(self::$BOT_GAME_STATS)->append_1($this->baseGameStatistics->toString_0())->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE)->toString_0());
        $this->baseGameStatistics->init_0();
        if ($this->features->isFeature_1(\org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0()->LOAD_ONDEMAND)) {
            $progressCanvas->start_0();
        }
        $this->logUtil->putF_3('Demo End', $this, $this->commonStrings->RUN);
        $this->close_0();
        \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler::getInstance_0()->removeListener_1($this);
    }
    public function setGameState_1(dynamic $gameState): void {
    }
    public function getGameState_0(): dynamic {
        return $this->gameStateFactory->PLAYING_GAME_STATE;
    }
    public function getState_0(): int {
        return $this->state;
    }
    public function setState_1(int $state): void {
        $this->state = $state;
    }
    public function isHighScoreSubmitted_0(): bool {
        $this->logUtil->putF_3('Wow the AI got a high score!', $this, 'isHighScoreSubmitted');
        return false;
    }
    public function getRealHighScoresPaintable_0(): dynamic {
        return $this->realHighScoresPaintable;
    }
    public function setSpecialAnimationInterface_1(dynamic $specialAnimationInterface): void {
        $specialAnimationInterface->setFrame_1(0);
        $this->specialAnimationInterface = $specialAnimationInterface;
    }
    public function getSpecialAnimationInterface_0(): dynamic {
        return $this->specialAnimationInterface;
    }
    public function setPaintableInterface_1(dynamic $paintableInterface): void {
        $this->paintableInterface = $paintableInterface;
    }
    public function getPaintableInterface_0(): dynamic {
        return $this->paintableInterface;
    }
    public function setDefaultPaintableInterface_1(dynamic $defaultPaintableInterface): void {
        $this->defaultPaintableInterface = $defaultPaintableInterface;
    }
    public function getDefaultPaintableInterface_0(): dynamic {
        return $this->defaultPaintableInterface;
    }
    public function getHighScoresFactoryInterface_0(): dynamic {
        return $this->highScoresFactoryInterface;
    }
    public function setMenuInputProcessor_1(dynamic $menuInputProcessor): void {
        $this->menuInputProcessor = $menuInputProcessor;
    }
    public function getMenuInputProcessor_0(): dynamic {
        return $this->menuInputProcessor;
    }
    public function getMenuForm_0(): dynamic {
        return $this->menuForm;
    }
    public function setMenuForm_1(dynamic $menuForm): void {
        $this->menuForm = $menuForm;
    }
    public function isInitialized_0(): bool {
        return $this->initialized;
    }
    public function getOverlayPaintable_0(): dynamic {
        return $this->overlayPaintable;
    }
    public function setBasicGameDemoPaintable_1(dynamic $basicGameDemoPaintable): void {
        $this->basicGameDemoPaintable = $basicGameDemoPaintable;
    }
    public function getBasicGameDemoPaintable_0(): dynamic {
        return $this->basicGameDemoPaintable;
    }
    public function setTempWait_1(int $tempWait): void {
        $this->tempWait = $tempWait;
    }
    public function getTempWait_0(): int {
        return $this->tempWait;
    }
    public function isSingleThread_0(): bool {
        return (\org\allbinary\graphics\opengles\OpenGLFeatureUtil::getInstance_0()->isAnyThreed_0() || \org\allbinary\game\layer\SWTUtil::$isSWT);
    }
    public function isRunningInAnotherThread_0(): bool {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $openGLFeatureFactory = \org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0();
        if ($features->isDefault_1($openGLFeatureFactory->OPENGL_AS_GAME_THREAD)) {
            return true;
        } else {
            return $this->isRunning_0();
        }
    }
    public function getGameInitializationInterfaceFactoryInterface_0(): dynamic {
        return $this->gameInitializationInterfaceFactoryInterface;
    }
    public function getTitle_0(): dynamic {
        return parent::getTitle_0();
    }
    public function isPaused_0(): bool {
        return parent::isPaused_0();
    }
    public function getType_0(): int {
        return parent::getType_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_StartCanvas(): void {
    \org\allbinary\game\displayable\canvas\StartCanvas::jclinit();
}

