// Generated Code Do Not Modify
namespace org\allbinary\game\collision\layer;

class CollidableInterfaceLayerManager extends \org\allbinary\layer\LayerManager {
    public static bool $jci_CollidableInterfaceLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableInterfaceLayerManager) {
            return;
        }
        self::$jci_CollidableInterfaceLayerManager = true;
    }

    public function initFields_CollidableInterfaceLayerManager(): this {
        return $this;
    }
    public function jinit_CollidableInterfaceLayerManager_0(): this {
        $this->jinit_LayerManager_1(\org\allbinary\layer\LayerManagerNoDebug::getInstance_0());
        $this->initFields_CollidableInterfaceLayerManager();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableInterfaceLayerManager(): void {
    \org\allbinary\game\collision\layer\CollidableInterfaceLayerManager::jclinit();
}

