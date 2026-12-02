// Generated Code Do Not Modify
namespace org\allbinary\game\tick;

class OptimizedTickableLayerManager extends \org\allbinary\layer\LayerManager {
    public static bool $jci_OptimizedTickableLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_OptimizedTickableLayerManager) {
            return;
        }
        self::$jci_OptimizedTickableLayerManager = true;
    }

    public function initFields_OptimizedTickableLayerManager(): this {
        return $this;
    }
    public function jinit_OptimizedTickableLayerManager_0(): this {
        $this->jinit_LayerManager_1(\org\allbinary\layer\LayerManagerNoDebug::getInstance_0());
        $this->initFields_OptimizedTickableLayerManager();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OptimizedTickableLayerManager(): void {
    \org\allbinary\game\tick\OptimizedTickableLayerManager::jclinit();
}

