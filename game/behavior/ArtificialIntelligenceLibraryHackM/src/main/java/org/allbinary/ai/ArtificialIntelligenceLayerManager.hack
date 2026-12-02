// Generated Code Do Not Modify
namespace org\allbinary\ai;

class ArtificialIntelligenceLayerManager extends \org\allbinary\layer\LayerManager {
    public static bool $jci_ArtificialIntelligenceLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_ArtificialIntelligenceLayerManager) {
            return;
        }
        self::$jci_ArtificialIntelligenceLayerManager = true;
    }

    public function initFields_ArtificialIntelligenceLayerManager(): this {
        return $this;
    }
    public function jinit_ArtificialIntelligenceLayerManager_0(): this {
        $this->jinit_LayerManager_1(\org\allbinary\layer\LayerManagerNoDebug::getInstance_0());
        $this->initFields_ArtificialIntelligenceLayerManager();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ArtificialIntelligenceLayerManager(): void {
    \org\allbinary\ai\ArtificialIntelligenceLayerManager::jclinit();
}

