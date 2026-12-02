// Generated Code Do Not Modify
namespace org\allbinary\layer;

class SingleLayerLayerManager extends \org\allbinary\layer\LayerManager {
    public static bool $jci_SingleLayerLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_SingleLayerLayerManager) {
            return;
        }
        self::$jci_SingleLayerLayerManager = true;
    }

    public function initFields_SingleLayerLayerManager(): this {
        return $this;
    }
    public function jinit_SingleLayerLayerManager_0(): this {
        $this->jinit_LayerManager_1(\org\allbinary\layer\LayerManagerNoDebug::getInstance_0());
        $this->initFields_SingleLayerLayerManager();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SingleLayerLayerManager(): void {
    \org\allbinary\layer\SingleLayerLayerManager::jclinit();
}

