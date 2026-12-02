// Generated Code Do Not Modify
namespace org\allbinary\layer;

class LayerProcessor extends \java\lang\Object_ implements \org\allbinary\layer\LayerProcessorInterface {
    public dynamic $commonStrings = null;
    public dynamic $layerManager = null;
    public static bool $jci_LayerProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_LayerProcessor) {
            return;
        }
        self::$jci_LayerProcessor = true;
    }

    public function initFields_LayerProcessor(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_LayerProcessor_1(dynamic $layerManager): this {
        $this->jinit_Object_0();
        $this->initFields_LayerProcessor();
        $this->layerManager = $layerManager;
        return $this;
    }
    public function processAt_3(dynamic $allBinaryLayerManager, dynamic $layerInterface, int $index): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function isProcessorLayer_1(dynamic $layerInterface): bool {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function getLayerManager_0(): dynamic {
        return $this->layerManager;
    }
    public function process_1(dynamic $allBinaryLayerManager): void {
        $layerManager = $this->getLayerManager_0();
        $size = $layerManager->getSize_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->processAt_3($allBinaryLayerManager, $layerManager->getLayerAt_1($index), $index);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerProcessor(): void {
    \org\allbinary\layer\LayerProcessor::jclinit();
}

