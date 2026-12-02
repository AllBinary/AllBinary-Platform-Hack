// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class OptimizedGameInputLayerManager extends \org\allbinary\layer\LayerManager {
    public static bool $jci_OptimizedGameInputLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_OptimizedGameInputLayerManager) {
            return;
        }
        self::$jci_OptimizedGameInputLayerManager = true;
    }

    public function initFields_OptimizedGameInputLayerManager(): this {
        return $this;
    }
    public function jinit_OptimizedGameInputLayerManager_0(): this {
        $this->jinit_LayerManager_1(\org\allbinary\layer\LayerManagerNoDebug::getInstance_0());
        $this->initFields_OptimizedGameInputLayerManager();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OptimizedGameInputLayerManager(): void {
    \org\allbinary\game\input\OptimizedGameInputLayerManager::jclinit();
}

