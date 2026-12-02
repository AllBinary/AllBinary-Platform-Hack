// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class OptimizedAllBinaryCollisionLayerManager extends \org\allbinary\layer\LayerManager {
    public static bool $jci_OptimizedAllBinaryCollisionLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_OptimizedAllBinaryCollisionLayerManager) {
            return;
        }
        self::$jci_OptimizedAllBinaryCollisionLayerManager = true;
    }

    public function initFields_OptimizedAllBinaryCollisionLayerManager(): this {
        return $this;
    }
    public function jinit_OptimizedAllBinaryCollisionLayerManager_0(): this {
        $this->jinit_LayerManager_1(\org\allbinary\layer\LayerManagerNoDebug::getInstance_0());
        $this->initFields_OptimizedAllBinaryCollisionLayerManager();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OptimizedAllBinaryCollisionLayerManager(): void {
    \org\allbinary\game\collision\OptimizedAllBinaryCollisionLayerManager::jclinit();
}

