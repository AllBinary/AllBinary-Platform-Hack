// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class AllBinaryGameCanvas extends \org\allbinary\canvas\RunnableCanvas implements \org\allbinary\game\displayable\canvas\AllBinaryGameCanvasInterface, \org\allbinary\game\displayable\canvas\GameCanvasRunnableInterface, \org\allbinary\game\displayable\canvas\MenuListener, \org\allbinary\game\IntermissionCompositeInterface, \org\allbinary\game\IntermissionEnableListenerInterface, \org\allbinary\game\displayable\canvas\PopupMenuInterface, \org\allbinary\graphics\displayable\event\DisplayChangeEventListener, \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $basicColorFactory = null;
    public dynamic $basicSetColorUtil = null;
    public dynamic $touchFeatureFactory = null;
    public dynamic $openGLFeatureFactory = null;
    public dynamic $touchButtonFactory = null;
    public dynamic $gameAdStateFactory = null;
    public dynamic $gameStrings = null;
    public dynamic $gameInputStrings = null;
    public dynamic $gameStateFactory = null;
    public dynamic $gameTickTimeDelayHelper = null;
    public dynamic $gameTickDisplayInfoSingleton = null;
    public dynamic $gameRunnable = null;
    public dynamic $gamePauseRunnable = null;
    public dynamic $formUtil = null;
    public dynamic $myFormUtil = null;
    public dynamic $updateMyFontProcessor = null;
    public dynamic $myFontProcessor = null;
    public dynamic $gameSpecificPaintable = null;
    public dynamic $sensorGameUpdateProcessor = null;
    public dynamic $endGameInfo = null;
    public dynamic $startIntermissionInterface = null;
    public dynamic $endLevelIntermissionInterface = null;
    public dynamic $gameLayerManager = null;
    public dynamic $gameState = null;
    public bool $gameOver = false;
    public bool $initialized = false;
    public dynamic $gameStateTimeHelper = null;
    public dynamic $highScoresHelper = null;
    public bool $highScoreSubmitted = false;
    public dynamic $realHighScoresPaintable = null;
    public dynamic $highScoresPaintable = null;
    public dynamic $localPlayerGameInputList = null;
    public bool $isCheating = false;
    public dynamic $hashtable = null;
    public bool $isSingleKeyRepeatableProcessing = false;
    public dynamic $gameInitializationInterfaceFactoryInterface = null;
    public dynamic $touchButtonsPaintable = null;
    public dynamic $touchPaintable = null;
    public dynamic $cheatProcessor = null;
    public dynamic $gameInputProcessor = null;
    public dynamic $endGameProcessor = null;
    public dynamic $realEndGameProcessor = null;
    public dynamic $startIntermissionProcessor = null;
    public dynamic $realStartIntermissionProcessor = null;
    public dynamic $endGamePaintable = null;
    public dynamic $endGameStatePaintable = null;
    public dynamic $nonBotPaintable = null;
    public dynamic $intermissionPaintable = null;
    public dynamic $startIntermissionPaintable = null;
    public dynamic $mainStateProcessor = null;
    public dynamic $processGameProcessor = null;
    public dynamic $highScoresFactoryInterface = null;
    public int $startLevel = 0;
    public dynamic $mainMenuInputProcessor = null;
    public dynamic $popupMenuInputProcessor = null;
    public dynamic $menuInputProcessor = null;
    public dynamic $menuForm = null;
    public dynamic $formPaintable = null;
    public dynamic $openMenuPaintable = null;
    public dynamic $menuPaintable = null;
    public dynamic $currentTouchInputFactory = null;
    public dynamic $colorFillPaintable = null;
    public dynamic $baseGameStatistics = null;
    public dynamic $primaryPlayerQueue = null;
    public dynamic $secondaryPlayerQueue = null;
    public dynamic $BUILD_GAME = null;
    public dynamic $gameTypeFactory = null;
    public dynamic $screenCapture = null;
    public dynamic $basicMotionGesturesHandler = null;
    public dynamic $gameKeyEventHandler = null;
    public dynamic $gameBehavior = null;
    public dynamic $menuBehavior = null;
    public dynamic $progressPaintable = null;
    public int $fontHeightP = 0;
    public dynamic $gameCanvasStartListener = null;
    public dynamic $rawGameInputProcessor = null;
    public dynamic $rawInputProcessor = null;
    public dynamic $inputProcessor = null;
    public int $YIELD_SLEEP = 0;
    public static bool $jci_AllBinaryGameCanvas = false;
    public static int $id = 0;
    public static int $TYPE = 2;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryGameCanvas) {
            return;
        }
        self::$jci_AllBinaryGameCanvas = true;
    }

    public function initFields_AllBinaryGameCanvas(): this {
        $this->basicColorFactory = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0();
        $this->basicSetColorUtil = \org\allbinary\graphics\color\BasicColorSetUtil::getInstance_0();
        $this->touchFeatureFactory = \org\allbinary\game\configuration\feature\TouchFeatureFactory::getInstance_0();
        $this->openGLFeatureFactory = \org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0();
        $this->touchButtonFactory = \org\allbinary\input\motion\button\TouchButtonFactory::getInstance_0();
        $this->gameAdStateFactory = \org\allbinary\business\advertisement\GameAdStateFactory::getInstance_0();
        $this->gameStrings = \org\allbinary\game\GameStrings::getInstance_0();
        $this->gameInputStrings = \org\allbinary\game\input\GameInputStrings::getInstance_0();
        $this->gameStateFactory = \org\allbinary\game\state\GameStateFactory::getInstance_0();
        $this->gameTickTimeDelayHelper = \org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0();
        $this->gameTickDisplayInfoSingleton = \org\allbinary\graphics\displayable\GameTickDisplayInfoSingleton::getInstance_0();
        $this->gameRunnable = (new \org\allbinary\game\displayable\canvas\GameCanvasRunnable())->jinit_GameCanvasRunnable_1($this);
        $this->gamePauseRunnable = (new \org\allbinary\game\displayable\canvas\GameCanvasPauseRunnable())->jinit_GameCanvasPauseRunnable_1($this);
        $this->formUtil = \org\allbinary\game\displayable\canvas\FormUtil::getInstance_0();
        $this->myFormUtil = \org\allbinary\game\displayable\canvas\MyFormUtil::getInstance_0();
        $this->updateMyFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->myFontProcessor = $this->updateMyFontProcessor;
        $this->gameSpecificPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->sensorGameUpdateProcessor = (new \org\allbinary\input\gyro\SingleSensorGameUpdateProcessor())->jinit_SingleSensorGameUpdateProcessor_0();
        $this->endGameInfo = (new \org\allbinary\game\displayable\canvas\EndGameInfo())->jinit_EndGameInfo_0();
        $this->startIntermissionInterface = (new \org\allbinary\game\Intermission())->jinit_Intermission_0();
        $this->endLevelIntermissionInterface = (new \org\allbinary\game\Intermission())->jinit_Intermission_0();
        $this->gameLayerManager = \org\allbinary\game\layer\AllBinaryGameLayerManager::getNullInstance_0();
        $this->gameState = $this->gameStateFactory->NO_GAME_STATE;
        $this->gameStateTimeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(0);
        $this->realHighScoresPaintable = (new \org\allbinary\game\score\HighScoresPaintable())->jinit_HighScoresPaintable_0();
        $this->highScoresPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->localPlayerGameInputList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->hashtable = $this->stdUtil->NULL_TABLE;
        $this->gameInitializationInterfaceFactoryInterface = \org\allbinary\game\init\BasicBuildGameInitializerFactory::$NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY;
        $this->touchButtonsPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->touchPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->cheatProcessor = \org\allbinary\game\input\NoPlayerGameInput::getInstance_0();
        $this->gameInputProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->endGameProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->realEndGameProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->startIntermissionProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->realStartIntermissionProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->endGamePaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->endGameStatePaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->nonBotPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->intermissionPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->startIntermissionPaintable = \org\allbinary\graphics\paint\NullInitUpdatePaintable::getInstance_0();
        $this->mainStateProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->processGameProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->mainMenuInputProcessor = \org\allbinary\game\displayable\canvas\NoMenuInputProcessor::getInstance_0();
        $this->popupMenuInputProcessor = \org\allbinary\game\displayable\canvas\NoMenuInputProcessor::getInstance_0();
        $this->menuInputProcessor = \org\allbinary\game\displayable\canvas\NoMenuInputProcessor::getInstance_0();
        $this->menuForm = \org\allbinary\graphics\form\ScrollSelectionForm::getNullScrollSelectionForm_0();
        $this->formPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->openMenuPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->menuPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        $this->currentTouchInputFactory = \org\allbinary\input\motion\button\NoButtonsTouchInputFactory::getInstance_0();
        $this->colorFillPaintable = \org\allbinary\game\paint\ColorFillPaintableFactory::getInstance_0()->getInstance_2($this->basicColorFactory->BLACK, true);
        $this->baseGameStatistics = \org\allbinary\canvas\GameStatisticsFactory::getInstance_0();
        $this->primaryPlayerQueue = \org\allbinary\media\audio\PrimaryPlayerQueueFactory::getInstance_0();
        $this->secondaryPlayerQueue = \org\allbinary\media\audio\SecondaryPlayerQueueFactory::getInstance_0();
        $this->BUILD_GAME = 'buildGame';
        $this->gameTypeFactory = \org\allbinary\game\GameTypeFactory::getInstance_0();
        $this->screenCapture = \org\allbinary\graphics\ScreenCaptureFactory::getInstance_0();
        $this->basicMotionGesturesHandler = \org\allbinary\input\motion\gesture\observer\BasicMotionGesturesHandler::getInstance_0();
        $this->gameKeyEventHandler = \org\allbinary\game\input\event\GameKeyEventHandler::getInstance_0();
        $this->progressPaintable = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getLazyInstance_0();
        $this->gameCanvasStartListener = \org\allbinary\game\displayable\canvas\NullDemoPaintable::$NULL_DEMO_PAINTABLE;
        $this->rawGameInputProcessor = (new \org\allbinary\game\displayable\canvas\GameCanvasInputProcessor())->jinit_GameCanvasInputProcessor_1($this);
        $this->rawInputProcessor = (new \org\allbinary\game\displayable\canvas\FormInputProcessor())->jinit_FormInputProcessor_1($this);
        $this->inputProcessor = $this->getRawGameInputProcessor_0();
        $this->YIELD_SLEEP = 100;
        return $this;
    }
    public function jinit_AllBinaryGameCanvas_5(dynamic $commandListener, dynamic $gameLayerManager, dynamic $highScoresFactoryInterface, dynamic $gameInitializationInterfaceFactoryInterface, bool $buffered): this {
        $this->jinit_RunnableCanvas_3($commandListener, \org\allbinary\graphics\displayable\CanvasStrings::getInstance_0()->EMPTY_CHILD_NAME_LIST, true);
        $this->initFields_AllBinaryGameCanvas();
        $this->highScoresHelper = $highScoresFactoryInterface->createHighScoresHelper_0();
        $this->gameInitializationInterfaceFactoryInterface = $gameInitializationInterfaceFactoryInterface;
        $this->init_2($gameLayerManager, $buffered);
        $this->highScoresFactoryInterface = $highScoresFactoryInterface;
        if (((\JR::same($this->gameLayerManager->getGameInfo_0()->getGameType_0(), $this->gameTypeFactory->BOT)) || (\JR::same($this->gameLayerManager->getGameInfo_0()->getGameType_0(), $this->gameTypeFactory->NONE)))) {
            $this->gameBehavior = \org\allbinary\game\displayable\canvas\DemoGameBehavior::getInstance_0();
            $this->menuBehavior = \org\allbinary\game\displayable\canvas\BaseMenuBehavior::getInstance_0();
        } else {
            $this->gameBehavior = \org\allbinary\game\displayable\canvas\BaseGameBehavior::getInstance_0();
            $this->menuBehavior = $this->getInGameMenuBehavior_0();
        }
        $this->initPopupMenu_0();
        $this->initMenu_0();
        $this->initSpecialPaint_0();
        \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler::getInstance_0()->addListenerInterface_1($this);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        try {
            $font = $graphics->getFont_0();
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonStrings->START)->append_1($this->canvasStrings->FD_WIDTH)->appendint_1(\org\allbinary\graphics\font\MyFontProcessor::defaultCharWidth_1($font))->append_1($this->canvasStrings->FD_HEIGHT)->appendint_1($font->getHeight_0())->toString_0(), $this, $this->canvasStrings->UPDATE_MEASUREMENT);
            $this->fontHeightP = $font->getHeight_0();
            $this->myFormUtil->updateMeasurement_1($graphics);
            $popupMenuRectangle = $this->myFormUtil->getPopupMenuRectangle_0();
            $basicPopupMenuPaintable = ($this->getOpenMenuPaintable_0());
            $basicPopupMenuPaintable->init_1($popupMenuRectangle);
            if ((!\JR::same($this->getPopupMenuInputProcessor_0(), \org\allbinary\game\displayable\canvas\NoMenuInputProcessor::getInstance_0()))) {
                $popupMenuInputProcessor = ($this->getPopupMenuInputProcessor_0());
                $popupMenuInputProcessor->init_1($popupMenuRectangle);
            }
            $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
        } catch (\Throwable $jxN108267) {
            $jcN108267 = \JR::caught($jxN108267);
            if (($jcN108267 is \java\lang\Exception)) {
                $e = $jcN108267;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->canvasStrings->ON_DISPLAY_CHANGE_EVENT, $e);
            } else {
                throw $jxN108267;
            }
        }
    }
    public function getInGameMenuBehavior_0(): dynamic {
        return \org\allbinary\game\displayable\canvas\InGameMenuBehavior::getInstance_0();
    }
    public function setCurrentThread_0(): void {
        if (\org\allbinary\J2MEUtil::isHTML_0()) {
            parent::setCurrentThreadFake_0();
        } else {
            parent::setCurrentThread_0();
        }
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onDisplayChangeEvent_1(dynamic $displayChangeEvent): void {
        try {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonStrings->START)->append_1(\org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0()->toString_0())->toString_0(), $this, $this->canvasStrings->UPDATE_MEASUREMENT);
            $this->myFontProcessor = $this->updateMyFontProcessor;
            $this->menuBehavior->onDisplayChangeEvent_2($this, $displayChangeEvent);
        } catch (\Throwable $jxN109377) {
            $jcN109377 = \JR::caught($jxN109377);
            if (($jcN109377 is \java\lang\Exception)) {
                $e = $jcN109377;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->canvasStrings->ON_DISPLAY_CHANGE_EVENT, $e);
            } else {
                throw $jxN109377;
            }
        }
    }
    public function updateMenuFromEvent_1(dynamic $displayChangeEvent): void {
        $formType = \org\allbinary\graphics\form\FormTypeFactory::getInstance_0()->getFormType_0();
        $rectangle = $this->formUtil->createFormRectangle_0();
        $this->menuForm->init_2($rectangle, $formType);
        if ((!\JR::same($this->currentTouchInputFactory, \org\allbinary\input\motion\button\NoButtonsTouchInputFactory::getInstance_0()))) {
            $this->touchButtonFactory->toggle_2($this->isPaused_0(), $this->currentTouchInputFactory->getList_0());
        }
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function processSleep_0(): void {
        parent::processSleep_0();
        if (\org\allbinary\media\audio\AllBinaryMediaManager::update_0()) {
            if ((!$this->primaryPlayerQueue->process_0())) {
                $this->secondaryPlayerQueue->process_0();
            }
        }
        if (($this->menuInputProcessor->processInputList_0() != -1)) {
            $this->runnableCanvasRefreshHelper->process_0();
        }
    }
    public function initPopupMenu_0(): void {
        if ((\JR::same($this->popupMenuInputProcessor, \org\allbinary\game\displayable\canvas\NoMenuInputProcessor::getInstance_0()))) {
            $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
            $popupMenuRectangle = $this->myFormUtil->getPopupMenuRectangle_0();
            if ($features->isFeature_1($this->touchFeatureFactory->TOUCH_ENABLED)) {
                $this->setOpenMenuPaintable_1((new \org\allbinary\game\displayable\canvas\BasicPopupMenuPaintable())->jinit_BasicPopupMenuPaintable_3($popupMenuRectangle, $this->gameLayerManager->getBackgroundBasicColor_0(), $this->gameLayerManager->getForegroundBasicColor_0()));
                $this->setPopupMenuInputProcessor_1((new \org\allbinary\game\displayable\canvas\PopupMenuInputProcessor())->jinit_PopupMenuInputProcessor_4((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), -1, $this, $popupMenuRectangle));
            }
        } else {
        }
    }
    public function initMenu_0(): void {
        try {
            $this->menuBehavior->initMenu_1($this);
        } catch (\Throwable $jxN110736) {
            $jcN110736 = \JR::caught($jxN110736);
            if (($jcN110736 is \java\lang\Exception)) {
                $e = $jcN110736;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'initMenu', $e);
            } else {
                throw $jxN110736;
            }
        }
    }
    public function initMenu2_0(): void {
        $this->closeMenu_0();
        $formType = \org\allbinary\graphics\form\FormTypeFactory::getInstance_0()->getFormType_0();
        $gameLimitedCommandTextItemArrayFactory = \org\allbinary\game\displayable\canvas\GameLimitedCommandTextItemArrayFactory::getInstance_0();
        $commandTextItemArrayFactory = $gameLimitedCommandTextItemArrayFactory->getCommandTextItemArrayFactory_0();
        $items = $commandTextItemArrayFactory->getInstance_3($this->getCommandStack_0(), $this->gameLayerManager->getBackgroundBasicColor_0(), $this->gameLayerManager->getForegroundBasicColor_0());
        $rectangle = $this->formUtil->createFormRectangle_0();
        $this->setMenuForm_1(\org\allbinary\graphics\form\CommandCurrentSelectionFormFactory::getInstance_8(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, $items, $rectangle, $formType, 25, false, $this->gameLayerManager->getBackgroundBasicColor_0(), $this->gameLayerManager->getForegroundBasicColor_0()));
        $scrollSelectionForm = $this->getMenuForm_0();
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        if ($features->isFeature_1($this->touchFeatureFactory->TOUCH_ENABLED)) {
            $this->mainMenuInputProcessor = (new \org\allbinary\game\displayable\canvas\PopupCommandFormInputProcessor())->jinit_PopupCommandFormInputProcessor_5((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), -1, $this, $scrollSelectionForm, $this->getPopupMenuInputProcessor_0());
        } else {
        }
        $this->setMenuInputProcessor_1($this->getPopupMenuInputProcessor_0());
        if ((!\JR::same($scrollSelectionForm, \org\allbinary\graphics\form\ScrollSelectionFormNoneFactory::getInstance_0()))) {
            $this->setFormPaintable_1((new \org\allbinary\graphics\form\FormPaintable())->jinit_FormPaintable_1($scrollSelectionForm));
        } else {
        }
        $this->closeMenu_0();
    }
    public function updateMenu_0(): void {
        try {
            $this->menuBehavior->updateMenu_1($this);
        } catch (\Throwable $jxN111779) {
            $jcN111779 = \JR::caught($jxN111779);
            if (($jcN111779 is \java\lang\Exception)) {
                $e = $jcN111779;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'initMenu', $e);
            } else {
                throw $jxN111779;
            }
        }
    }
    public function updateMenu2_0(): void {
        $scrollSelectionForm = $this->getMenuForm_0();
        $scrollSelectionForm->deleteAll_0();
        $gameLimitedCommandTextItemArrayFactory = \org\allbinary\game\displayable\canvas\GameLimitedCommandTextItemArrayFactory::getInstance_0();
        $commandTextItemArrayFactory = $gameLimitedCommandTextItemArrayFactory->getCommandTextItemArrayFactory_0();
        $items = $commandTextItemArrayFactory->getInstance_3($this->getCommandStack_0(), $this->gameLayerManager->getBackgroundBasicColor_0(), $this->gameLayerManager->getForegroundBasicColor_0());
        $size = \JR::alen($items);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $scrollSelectionForm->append_1($items->a[$index]);
        }
        $formType = \org\allbinary\graphics\form\FormTypeFactory::getInstance_0()->getFormType_0();
        $rectangle = $this->formUtil->createFormRectangle_0();
        $scrollSelectionForm->init_2($rectangle, $formType);
    }
    public function pause_0(): void {
        $this->gameBehavior->pause_1($this);
        $this->closeMenu_0();
        parent::pause_0();
        $this->touchButtonFactory->toggle_2($this->isPaused_0(), \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0());
        $this->tsUtil->gc_0();
    }
    public function unPause_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->gameStrings->UNPAUSE);
        $this->closeMenu_0();
        $this->tsUtil->gc_0();
        parent::unPause_0();
        $this->touchButtonFactory->toggle_2($this->isPaused_0(), \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0());
        $this->gameBehavior->unPause_1($this);
    }
    public function isPausable_0(): bool {
        if ((\JR::same(\org\allbinary\graphics\opengles\CurrentDisplayableFactory::getInstance_0()->getUsedRunnable_0(), \org\allbinary\game\displayable\canvas\NullWaitGameRunnable::getInstance_0()))) {
            return true;
        } else {
            return false;
        }
    }
    public function popupMenu_0(): void {
        $this->menuBehavior->popupMenu_1($this);
    }
    public function popupMenu2_0(): void {
        $this->primaryPlayerQueue->add_1(\org\allbinary\media\audio\SelectSound::getInstance_0());
        $this->setMenuPaintable_1($this->getFormPaintable_0());
        $this->setMenuInputProcessor_1($this->mainMenuInputProcessor);
        $this->basicMotionGesturesHandler->addListenerInterface_1($this->mainMenuInputProcessor);
        $this->gameKeyEventHandler->addListener_1($this->mainMenuInputProcessor);
    }
    public function toggleMenu_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->gameStrings->TOGGLE_MENU);
        if (($this->getMenuPaintable_0() === $this->getOpenMenuPaintable_0())) {
            $this->pause_0();
            $this->updateMenu_0();
            $this->popupMenu_0();
        } else if (($this->getMenuPaintable_0() === $this->getFormPaintable_0())) {
            $this->primaryPlayerQueue->add_1(\org\allbinary\media\audio\SelectSound::getInstance_0());
            $this->unPause_0();
        }
    }
    public function closeMenu_0(): void {
        $this->menuBehavior->closeMenu_1($this);
    }
    public function closeMenu2_0(): void {
        $this->setMenuPaintable_1($this->getOpenMenuPaintable_0());
        $this->basicMotionGesturesHandler->removeListener_1($this->mainMenuInputProcessor);
        $this->gameKeyEventHandler->removeListener_1($this->mainMenuInputProcessor);
        $this->setMenuInputProcessor_1($this->getPopupMenuInputProcessor_0());
    }
    public function open_0(): void {
        $this->basicMotionGesturesHandler->addListenerInterface_1($this->menuInputProcessor);
        $this->gameKeyEventHandler->addListener_1($this->menuInputProcessor);
    }
    public function close_0(): void {
        $this->basicMotionGesturesHandler->removeListener_1($this->menuInputProcessor);
        $this->gameKeyEventHandler->removeListener_1($this->menuInputProcessor);
        $this->primaryPlayerQueue->clear_0();
        $this->secondaryPlayerQueue->clear_0();
    }
    public function processorInit_0(): void {
        $this->setMainStateProcessor_1(\org\allbinary\canvas\Processor::getInstance_0());
        $this->setProcessGameProcessorInit_0();
    }
    public function setProcessGameProcessorInit_0(): void {
        $this->setProcessGameProcessor_1((new \org\allbinary\game\displayable\canvas\GameProcessor())->jinit_GameProcessor_1($this));
    }
    public function initSpecialPaint_0(): void {
        $this->menuBehavior->initSpecialPaint_1($this);
    }
    public function init_2(dynamic $gameLayerManager, bool $buffered): void {
        $this->gameStateTimeHelper->setStartTimeTNT_0();
        $this->setHighScoreSubmitted_1(false);
        $this->setLayerManager_1($gameLayerManager);
        if ((!$buffered)) {
            $BUFF_MESSAGE = 'XXX Not Buffering Causes Concurrency Issues XXX';
            $this->logUtil->putF_3($BUFF_MESSAGE, $this, $this->commonStrings->CONSTRUCTOR);
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Buffering is disabled'));
        }
        $this->setGameInputProcessor_1(\org\allbinary\canvas\Processor::getInstance_0());
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        if ($features->isFeature_1(\org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0()->CHEATING)) {
            $this->isCheating = true;
            $this->cheatProcessor = (new \org\allbinary\game\displayable\canvas\CheatGameInputProcessor())->jinit_CheatGameInputProcessor_1($this);
            $this->gameKeyEventHandler->addListener_1($this->cheatProcessor);
        } else {
            $this->isCheating = false;
            $this->cheatProcessor = \org\allbinary\game\input\NoPlayerGameInput::getInstance_0();
        }
        $this->realEndGameProcessor = (new \org\allbinary\game\displayable\canvas\EndGameProcessor())->jinit_EndGameProcessor_1($this);
        $this->setEndGameProcessor_1(\org\allbinary\canvas\Processor::getInstance_0());
        $this->realStartIntermissionProcessor = (new \org\allbinary\game\displayable\canvas\StartIntermissionProcessor())->jinit_StartIntermissionProcessor_1($this);
        $this->startIntermissionProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->setEndGameStatePaintable_1((new \org\allbinary\game\displayable\canvas\EndGamePaintable())->jinit_EndGamePaintable_1($this));
        $this->setEndGamePaintable_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
        $this->setIntermissionPaintable_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
        $this->getStartIntermissionInterface_0()->setListener_1($this);
    }
    public function notifyIntermission_1(bool $enable): void {
        if ($enable) {
            $this->startIntermissionProcessor = $this->realStartIntermissionProcessor;
        } else {
            $this->startIntermissionProcessor = \org\allbinary\canvas\Processor::getInstance_0();
        }
        if ($enable) {
            $this->setIntermissionPaintable_1($this->getStartIntermissionPaintable_0());
        } else {
            $this->setIntermissionPaintable_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
        }
    }
    public function mediaInit_0(): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2($this->commonStrings->NOT_IMPLEMENTED, $this);
    }
    public function initConfigurable_1(dynamic $abeClientInformation): void {
        $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        $progressCanvas->addNormalPortion_2(50, 'Setting Configurables');
        \org\allbinary\game\init\GameInitializationUtil::getInstance_0()->initGame_3($abeClientInformation, $this, $this->gameInitializationInterfaceFactoryInterface);
        $gameFeatureFactory = \org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0();
        $changedGameFeatureListener = \org\allbinary\game\configuration\event\ChangedGameFeatureListener::getInstance_0();
        if ($changedGameFeatureListener->isChangedFeature_1($gameFeatureFactory->SOUND)) {
            $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Sound Changing To: ')->appendboolean_1($features->isFeature_1($gameFeatureFactory->SOUND))->toString_0(), $this, 'initConfigurable');
            $this->mediaInit_0();
            $changedGameFeatureListener->remove_1($gameFeatureFactory->SOUND);
        }
        $sensorFeatureFactory = \org\allbinary\game\configuration\feature\SensorFeatureFactory::getInstance_0();
        if ((($changedGameFeatureListener->isChangedFeature_1($sensorFeatureFactory->ORIENTATION_SENSORS) || $changedGameFeatureListener->isChangedFeature_1($sensorFeatureFactory->NO_ORIENTATION)) || $changedGameFeatureListener->isChangedFeature_1($sensorFeatureFactory->SIMULATED_ORIENTATION_SENSORS))) {
            $changedGameFeatureListener->remove_1($sensorFeatureFactory->NO_ORIENTATION);
            $changedGameFeatureListener->remove_1($sensorFeatureFactory->ORIENTATION_SENSORS);
            $changedGameFeatureListener->remove_1($sensorFeatureFactory->SIMULATED_ORIENTATION_SENSORS);
        }
        $resourceLoadingLevelFactory = \org\allbinary\game\resource\ResourceLoadingLevelFactory::getInstance_0();
        $this->loadResourceLoadingLevel_1($resourceLoadingLevelFactory->LOAD_GAME);
    }
    public function initApp_1(dynamic $abeClientInformation): void {
        $this->initConfigurable_1($abeClientInformation);
        $this->processorInit_0();
        $this->sensorGameUpdateProcessor->process_1($this->gameLayerManager);
        $this->sensorGameUpdateProcessor->sendNotifications_1($this->gameLayerManager);
        $this->initTouch_0();
    }
    public function initTouch_0(): void {
        $gameInitializedEvent = \org\allbinary\game\init\GameInitializationUtil::getInstance_0()->EVENT;
        $resourceLoadingLevelFactory = \org\allbinary\game\resource\ResourceLoadingLevelFactory::getInstance_0();
        $gameInitializedEvent->setResourceLoadingLevel_1($resourceLoadingLevelFactory->LOAD_TOUCH);
        \org\allbinary\game\configuration\event\GameInitializedEventHandler::getInstance_0()->fireEvent_1($gameInitializedEvent);
        $this->touchButtonFactory->defaultList_0();
        $this->updateTouch_0();
        $this->postInitTouch_0();
    }
    public function updateCurrentTouchInputFactory_1(dynamic $nextTouchInput): void {
        if (($nextTouchInput !== $this->currentTouchInputFactory)) {
            $this->currentTouchInputFactory = $nextTouchInput;
            \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->currentTouchInputFactory->toString_0(), $this, $this->gameInputStrings->UDPATE_CURRENT_TOUCH_INPUT_FACTORY);
            $this->touchButtonFactory->toggle_2($this->isPaused_0(), $this->currentTouchInputFactory->getList_0());
        }
    }
    public function updateTouch_0(): void {
        $this->gameBehavior->updateTouch_1($this);
    }
    public function updateTouch2_0(): void {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        if ($features->isFeature_1($this->touchFeatureFactory->AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            if ((\JR::i32($this->gameLayerManager->getGameInfo_0()->getCurrentLevel_0() - $this->getStartLevel_0()) == 1)) {
                $this->setTouchPaintableP_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
            }
        }
    }
    public function postInitTouch_0(): void {
        $this->setTouchButtonsPaintable_1(\org\allbinary\input\motion\button\TouchButtonsPaintableFactory::getInstance_1($this->gameLayerManager->getForegroundBasicColor_0()));
        $this->updateScreenButtonPaintable_0();
    }
    public function initCommands_1(dynamic $cmdListener): void {
        $this->removeAllCommands_0();
        $this->addCommands_0();
        $this->setCommandListener_1($cmdListener);
    }
    public function addCommands_0(): void {
        $gameCommandsFactory = \org\allbinary\game\commands\GameCommandsFactory::getInstance_0();
        $myCommandsFactory = \org\allbinary\graphics\displayable\command\MyCommandsFactory::getInstance_0();
        if ((!\JR::same(\org\allbinary\debug\DebugFactory::getInstance_0(), \org\allbinary\debug\NoDebug::getInstance_0()))) {
            $this->addCommand_1($gameCommandsFactory->START_TRACE);
        }
        $this->addCommand_1($gameCommandsFactory->RESTART_COMMAND);
        $this->addCommand_1($myCommandsFactory->PAUSE_COMMAND);
        $this->addCommand_1($gameCommandsFactory->QUIT_COMMAND);
        $isOverScan = \org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0()->isOverScan_0();
        if (\org\allbinary\J2MEUtil::isHTML_0()) {
        } else if (\org\allbinary\game\layer\SWTUtil::$isSWT) {
        } else if ((!$isOverScan)) {
            if ((\org\allbinary\input\motion\button\TouchScreenFactory::getInstance_0()->isTouch_0() && (new \org\allbinary\game\configuration\InGameFeatures())->jinit_InGameFeatures_0()->isAny_0())) {
                $this->addCommand_1(\org\allbinary\game\configuration\InGameOptionsForm::$DISPLAY);
            }
            $this->addCommand_1($gameCommandsFactory->SAVE);
            $this->addCommand_1($gameCommandsFactory->DISPLAY_LOAD_FORM);
        }
    }
    public function itemStateChanged_1(dynamic $item): void {
        try {
            $itemLabel = $item->getLabel_0();
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonLabels->ITEM_LABEL)->append_1($itemLabel)->toString_0(), $this, 'itemStateChanged');
            if (($item is \javax\microedition\lcdui\ChoiceGroup)) {
                $gameFeatureUtil = \org\allbinary\game\configuration\feature\GameFeatureUtil::getInstance_0();
                if ($gameFeatureUtil->isExclusive_1($itemLabel)) {
                    $gameFeatureUtil->updateExclusiveForChoiceGroup_1($item);
                } else {
                    $gameFeatureUtil->updateMultiple_1($item);
                }
            }
            $this->sensorGameUpdateProcessor->process_1($this->gameLayerManager);
            $this->updateTouch_0();
            $this->updateScreenButtonPaintable_0();
            $this->sensorGameUpdateProcessor->sendNotifications_1($this->gameLayerManager);
        } catch (\Throwable $jxN118419) {
            $jcN118419 = \JR::caught($jxN118419);
            if (($jcN118419 is \java\lang\Exception)) {
                $e = $jcN118419;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'itemStateChanged', $e);
            } else {
                throw $jxN118419;
            }
        }
    }
    public function updateScreenButtonPaintable_0(): void {
        $this->gameBehavior->updateScreenButtonPaintable_1($this);
    }
    public function updateScreenButtonPaintable2_0(): void {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        if ($features->isFeature_1($this->touchFeatureFactory->AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            $this->setTouchPaintableP_1($this->getTouchButtonsPaintable_0());
            $this->setStartLevel_1($this->gameLayerManager->getGameInfo_0()->getCurrentLevel_0());
        } else if ($features->isFeature_1($this->touchFeatureFactory->SHOW_SCREEN_BUTTONS)) {
            $this->setTouchPaintableP_1($this->getTouchButtonsPaintable_0());
        } else if ($features->isFeature_1($this->touchFeatureFactory->HIDE_SCREEN_BUTTONS)) {
            $this->setTouchPaintableP_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
        } else {
            $this->setTouchPaintableP_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
        }
    }
    public function getLayerManager_0(): dynamic {
        return $this->gameLayerManager;
    }
    public function setLayerManager_1(dynamic $layerManager): void {
        $this->gameLayerManager = $layerManager;
    }
    public function isGameOver_0(): bool {
        return $this->gameOver;
    }
    public function setGameOver_1(bool $gameOver): void {
        $this->gameOver = $gameOver;
    }
    public function processGameOver_0(): void {
        \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->commonStrings->START, $this, $this->gameStrings->SET_GAME_OVER);
        $this->setGameOver_1(true);
        $this->removePauseCommand_0();
        $this->setGameState_1($this->gameStateFactory->SHOW_END_RESULT_GAME_STATE);
        $this->setEndGamePaintable_1($this->getEndGameStatePaintable_0());
    }
    public function isHighScoreSubmitted_0(): bool {
        return $this->highScoreSubmitted;
    }
    public function setHighScoreSubmitted_1(bool $highScoreSubmitted): void {
        $this->highScoreSubmitted = $highScoreSubmitted;
        if ($highScoreSubmitted) {
            $this->highScoresHelper->setSelectedHighScores_1(\org\allbinary\game\score\NullHighScoresSingletonFactory::getInstance_0());
        }
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('isHighScoreSubmitted: ')->appendboolean_1($highScoreSubmitted)->toString_0(), $this, 'setHighScoreSubmitted');
    }
    public function getGameState_0(): dynamic {
        return $this->gameState;
    }
    public function setGameState_1(dynamic $gameState): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->gameStrings->GAME_STATE)->append_1(\JV::toString_1($this->stringUtil, $gameState))->toString_0(), $this, $this->gameStrings->SET_GAME_STATE);
        $this->gameState = $gameState;
        $this->gameStateTimeHelper->setStartTimeTNT_0();
        $this->updateEndGameProcessor_0();
        $this->updateGameKeyEventProcessor_0();
        $this->gameBehavior->setGameState_1($this);
    }
    public function updateGameState_0(): void {
        $gameAdState = $this->gameAdStateFactory->getCurrentInstance_0();
        $gameAdState->processAdState_2($this->gameState, $this->gameLayerManager->getGameInfo_0()->getGameType_0());
        if ((!\JR::same($this->gameState, $this->gameStateFactory->PLAYING_GAME_STATE))) {
            $gameAdState->processPageAdState_0();
        }
    }
    public function updateGameKeyEventProcessor_0(): void {
        if (((!\JR::same($this->getGameState_0(), $this->gameStateFactory->PLAYING_GAME_STATE)) || $this->isCheating)) {
        } else {
        }
    }
    public function removeAllGameKeyInputListenersOnBuild_0(): void {
        $this->removeAllGameKeyInputListeners_0();
    }
    public function removeAllGameKeyInputListeners_0(): void {
        $this->gameBehavior->removeAllGameKeyInputListeners_1($this);
    }
    public function removeAllGameKeyInputListeners2_0(): void {
        $this->logUtil->putF_3('Remove PlayerInput Listeners', $this, 'removeAllGameKeyInputListeners');
        $index = \JR::i32($this->localPlayerGameInputList->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $playerGameInput = $this->localPlayerGameInputList->get_1($index);
            $this->removeKeyInputListener_1($playerGameInput);
            $playerGameInput->removeNonAIInputGameKeyEvents_0();
        }
    }
    public function removeKeyInputListener_1(dynamic $playerGameInput): void {
        $this->gameKeyEventHandler->removeListener_1($playerGameInput);
    }
    public function updateEndGameProcessor_0(): void {
        $this->gameBehavior->updateEndGameProcessor_1($this);
    }
    public function updateEndGameProcessor2_0(): void {
        if (((\JR::same($this->getGameState_0(), $this->gameStateFactory->SHOW_END_RESULT_GAME_STATE)) || (\JR::same($this->getGameState_0(), $this->gameStateFactory->SHOW_HIGH_SCORE_GAME_STATE)))) {
            $this->setEndGameProcessor_1($this->realEndGameProcessor);
        } else {
            $this->setEndGameProcessor_1(\org\allbinary\canvas\Processor::getInstance_0());
        }
    }
    public function buildGameInit_1(bool $isPortion): void {
    }
    public function cleanupGame_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CLEANUP);
        $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        $progressCanvas->addNormalPortion_2(10, 'Cleaning Up');
        $this->primaryPlayerQueue->clear_0();
        $this->secondaryPlayerQueue->clear_0();
        \org\allbinary\game\displayable\GameLevelDisplayChangeEventListenersFactory::getInstance_0()->clear_0();
    }
    public function loadResourceLoadingLevel_1(dynamic $resourceLoadingLevel): void {
        $gameInitializedEvent = \org\allbinary\game\init\GameInitializationUtil::getInstance_0()->EVENT;
        $gameInitializedEvent->setResourceLoadingLevel_1($resourceLoadingLevel);
        \org\allbinary\game\configuration\event\GameInitializedEventHandler::getInstance_0()->fireEvent_1($gameInitializedEvent);
    }
    public function loadResources_1(int $level): void {
        $gameInitializedEvent = \org\allbinary\game\init\GameInitializationUtil::getInstance_0()->EVENT;
        $gameInitializedEvent->setLevel_1($level);
        \org\allbinary\game\configuration\event\GameInitializedEventHandler::getInstance_0()->fireEvent_1($gameInitializedEvent);
    }
    public function updateColor_0(): void {
    }
    public function buildGame_1(int $portion): void {
        $this->screenCapture->endRecording_0();
        $this->screenCapture->startRecording_0();
        $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $progressCanvas->addNormalPortion_2($portion, 'Generic Build');
        $this->removeAllGameKeyInputListenersOnBuild_0();
        $this->updateTouch_0();
        $progressCanvas->addNormalPortion_2($portion, 'High Scores');
        $this->highScoresFactoryInterface->fetchHighScores_2($this->gameLayerManager->getGameInfo_0(), $this->highScoresHelper);
        $this->setHighScoresPaintable_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
        $progressCanvas->addNormalPortion_2($portion, 'Finishing.');
        $this->getEndGameInfoP_0()->update_2($this->getLayerManager_0()->getGameInfo_0(), $this);
        $this->isSingleKeyRepeatableProcessing = $features->isFeature_1(\org\allbinary\game\configuration\feature\InputFeatureFactory::getInstance_0()->SINGLE_KEY_REPEAT_PRESS);
        $this->setGameOver_1(false);
        $progressCanvas->addNormalPortion_2($portion, 'Finishing..');
        $this->updateColor_0();
        $this->getStartIntermissionPaintable_0()->update_0();
        if ((!$this->isRunningInAnotherThread_0())) {
            return;
        }
        $progressCanvas->addNormalPortion_2($portion, 'Finishing...');
        if (($this->isMainCanvas_0() || (!$this->isInitialized_0()))) {
            if ($features->isFeature_1(\org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0()->LOAD_ONDEMAND)) {
                if (($this->getCustomCommandListener_0() !== null)) {
                    $progressCanvas->end_0();
                }
            } else {
                $progressCanvas->end_0();
            }
            $this->setInitialized_1(true);
        }
        if ((\JR::same($this->getCustomCommandListener_0(), \javax\microedition\lcdui\NullCommandListener::$NULL_COMMAND_LISTENER))) {
            $this->logUtil->putF_3('Show Game Paintable in DemoCanvas Thread', $this, $this->BUILD_GAME);
            $this->gameCanvasStartListener->showGamePaintable_0();
        } else {
            $this->logUtil->putF_3('No GameCanvasStartListener', $this, $this->BUILD_GAME);
        }
        $this->colorFillPaintable->setBasicColorP_1($this->gameLayerManager->getBackgroundBasicColor_0());
        $this->gameBehavior->buildGame_1($this);
    }
    public function buildGame2_0(): void {
        \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->gameInputStrings->ENABLE_PLAYER_GAME_INPUTS)->appendint_1($this->localPlayerGameInputList->size_0())->toString_0(), $this, $this->BUILD_GAME);
        $playerGameInput = \JR::nul();
        $index = \JR::i32($this->localPlayerGameInputList->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $playerGameInput = $this->localPlayerGameInputList->get_1($index);
            \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->gameInputStrings->ENABLE_PLAYER_GAME_INPUT)->append_1($playerGameInput->toString_0())->toString_0(), $this, $this->BUILD_GAME);
            $playerGameInput->removeNonAIInputGameKeyEvents_0();
            $this->addKeyInputListener_1($playerGameInput);
        }
    }
    public function addKeyInputListener_1(dynamic $playerGameInput): void {
        \org\allbinary\game\input\event\GameKeyEventHandler::getInstance_0()->addListenerForPlayer_2($playerGameInput, $playerGameInput->getPlayerInputId_0());
    }
    public function setGameCanvasStartListener_1(dynamic $gameCanvasStartListener): void {
        $this->gameCanvasStartListener = $gameCanvasStartListener;
    }
    public function loadState_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->LOAD);
        $hashtable = $this->getLoadStateHashtable_0();
        if ((($hashtable !== null) && ($hashtable->size_0() > 0))) {
            $levelAsString = $hashtable->get_1(\org\allbinary\game\GameInfo::$LEVEL_NAME);
            $level = \JV::intValue_0(\java\lang\Integer::valueOf_1($levelAsString));
            $gameInfo = $this->gameLayerManager->getGameInfo_0();
            $gameInfo->setCurrentLevel_1($level);
        }
    }
    public function getLoadStateHashtable_0(): dynamic {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonLabels->START_LABEL)->append_1(\JV::toString_1($this->stringUtil, $this->hashtable))->toString_0(), $this, 'getLoadStateHashtable');
        return $this->hashtable;
    }
    public function setLoadStateHashtable_1(dynamic $hashtable): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonLabels->START_LABEL)->append_1(\JV::toString_1($this->stringUtil, $hashtable))->toString_0(), $this, 'setLoadStateHashtable');
        $this->hashtable = $hashtable;
    }
    public function getCurrentStateHashtable_0(): dynamic {
        $hashtable = $this->stdUtil->createHashtable_0();
        $level = $this->gameLayerManager->getGameInfo_0()->getCurrentLevel_0();
        $hashtable->put_2(\JS::toString_0(\org\allbinary\game\GameInfo::$LEVEL_NAME), \java\lang\Integer::toString_1($level));
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('End: ')->append_1(\JV::toString_1($this->stringUtil, $hashtable))->toString_0(), $this, 'getCurrentStateHashtable');
        return $hashtable;
    }
    public function paintGameOver_1(dynamic $graphics): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2($this->commonStrings->NOT_IMPLEMENTED, $this);
    }
    public function draw_1_Graphics(dynamic $graphics): void {
        $this->colorFillPaintable->paint_1($graphics);
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->gameLayerManager->getForegroundBasicColor_0());
        $this->gameSpecificPaintable->paint_1($graphics);
    }
    public function clear_1(dynamic $graphics): void {
        $this->colorFillPaintable->paint_1($graphics);
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $this->baseGameStatistics->nextRefresh_0();
        $this->draw_1($graphics);
        $this->menuPaintable->paint_1($graphics);
        $this->progressPaintable->paint_1($graphics);
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
    public function processEndLevelIntermissionGameState_0(): void {
    }
    public function nonBotPaint_1(dynamic $graphics): void {
        $this->endGamePaintable->paint_1($graphics);
        $this->intermissionPaintable->paint_1($graphics);
        $this->paintIntermission_1($graphics);
        $this->touchPaintable->paint_1($graphics);
    }
    public function paintIntermission_1(dynamic $graphics): void {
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
        $this->inputProcessor->keyPressedByDevice_2($keyCode, $deviceId);
    }
    public function keyRepeatedByDevice_2(int $keyCode, int $deviceId): void {
        if ($this->isSingleKeyRepeatableProcessing) {
            $this->inputProcessor->keyPressedByDevice_2($keyCode, $deviceId);
        }
    }
    public function keyReleasedByDevice_2(int $keyCode, int $deviceId): void {
        $this->inputProcessor->keyReleasedByDevice_3($this, $keyCode, $deviceId);
    }
    public function handleRawKey_3(int $keyCode, int $deviceId, bool $repeated): void {
    }
    public function endProgress_1(bool $isProgress): int {
        $portion = 30;
        if (($isProgress && $this->isMainCanvas_0())) {
            $myCommandsFactory = \org\allbinary\graphics\displayable\command\MyCommandsFactory::getInstance_0();
            $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
            $progressCanvas->start_0();
            $this->getCustomCommandListener_0()->commandAction_2($myCommandsFactory->SET_DISPLAYABLE, $progressCanvas);
            $portion = 4;
        }
        return $portion;
    }
    public function processPlayingGame_0(): void {
        $this->cheatProcessor->update_0();
        $this->sensorGameUpdateProcessor->getInputSensor_0()->update_0();
        $this->gameInputProcessor->process_0();
        $this->gameLayerManager->process_0();
        $this->startIntermissionProcessor->process_0();
    }
    public function threadInit_0(): void {
    }
    public function processGame_0(): void {
        parent::process_0();
        if (\org\allbinary\media\audio\AllBinaryMediaManager::update_0()) {
            if ((!$this->primaryPlayerQueue->process_0())) {
                $this->secondaryPlayerQueue->process_0();
            }
        }
        $this->mainStateProcessor->process_0();
        $this->menuInputProcessor->processInputList_0();
        $this->endGameProcessor->process_0();
        $this->baseGameStatistics->nextFrame_0();
    }
    public function notifyDonePainting_0(): void {
        {
            $this->threadObjectUtil->notifyObject_1($this);
        }
    }
    public function shouldWait_0(): void {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        if (\org\allbinary\AndroidUtil::isAndroid_0()) {
        } else if ($features->isFeature_1($this->openGLFeatureFactory->OPENGL_2D)) {
        } else {
            if ($features->isDefault_1($this->openGLFeatureFactory->OPENGL)) {
                $openGLImageSpecificFactory = \org\allbinary\image\opengles\OpenGLImageSpecificFactory::getInstance_0();
                while ($openGLImageSpecificFactory->updating) {
                    \java\lang\Thread::sleep_1($this->YIELD_SLEEP);
                }
            }
        }
    }
    public function run_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START_RUNNABLE, $this, $this->commonStrings->RUN);
            $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
            $progressCanvas->addNormalPortion_2(50, 'Game Thread');
            $this->setCurrentThread_0();
            $this->setRunning_1(true);
            if ((\JR::same($this->getCustomCommandListener_0(), \javax\microedition\lcdui\NullCommandListener::$NULL_COMMAND_LISTENER))) {
                \java\lang\Thread::sleep_1($this->YIELD_SLEEP);
            }
            $this->shouldWait_0();
            $this->threadInit_0();
            if ((\JR::same($this->getCustomCommandListener_0(), \javax\microedition\lcdui\NullCommandListener::$NULL_COMMAND_LISTENER))) {
                \java\lang\Thread::sleep_1($this->YIELD_SLEEP);
            }
            $this->open_0();
            $gameAdState = $this->gameAdStateFactory->getCurrentInstance_0();
            $gameAdState->init_0();
            $gameAdState->setGameIsReady_1(true);
            $this->gameBehavior->run_1($this);
            $this->logUtil->putF_3($this->commonStrings->END_RUNNABLE, $this, $this->commonStrings->RUN);
        } catch (\Throwable $jxN128556) {
            $jcN128556 = \JR::caught($jxN128556);
            if (($jcN128556 is \java\lang\Exception)) {
                $e = $jcN128556;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN128556;
            }
        }
    }
    public function run2_0(): void {
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        if (($features->isDefault_1($this->openGLFeatureFactory->OPENGL_AS_GAME_THREAD) || \org\allbinary\J2MEUtil::isHTML_0())) {
            if ($features->isDefault_1($this->openGLFeatureFactory->OPENGL_AS_GAME_THREAD)) {
                $this->logUtil->putF_3($this->openGLFeatureFactory->OPENGL_AS_GAME_THREAD->getName_0(), $this, $this->commonStrings->RUN);
            }
            if (\org\allbinary\J2MEUtil::isHTML_0()) {
                $this->logUtil->putF_3(\org\allbinary\graphics\GraphicsStrings::getInstance_0()->HTML, $this, $this->commonStrings->RUN);
            }
            $currentDisplayableFactory = \org\allbinary\graphics\opengles\CurrentDisplayableFactory::getInstance_0();
            $currentDisplayableFactory->setRunnable_1($this->gameRunnable);
            $currentDisplayableFactory->setDisplayable_1($this);
            \org\allbinary\graphics\opengles\OpenGLThreadUtil::getInstance_0()->onResume_0();
        } else if ($features->isDefault_1($this->openGLFeatureFactory->OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) {
            $this->logUtil->putF_3($this->openGLFeatureFactory->OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS->getName_0(), $this, $this->commonStrings->RUN);
            \org\allbinary\graphics\opengles\OpenGLThreadUtil::getInstance_0()->onResume_0();
            while ($this->isRunning_0()) {
                $this->run3_0();
            }
            $this->end_0();
        } else {
            $this->logUtil->putF_3('this thread', $this, $this->commonStrings->RUN);
            while ($this->isRunning_0()) {
                $this->run3_0();
            }
            $this->end_0();
        }
    }
    public function run3_0(): void {
        $this->loopTimeHelper->setStartTime_1($this->gameTickTimeDelayHelper->setStartTime_0());
        $this->gameTickDisplayInfoSingleton->update_0();
        $this->processGame_0();
        $this->processLoopSleep_0();
    }
    public function setRunning_1(bool $running): void {
        parent::setRunning_1($running);
        try {
            $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
            if ($running) {
            } else {
                if (($features->isDefault_1($this->openGLFeatureFactory->OPENGL) || \org\allbinary\game\layer\SWTUtil::$isSWT)) {
                    if ((!\JR::same($this->gameLayerManager->getGameInfo_0()->getGameType_0(), $this->gameTypeFactory->BOT))) {
                        $currentDisplayableFactory = \org\allbinary\graphics\opengles\CurrentDisplayableFactory::getInstance_0();
                        $currentDisplayableFactory->clearRunnable_0();
                    }
                    $this->end_0();
                }
            }
        } catch (\Throwable $jxN130288) {
            $jcN130288 = \JR::caught($jxN130288);
            if (($jcN130288 is \java\lang\Exception)) {
                $e = $jcN130288;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->SET_RUNNING, $e);
            } else {
                throw $jxN130288;
            }
        }
    }
    public function end_0(): void {
        $this->screenCapture->endRecording_0();
        $this->baseGameStatistics->add_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->baseGameStatistics->toString_0())->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE)->toString_0());
        $this->baseGameStatistics->init_0();
        $this->gameKeyEventHandler->removeListener_1($this->cheatProcessor);
        $this->close_0();
        $this->removeAllGameKeyInputListeners_0();
        $this->endGameThread_0();
    }
    public function endGameThread_0(): void {
        \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler::getInstance_0()->removeListener_1($this);
        \org\allbinary\game\displayable\GameLevelDisplayChangeEventListenersFactory::getInstance_0()->clear_0();
        $gameAdState = $this->gameAdStateFactory->getCurrentInstance_0();
        $gameAdState->notPlayingAdState_0();
    }
    public function createHighScore_1(int $score): dynamic {
        $gameInfo = $this->gameLayerManager->getGameInfo_0();
        return (new \org\allbinary\game\score\HighScore())->jinit_HighScore_4(0, 'NONE', (new \org\allbinary\game\GameInfo())->jinit_GameInfo_5($gameInfo->getGameType_0(), $gameInfo->getGameMode_0(), \org\allbinary\game\PlayerTypesFactory::getInstance_0()->PLAYER_TYPE_ONE, 0, 0), $score);
    }
    public function setHighScore_5(dynamic $abeClientInformation, dynamic $name, int $score, bool $autoSubmit, bool $isLast): void {
        $this->gameBehavior->setHighScore_6($abeClientInformation, $this, $name, $score, $autoSubmit, $isLast);
    }
    public function setHighScore2_5(dynamic $abeClientInformation, dynamic $name, int $score, bool $autoSubmit, bool $isLast): void {
        $highScore = $this->createHighScore_1($score);
        $textBox = (new \org\allbinary\game\score\displayable\HighScoreTextBox())->jinit_HighScoreTextBox_9($this->highScoresFactoryInterface, $this->highScoresHelper, $abeClientInformation, $this->gameLayerManager->getGameInfo_0(), $this->getCustomCommandListener_0(), $name, $highScore, $this->gameLayerManager->getBackgroundBasicColor_0(), $this->gameLayerManager->getForegroundBasicColor_0());
        if ($isLast) {
            $this->getCustomCommandListener_0()->commandAction_2(\org\allbinary\game\commands\GameCommandsFactory::getInstance_0()->SET_MENU_DISPLAYABLE, $textBox);
        }
        if ($autoSubmit) {
            \org\allbinary\thread\SecondaryThreadPool::getInstance_0()->runTask_1((new \org\allbinary\game\displayable\canvas\SaveHighScoreRunnable())->jinit_SaveHighScoreRunnable_2($isLast, $textBox));
        }
    }
    public function getGameStateTimeHelper_0(): dynamic {
        return $this->gameStateTimeHelper;
    }
    public function setInitialized_1(bool $initialized): void {
        $this->initialized = $initialized;
    }
    public function isInitialized_0(): bool {
        return $this->initialized;
    }
    public function getSourceId_0(): int {
        return self::$id;
    }
    public function setProgressPaintable_1(dynamic $paintable): void {
        $this->progressPaintable = $paintable;
    }
    public function getStartIntermissionInterface_0(): dynamic {
        return $this->startIntermissionInterface;
    }
    public function getEndLevelIntermissionInterface_0(): dynamic {
        return $this->endLevelIntermissionInterface;
    }
    public function setTouchPaintableP_1(dynamic $paintable): void {
        $this->touchPaintable = $paintable;
    }
    public function getTouchPaintableP_0(): dynamic {
        return $this->touchPaintable;
    }
    public function setEndGamePaintable_1(dynamic $endGamePaintable): void {
        $this->endGamePaintable = $endGamePaintable;
    }
    public function getEndGamePaintable_0(): dynamic {
        return $this->endGamePaintable;
    }
    public function setIntermissionPaintable_1(dynamic $intermissionPaintable): void {
        $this->intermissionPaintable = $intermissionPaintable;
    }
    public function getIntermissionPaintable_0(): dynamic {
        return $this->intermissionPaintable;
    }
    public function getEndGameInfoP_0(): dynamic {
        return $this->endGameInfo;
    }
    public function setHighScoresPaintable_1(dynamic $highScoresPaintable): void {
        $this->highScoresPaintable = $highScoresPaintable;
    }
    public function getHighScoresPaintable_0(): dynamic {
        return $this->highScoresPaintable;
    }
    public function getRealHighScoresPaintable_0(): dynamic {
        return $this->realHighScoresPaintable;
    }
    public function clearPlayerGameInputList_0(): void {
        $playerGameInput = \JR::nul();
        $index = \JR::i32($this->localPlayerGameInputList->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $playerGameInput = $this->localPlayerGameInputList->get_1($index);
            $this->gameKeyEventHandler->removeListener_1($playerGameInput);
        }
        $this->localPlayerGameInputList->clear_0();
    }
    public function addPlayerGameInput_1(dynamic $playerGameInput): void {
        $this->localPlayerGameInputList->add_1($playerGameInput);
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
    public function getStartLevel_0(): int {
        return $this->startLevel;
    }
    public function setStartLevel_1(int $startLevel): void {
        $this->startLevel = $startLevel;
    }
    public function setTouchButtonsPaintable_1(dynamic $touchButtonsPaintable): void {
        $this->touchButtonsPaintable = $touchButtonsPaintable;
    }
    public function getTouchButtonsPaintable_0(): dynamic {
        return $this->touchButtonsPaintable;
    }
    public function setGameInputProcessor_1(dynamic $gameInputProcessor): void {
        $this->gameInputProcessor = $gameInputProcessor;
    }
    public function getGameInputProcessor_0(): dynamic {
        return $this->gameInputProcessor;
    }
    public function setEndGameProcessor_1(dynamic $endGameProcessor): void {
        $this->endGameProcessor = $endGameProcessor;
    }
    public function getEndGameProcessor_0(): dynamic {
        return $this->endGameProcessor;
    }
    public function setEndGameStatePaintable_1(dynamic $endGameStatePaintable): void {
        $this->endGameStatePaintable = $endGameStatePaintable;
    }
    public function getEndGameStatePaintable_0(): dynamic {
        return $this->endGameStatePaintable;
    }
    public function setNonBotPaintableP_1(dynamic $nonBotPaintable): void {
        $this->nonBotPaintable = $nonBotPaintable;
    }
    public function getNonBotPaintableP_0(): dynamic {
        return $this->nonBotPaintable;
    }
    public function setStartIntermissionPaintable_1(dynamic $startIntermissionPaintable): void {
        $this->startIntermissionPaintable = $startIntermissionPaintable;
    }
    public function getStartIntermissionPaintable_0(): dynamic {
        return $this->startIntermissionPaintable;
    }
    public function setMainStateProcessor_1(dynamic $mainStateProcessor): void {
        $this->mainStateProcessor = $mainStateProcessor;
    }
    public function getMainStateProcessor_0(): dynamic {
        return $this->mainStateProcessor;
    }
    public function setProcessGameProcessor_1(dynamic $processGameProcessor): void {
        $this->processGameProcessor = $processGameProcessor;
    }
    public function getProcessGameProcessor_0(): dynamic {
        return $this->processGameProcessor;
    }
    public function setOpenMenuPaintable_1(dynamic $openMenuPaintable): void {
        $this->openMenuPaintable = $openMenuPaintable;
    }
    public function getOpenMenuPaintable_0(): dynamic {
        return $this->openMenuPaintable;
    }
    public function setPopupMenuInputProcessor_1(dynamic $popupMenuInputProcessor): void {
        $this->popupMenuInputProcessor = $popupMenuInputProcessor;
    }
    public function getPopupMenuInputProcessor_0(): dynamic {
        return $this->popupMenuInputProcessor;
    }
    public function getSensorGameUpdateProcessor_0(): dynamic {
        return $this->sensorGameUpdateProcessor;
    }
    public function getRawGameInputProcessor_0(): dynamic {
        return $this->rawGameInputProcessor;
    }
    public function getRawInputProcessor_0(): dynamic {
        return $this->rawInputProcessor;
    }
    public function setInputProcessor_1(dynamic $inputProcessor): void {
        $this->inputProcessor = $inputProcessor;
    }
    public function getInputProcessor_0(): dynamic {
        return $this->inputProcessor;
    }
    public function setMenuPaintable_1(dynamic $menuPaintable): void {
        $this->menuPaintable = $menuPaintable;
    }
    public function getMenuPaintable_0(): dynamic {
        return $this->menuPaintable;
    }
    public function setFormPaintable_1(dynamic $formPaintable): void {
        $this->formPaintable = $formPaintable;
    }
    public function getFormPaintable_0(): dynamic {
        return $this->formPaintable;
    }
    public function setGameSpecificPaintableP_1(dynamic $gameSpecificPaintable): void {
        $this->gameSpecificPaintable = $gameSpecificPaintable;
    }
    public function getGameSpecificPaintableP_0(): dynamic {
        return $this->gameSpecificPaintable;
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
    public function getType_0(): int {
        return self::$TYPE;
    }
    public function getTitle_0(): dynamic {
        return parent::getTitle_0();
    }
    public function isPaused_0(): bool {
        return parent::isPaused_0();
    }
    public function draw_1_GL(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'draw_1_GL'))->invoke($this, $a1);
    }
    public function draw_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'Graphics') || $a1 === null)) {
            $this->draw_1_Graphics($a1); return;
        }
        $this->draw_1_GL($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryGameCanvas(): void {
    \org\allbinary\game\displayable\canvas\AllBinaryGameCanvas::jclinit();
}

