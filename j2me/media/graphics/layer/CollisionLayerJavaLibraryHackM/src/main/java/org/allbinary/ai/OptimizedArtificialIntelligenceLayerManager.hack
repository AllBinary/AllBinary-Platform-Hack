// Generated Code Do Not Modify
namespace org\allbinary\ai;

class OptimizedArtificialIntelligenceLayerManager extends \org\allbinary\layer\LayerManager {
    public static bool $jci_OptimizedArtificialIntelligenceLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_OptimizedArtificialIntelligenceLayerManager) {
            return;
        }
        self::$jci_OptimizedArtificialIntelligenceLayerManager = true;
    }

    public function initFields_OptimizedArtificialIntelligenceLayerManager(): this {
        return $this;
    }
    public function jinit_OptimizedArtificialIntelligenceLayerManager_0(): this {
        $this->jinit_LayerManager_1(\org\allbinary\layer\LayerManagerNoDebug::getInstance_0());
        $this->initFields_OptimizedArtificialIntelligenceLayerManager();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OptimizedArtificialIntelligenceLayerManager(): void {
    \org\allbinary\ai\OptimizedArtificialIntelligenceLayerManager::jclinit();
}

