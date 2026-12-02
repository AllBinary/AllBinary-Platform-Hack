// Generated Code Do Not Modify
namespace org\allbinary\layer;

class AllBinaryLayerManager extends \org\allbinary\layer\LayerManager {
    public dynamic $layerManagerEventHandler = null;
    public dynamic $createLayerManagerEvent = null;
    public dynamic $deleteLayerManagerEvent = null;
    public dynamic $basicLayerProcessorArray = null;
    public static bool $jci_AllBinaryLayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryLayerManager) {
            return;
        }
        self::$jci_AllBinaryLayerManager = true;
    }

    public function initFields_AllBinaryLayerManager(): this {
        $this->layerManagerEventHandler = \org\allbinary\layer\event\LayerManagerEventHandler::getInstance_0();
        $this->createLayerManagerEvent = (new \org\allbinary\layer\event\LayerManagerEvent())->jinit_LayerManagerEvent_2($this, $this->layerManagerEventHandler->CREATE);
        $this->deleteLayerManagerEvent = (new \org\allbinary\layer\event\LayerManagerEvent())->jinit_LayerManagerEvent_2($this, $this->layerManagerEventHandler->DELETE);
        $this->basicLayerProcessorArray = \JR::newArray(0, null);
        return $this;
    }
    public function jinit_AllBinaryLayerManager_0(): this {
        $this->jinit_LayerManager_1(\org\allbinary\layer\LayerManagerNoDebug::getInstance_0());
        $this->initFields_AllBinaryLayerManager();
        return $this;
    }
    public function getLayerProcessorArray_0(): dynamic {
        return $this->basicLayerProcessorArray;
    }
    public function setLayerProcessorArray_1(dynamic $layerProcessorArray): void {
        $this->basicLayerProcessorArray = $layerProcessorArray;
    }
    public function log_0(): void {
        $size = \JR::alen($this->basicLayerProcessorArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $layerProcessorInterface = $this->basicLayerProcessorArray->a[$index];
        }
    }
    public function append_1(dynamic $layerInterface): void {
        if ((!$this->contains_1($layerInterface))) {
            $this->appendProcessors_1($layerInterface);
            parent::append_1($layerInterface);
        }
    }
    public function appendAt_2(dynamic $layerInterface, int $index): void {
        if ((!$this->contains_1($layerInterface))) {
            $this->appendProcessors_1($layerInterface);
            parent::appendAt_2($layerInterface, $index);
        }
    }
    public function appendProcessors_1(dynamic $layerInterface): void {
        $this->createLayerManagerEvent->setLayerInterface_1($layerInterface);
        $this->layerManagerEventHandler->fireEvent_1($this->createLayerManagerEvent);
        $layerProcessorInterface = \JR::nul();
        $index = \JR::alen($this->basicLayerProcessorArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $layerProcessorInterface = $this->basicLayerProcessorArray->a[$index];
            if ($layerProcessorInterface->isProcessorLayer_1($layerInterface)) {
                $layerProcessorInterface->getLayerManager_0()->append_1($layerInterface);
            }
        }
    }
    public function remove_1(dynamic $layerInterface): void {
        $this->deleteLayerManagerEvent->setLayerInterface_1($layerInterface);
        $this->layerManagerEventHandler->fireDeleteEvent_1($this->deleteLayerManagerEvent);
        $layerProcessorInterface = \JR::nul();
        $index = \JR::alen($this->basicLayerProcessorArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $layerProcessorInterface = $this->basicLayerProcessorArray->a[$index];
            $layerProcessorInterface->getLayerManager_0()->remove_1($layerInterface);
        }
        parent::remove_1($layerInterface);
    }
    public function process_0(): void {
        $layerProcessorInterface = \JR::nul();
        $size = \JR::alen($this->basicLayerProcessorArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $layerProcessorInterface = $this->basicLayerProcessorArray->a[$index];
            $layerProcessorInterface->process_1($this);
        }
    }
    public function cleanup_0(): void {
        $layerProcessorInterface = \JR::nul();
        $size = \JR::alen($this->basicLayerProcessorArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $layerProcessorInterface = $this->basicLayerProcessorArray->a[$index];
            $layerProcessorInterface->getLayerManager_0()->cleanup_0();
        }
        parent::cleanup_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryLayerManager(): void {
    \org\allbinary\layer\AllBinaryLayerManager::jclinit();
}

