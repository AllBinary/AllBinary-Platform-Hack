// Generated Code Do Not Modify
namespace org\allbinary\game\input\form;

class CompositeRTSFormInput extends \org\allbinary\game\input\form\RTSFormInput {
    public dynamic $rtsFormInputArray = null;
    public dynamic $itemIndex = null;
    public bool $isPrimaryWaypointCreator = false;
    public static bool $jci_CompositeRTSFormInput = false;

    public static function jclinit(): void {
        if (self::$jci_CompositeRTSFormInput) {
            return;
        }
        self::$jci_CompositeRTSFormInput = true;
    }

    public function initFields_CompositeRTSFormInput(): this {
        return $this;
    }
    public function jinit_CompositeRTSFormInput_3(dynamic $groupInterface, bool $isPrimaryWaypointCreator, dynamic $itemIndex): this {
        $this->jinit_RTSFormInput_1($groupInterface);
        $this->initFields_CompositeRTSFormInput();
        $this->itemIndex = $itemIndex;
        $this->isPrimaryWaypointCreator = $isPrimaryWaypointCreator;
        $this->rtsFormInputArray = \JR::newArray(2, null);
        $this->rtsFormInputArray->a[0] = (new \org\allbinary\game\input\form\WaypointRTSFormInput())->jinit_WaypointRTSFormInput_2($this->groupInterfaceArray, $isPrimaryWaypointCreator);
        $this->rtsFormInputArray->a[1] = (new \org\allbinary\game\input\form\UnitRTSFormInput())->jinit_UnitRTSFormInput_1($this->groupInterfaceArray);
        return $this;
    }
    public function setAllBinaryGameLayerManager_1(dynamic $allBinaryGameLayerManager): void {
        parent::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
        $size = \JR::alen($this->rtsFormInputArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->rtsFormInputArray->a[$index]->setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        }
    }
    public function processAtPoint_4(dynamic $associatedRtsLayer, dynamic $rtsPlayerLayerInterface, dynamic $layerManager, dynamic $point): void {
        $scrollSelectionForm = $rtsPlayerLayerInterface->getCurrentScrollSelectionForm_0();
        $index = $scrollSelectionForm->getSelectedIndexForPoint_1($point);
        if (($this->isStickyItemSelected_0() && (\JR::same($associatedRtsLayer, \org\allbinary\game\layer\special\CollidableDestroyableDamageableLayer::getNullInstance_0())))) {
            if (($this->getSelectedStickyItemIndex_0() <= $this->itemIndex->a[0])) {
                $this->rtsFormInputArray->a[0]->processAtPoint_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point);
            }
        } else if (($index > $this->itemIndex->a[0])) {
            $this->rtsFormInputArray->a[1]->processAtPoint_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point);
        }
    }
    public function processGameSpecific_5(dynamic $associatedRtsLayer, dynamic $rtsPlayerLayerInterface, dynamic $layerManager, dynamic $item, int $index): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->logUtil->putF_3((((\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->INDEX_LABEL) . ($index)) . ' > ') . ($this->itemIndex->a[0])), $this, $commonStrings->PROCESS);
        if (($this->isStickyItemSelected_0() && (\JR::same($associatedRtsLayer, \org\allbinary\game\layer\special\CollidableDestroyableDamageableLayer::getNullInstance_0())))) {
            if (($this->getSelectedStickyItemIndex_0() <= $this->itemIndex->a[0])) {
                $this->rtsFormInputArray->a[0]->processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
            }
        } else if (($index > $this->itemIndex->a[0])) {
            $this->rtsFormInputArray->a[1]->processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
        }
    }
    public function processSticky_4(dynamic $associatedRtsLayer, dynamic $rtsPlayerLayerInterface, dynamic $layerManager, dynamic $point): bool {
        return $this->rtsFormInputArray->a[0]->processSticky_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point);
    }
    public function processStickyGameSpecific_5(dynamic $associatedRtsLayer, dynamic $rtsPlayerLayerInterface, dynamic $layerManager, dynamic $item, int $index): void {
        $this->rtsFormInputArray->a[0]->processStickyGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
    }
    public function getSelectedStickyItemIndex_0(): int {
        return $this->rtsFormInputArray->a[0]->getSelectedStickyItemIndex_0();
    }
    public function isStickyItemSelected_0(): bool {
        return $this->rtsFormInputArray->a[0]->isStickyItemSelected_0();
    }
    public function setStickyItemSelected_1(bool $stickyItemSelected): void {
        $this->rtsFormInputArray->a[0]->setStickyItemSelected_1($stickyItemSelected);
    }
    public function getSelectedStickyItem_0(): dynamic {
        return $this->rtsFormInputArray->a[0]->getSelectedStickyItem_0();
    }
    public function setSelectedStickyItem_1(dynamic $selectedStickyItem): void {
        $this->rtsFormInputArray->a[0]->setSelectedStickyItem_1($selectedStickyItem);
    }
}

<<__DynamicallyCallable>>
function jclinit_CompositeRTSFormInput(): void {
    \org\allbinary\game\input\form\CompositeRTSFormInput::jclinit();
}

