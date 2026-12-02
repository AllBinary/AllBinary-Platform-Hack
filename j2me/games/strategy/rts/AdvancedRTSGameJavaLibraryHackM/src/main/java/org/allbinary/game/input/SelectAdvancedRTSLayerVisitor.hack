// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class SelectAdvancedRTSLayerVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public dynamic $selectedRTSLayersPlayerGameInput = null;
    public static bool $jci_SelectAdvancedRTSLayerVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_SelectAdvancedRTSLayerVisitor) {
            return;
        }
        self::$jci_SelectAdvancedRTSLayerVisitor = true;
    }

    public function initFields_SelectAdvancedRTSLayerVisitor(): this {
        return $this;
    }
    public function jinit_SelectAdvancedRTSLayerVisitor_1(dynamic $selectedRTSLayersPlayerGameInput): this {
        $this->jinit_Visitor_0();
        $this->initFields_SelectAdvancedRTSLayerVisitor();
        $this->selectedRTSLayersPlayerGameInput = $selectedRTSLayersPlayerGameInput;
        return $this;
    }
    public function visit_1(dynamic $anyType): dynamic {
        $selectedLayer = $anyType;
        if (((!\JR::same($selectedLayer, \org\allbinary\game\layer\special\CollidableDestroyableDamageableLayer::getNullInstance_0())) && ($selectedLayer->getType_0() == \org\allbinary\game\layer\building\BuildingLayer::getStaticType_0()))) {
            $rtsGameLayer = $selectedLayer;
            $assignWaypointsUtil = \org\allbinary\game\input\form\AssignWaypointsUtil::getInstance_0();
            $list = $this->selectedRTSLayersPlayerGameInput->getSelectedBasicArrayList_0();
            $currentRTSLayer = \JR::nul();
            $unitLayer = \JR::nul();
            $index = \JR::i32($list->size_0() - 1);
            for (; ($index >= 0); $index = \JR::i32($index - 1)) {
                $currentRTSLayer = $list->get_1($index);
                if (($currentRTSLayer->getType_0() == \org\allbinary\game\layer\unit\UnitLayer::getStaticType_0())) {
                    $unitLayer = $currentRTSLayer;
                    $unitLayer->setParentLayer_1($rtsGameLayer);
                    $assignWaypointsUtil->set_2($unitLayer, $rtsGameLayer);
                }
            }
        }
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectAdvancedRTSLayerVisitor(): void {
    \org\allbinary\game\input\SelectAdvancedRTSLayerVisitor::jclinit();
}

