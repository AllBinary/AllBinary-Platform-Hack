// Generated Code Do Not Modify
namespace org\allbinary\game\combat\canvas;

class CombatGameCanvas extends \org\allbinary\game\displayable\canvas\AllBinaryGameCanvas {
    public static bool $jci_CombatGameCanvas = false;
    public static dynamic $basicLayerProcessor = null;

    public static function jclinit(): void {
        if (self::$jci_CombatGameCanvas) {
            return;
        }
        self::$jci_CombatGameCanvas = true;
        self::$basicLayerProcessor = \JR::newArray(0, null);
    }

    public function initFields_CombatGameCanvas(): this {
        return $this;
    }
    public function jinit_CombatGameCanvas_5(dynamic $cmdListener, dynamic $gameLayerManager, dynamic $highScoresFactoryInterface, dynamic $gameInitializationInterfaceFactoryInterface, bool $buffered): this {
        $this->jinit_AllBinaryGameCanvas_5($cmdListener, $gameLayerManager, $highScoresFactoryInterface, $gameInitializationInterfaceFactoryInterface, $buffered);
        $this->initFields_CombatGameCanvas();
        return $this;
    }
    public function CombatGameCanvas_init_0(): void {
        \org\allbinary\game\combat\destroy\event\DestroyEventCircularStaticPool::getInstance_0()->init_1($this);
        \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0()->addNormalPortion_2(50, 'Destroy Events');
    }
    public function initApp_1(dynamic $abeClientInformation): void {
        $this->CombatGameCanvas_init_0();
        parent::initApp_1($abeClientInformation);
    }
    public function initConfigurablePortion_1(int $portion): void {
        \org\allbinary\game\combat\destroy\DestroyedLayerProcessor::init_0();
        \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0()->addNormalPortion_2($portion, 'Basic Processors');
        $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
        $gameFeatureFactory = \org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0();
        if (($features->isFeature_1($gameFeatureFactory->DROPPED_ITEMS) && $features->isFeature_1($gameFeatureFactory->DROPPED_ITEMS_FROM_DEATH))) {
            self::$basicLayerProcessor = \JR::newArray(2, null);
            self::$basicLayerProcessor->a[0] = \org\allbinary\game\combat\destroy\DestroyedLayerProcessor::getInstance_0();
            self::$basicLayerProcessor->a[1] = \org\allbinary\game\layer\drop\DropLayerProcessor::getInstance_0();
        } else {
            self::$basicLayerProcessor = \JR::newArray(1, null);
            self::$basicLayerProcessor->a[0] = \org\allbinary\game\combat\destroy\DestroyedLayerProcessor::getInstance_0();
        }
    }
    public function processPlayingGame_0(): void {
        parent::processPlayingGame_0();
        $index = \JR::alen(self::$basicLayerProcessor);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            self::$basicLayerProcessor->a[$index]->process_1($this->gameLayerManager);
        }
    }
    public function cleanupGame_0(): void {
        parent::cleanupGame_0();
        $index = \JR::alen(self::$basicLayerProcessor);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            self::$basicLayerProcessor->a[$index]->getList_0()->clear_0();
        }
        \org\allbinary\game\layer\identification\GroupLayerManagerListener::getInstance_0()->clear_0();
        \org\allbinary\game\layer\identification\GroupLayerManagerListener::getInstance_0()->log_0();
        \org\allbinary\game\combat\destroy\event\DestroyedEventHandler::getInstance_0()->removeAllListeners_0();
        $this->cleanupManager_0();
    }
    public function cleanupManager_0(): void {
        $this->gameLayerManager->cleanup_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_CombatGameCanvas(): void {
    \org\allbinary\game\combat\canvas\CombatGameCanvas::jclinit();
}

