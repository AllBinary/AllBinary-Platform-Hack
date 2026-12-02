// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class NullRTSLayer extends \org\allbinary\game\layer\NullPathFindingLayer implements \org\allbinary\game\layer\RTSPlayerLayerInterface {
    public static bool $jci_NullRTSLayer = false;
    public static dynamic $NULL_RTS_LAYER = null;

    public static function jclinit(): void {
        if (self::$jci_NullRTSLayer) {
            return;
        }
        self::$jci_NullRTSLayer = true;
        self::$NULL_RTS_LAYER = (new \org\allbinary\game\layer\NullRTSLayer())->jinit_NullRTSLayer_0();
    }

    public function initFields_NullRTSLayer(): this {
        return $this;
    }

    public function jinit_NullRTSLayer_0(): this {
        $this->jinit_NullPathFindingLayer_0();
        $this->initFields_NullRTSLayer();
        return $this;
    }
    public function getName_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function processInput_1(dynamic $layerManager): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function initInputProcessors_0(): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getGameNotificationHud_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCurrentScrollSelectionForm_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setCurrentScrollSelectionForm_1(dynamic $currentScrollSelectionForm): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getBuildingScrollSelectionForm_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getPlayerGameInput_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function onEvent_1(dynamic $eventObject): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function onDestroyed_1(dynamic $destroyedEvent): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function processTick_1(dynamic $allBinaryLayerManager): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCapital_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getRTSFormInput_0(): dynamic {
        return \org\allbinary\game\input\form\NullRTSFormInputFactory::getInstance_0();
    }
    public function add_1(dynamic $sound): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getPlayerOwnedRTSLayers_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function implmentsArtificialIntelligenceCompositeInterface_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_NullRTSLayer(): void {
    \org\allbinary\game\layer\NullRTSLayer::jclinit();
}

