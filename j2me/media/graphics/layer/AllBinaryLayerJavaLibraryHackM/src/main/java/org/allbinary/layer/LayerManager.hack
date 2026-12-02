// Generated Code Do Not Modify
namespace org\allbinary\layer;

class LayerManager extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $systemWrapper = null;
    public dynamic $tsUtil = null;
    public dynamic $layerManagerLogging = null;
    public dynamic $list = null;
    public dynamic $anyType = null;
    public static bool $jci_LayerManager = false;

    public static function jclinit(): void {
        if (self::$jci_LayerManager) {
            return;
        }
        self::$jci_LayerManager = true;
    }

    public function initFields_LayerManager(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->systemWrapper = \org\allbinary\logic\ABSystemWrapper::getInstance_0();
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->anyType = (new \org\allbinary\thread\SynchObject())->jinit_SynchObject_0();
        return $this;
    }
    public function jinit_LayerManager_1(dynamic $layerManagerLogging): this {
        $this->jinit_Object_0();
        $this->initFields_LayerManager();
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        $this->layerManagerLogging = $layerManagerLogging;
        return $this;
    }
    public function contains_1(dynamic $layerInterface): bool {
        return $this->list->contains_1($layerInterface);
    }
    public function update_1(dynamic $layerInterface): void {
        $had = $this->list->remove_1($layerInterface);
        if ($had) {
            $nextLayerInterface = \JR::nul();
            $size = $this->list->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $nextLayerInterface = $this->list->get_1($index);
                if (($layerInterface->getZP_0() > $nextLayerInterface->getZP_0())) {
                    $this->list->addAt_2($index, $layerInterface);
                    return;
                }
            }
            $this->list->add_1($layerInterface);
        }
    }
    public function insert_1(dynamic $layerInterface): void {
        $nextLayerInterface = \JR::nul();
        $size = $this->list->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $nextLayerInterface = $this->list->get_1($index);
            if (($layerInterface->getZP_0() > $nextLayerInterface->getZP_0())) {
                $this->appendAt_2($layerInterface, $index);
                return;
            }
        }
        $this->append_1($layerInterface);
    }
    public function append_1(dynamic $layerInterface): void {
        $this->layerManagerLogging->append_1($layerInterface);
        $this->list->add_1($layerInterface);
    }
    public function appendAt_2(dynamic $layerInterface, int $index): void {
        $this->layerManagerLogging->appendAt_2($layerInterface, $index);
        $this->list->addAt_2($index, $layerInterface);
    }
    public function remove_1(dynamic $layerInterface): void {
        {
            $this->layerManagerLogging->remove_1($layerInterface);
            $result = $this->list->remove_1($layerInterface);
            $this->layerManagerLogging->removeResult_3($this, $layerInterface, $result);
        }
    }
    public function getLayerAt_1(int $index): dynamic {
        return $this->list->objectArray->a[$index];
    }
    public function getSize_0(): int {
        return $this->list->size_0();
    }
    public function cleanup_0(): void {
        {
            $this->list->clear_0();
            $this->layerManagerLogging->clear_0();
            $this->tsUtil->gc_0();
            $this->tsUtil->gc_0();
        }
    }
    public function paint_3(dynamic $g, int $x, int $y): void {
        {
            $comp = \JR::nul();
            $index = $this->list->size_0();
            for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
                $comp = $this->list->objectArray->a[$index];
                if ((($comp !== null) && $comp->isVisible_0())) {
                    $comp->paint_1($g);
                }
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerManager(): void {
    \org\allbinary\layer\LayerManager::jclinit();
}

