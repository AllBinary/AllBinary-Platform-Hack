// Generated Code Do Not Modify
namespace org\allbinary\layer;

class BasicLayerProcessor extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $list = null;
    public static bool $jci_BasicLayerProcessor = false;
    public static dynamic $NULL_LAYER_PROCESSOR = null;

    public static function jclinit(): void {
        if (self::$jci_BasicLayerProcessor) {
            return;
        }
        self::$jci_BasicLayerProcessor = true;
        self::$NULL_LAYER_PROCESSOR = (new \org\allbinary\layer\BasicLayerProcessor())->jinit_BasicLayerProcessor_0();
    }

    public function initFields_BasicLayerProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_BasicLayerProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicLayerProcessor();
        return $this;
    }
    public function add_1(dynamic $layerInterface): void {
        if ((!$this->list->contains_1($layerInterface))) {
            $this->list->add_1($layerInterface);
        }
    }
    public function process_1(dynamic $allBinaryLayerManager): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(\org\allbinary\string\CommonStrings::getInstance_0()->NOT_IMPLEMENTED));
    }
    public function getList_0(): dynamic {
        return $this->list;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicLayerProcessor(): void {
    \org\allbinary\layer\BasicLayerProcessor::jclinit();
}

