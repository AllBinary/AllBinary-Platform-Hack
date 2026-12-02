// Generated Code Do Not Modify
namespace org\allbinary\game\collision\layer;

class CollidableInterfaceLayerProcessor extends \org\allbinary\layer\LayerProcessor {
    public static bool $jci_CollidableInterfaceLayerProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableInterfaceLayerProcessor) {
            return;
        }
        self::$jci_CollidableInterfaceLayerProcessor = true;
    }

    public function initFields_CollidableInterfaceLayerProcessor(): this {
        return $this;
    }
    public function jinit_CollidableInterfaceLayerProcessor_0(): this {
        $this->jinit_LayerProcessor_1((new \org\allbinary\game\collision\layer\CollidableInterfaceLayerManager())->jinit_CollidableInterfaceLayerManager_0());
        $this->initFields_CollidableInterfaceLayerProcessor();
        return $this;
    }
    public function processAt_3(dynamic $allBinaryLayerManager, dynamic $layerInterface, int $index): void {
        $collidableInterfaceCompositeInterface = $layerInterface;
        if ($collidableInterfaceCompositeInterface->getCollidableInferface_0()->isCollidable_1($collidableInterfaceCompositeInterface)) {
            \org\allbinary\game\collision\layer\AllBinaryCollisionManager::getInstance_0()->process_3($this->getLayerManager_0(), $collidableInterfaceCompositeInterface, $index);
        }
    }
    public function isProcessorLayer_1(dynamic $layerInterface): bool {
        if ($layerInterface->implmentsCollidableInterface_0()) {
            return true;
        } else {
            return false;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableInterfaceLayerProcessor(): void {
    \org\allbinary\game\collision\layer\CollidableInterfaceLayerProcessor::jclinit();
}

