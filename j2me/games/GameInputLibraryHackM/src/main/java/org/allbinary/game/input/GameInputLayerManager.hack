// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class GameInputLayerManager extends \org\allbinary\layer\LayerManager {
    public static bool $jci_GameInputLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_GameInputLayerManager) {
            return;
        }
        self::$jci_GameInputLayerManager = true;
    }

    public function initFields_GameInputLayerManager(): this {
        return $this;
    }
    public function jinit_GameInputLayerManager_0(): this {
        $this->jinit_LayerManager_1(\org\allbinary\layer\LayerManagerNoDebug::getInstance_0());
        $this->initFields_GameInputLayerManager();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputLayerManager(): void {
    \org\allbinary\game\input\GameInputLayerManager::jclinit();
}

