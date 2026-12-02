// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class RTSPlayerGameInput extends \org\allbinary\game\input\PlayerGameInput {
    public dynamic $inputProcessorArray = null;
    public dynamic $removeInputProcessorArray = null;
    public dynamic $inputList = null;
    public bool $isSingleKeyProcessing = false;
    public dynamic $gameCanvas = null;
    public dynamic $motionGestureInputList = null;
    public dynamic $scrollPlayerGameInput = null;
    public dynamic $selectedRTSLayerPlayerGameInput = null;
    public dynamic $towerInfoPaintable = null;
    public dynamic $rtsPlayerLayerInterface = null;
    public dynamic $layerPositionFinderInterface = null;
    public dynamic $selectedRtsFormInput = null;
    public static bool $jci_RTSPlayerGameInput = false;

    public static function jclinit(): void {
        if (self::$jci_RTSPlayerGameInput) {
            return;
        }
        self::$jci_RTSPlayerGameInput = true;
    }

    public function initFields_RTSPlayerGameInput(): this {
        $this->inputProcessorArray = \JR::newArray(\org\allbinary\game\input\InputFactory::getInstance_0()->MAX, null);
        $this->removeInputProcessorArray = \JR::newArray(\org\allbinary\game\input\InputFactory::getInstance_0()->MAX, null);
        $this->isSingleKeyProcessing = (\org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\InputFeatureFactory::getInstance_0()->SINGLE_KEY_REPEAT_PRESS) || \org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\InputFeatureFactory::getInstance_0()->SINGLE_KEY_PRESS));
        $this->motionGestureInputList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->selectedRtsFormInput = \org\allbinary\game\input\form\NullRTSFormInputFactory::getInstance_0();
        return $this;
    }
    public function jinit_RTSPlayerGameInput_7(dynamic $gameCanvas, dynamic $inputList, int $playerInputId, dynamic $towerInfoPaintable, dynamic $rtsPlayerLayerInterface, dynamic $layerPositionFinderInterface, dynamic $selectRTSLayerVisitorFactoryInterface): this {
        $this->jinit_PlayerGameInput_3($inputList, (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), $playerInputId);
        $this->initFields_RTSPlayerGameInput();
        $this->initInputProcessors_0();
        $this->gameCanvas = $gameCanvas;
        $this->inputList = $inputList;
        $this->towerInfoPaintable = $towerInfoPaintable;
        $this->rtsPlayerLayerInterface = $rtsPlayerLayerInterface;
        $this->selectedRTSLayerPlayerGameInput = (new \org\allbinary\game\input\SelectedRTSLayersPlayerGameInput())->jinit_SelectedRTSLayersPlayerGameInput_5($this->getRTSLayerInfoPaintable_0(), $this->getRtsPlayerLayerInterface_0(), $this->inputList, $playerInputId, $selectRTSLayerVisitorFactoryInterface);
        if ((!\JR::same($this->rtsPlayerLayerInterface, \org\allbinary\game\layer\NullRTSLayer::$NULL_RTS_LAYER))) {
            $this->setSelectedRtsFormInput_1($this->rtsPlayerLayerInterface->getRTSFormInput_0());
        }
        $geographicMapCompositeInterface = $this->gameCanvas->getLayerManager_0();
        $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
        $this->scrollPlayerGameInput = (new \org\allbinary\game\input\ScrollMapPlayerGameInput())->jinit_ScrollMapPlayerGameInput_3($geographicMapInterface, $this->inputList, $playerInputId);
        $this->layerPositionFinderInterface = $layerPositionFinderInterface;
        return $this;
    }
    public function setAllBinaryGameLayerManager_1(dynamic $allBinaryGameLayerManager): void {
        $this->selectedRTSLayerPlayerGameInput->setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        if ((!\JR::same($this->selectedRtsFormInput, \org\allbinary\game\input\form\NullRTSFormInputFactory::getInstance_0()))) {
            $this->selectedRtsFormInput->setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        }
    }
    public function onDisplayChangeEvent_1(dynamic $displayChangeEvent): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'onDisplayChangeEvent');
            $this->getRTSLayerInfoPaintable_0()->update_0();
        } catch (\Throwable $jxN96381) {
            $jcN96381 = \JR::caught($jxN96381);
            if (($jcN96381 is \java\lang\Exception)) {
                $e = $jcN96381;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'onDisplayChangeEvent', $e);
            } else {
                throw $jxN96381;
            }
        }
    }
    public function left_0(): void {
        $this->rtsPlayerLayerInterface->getCurrentScrollSelectionForm_0()->processInputKey_1(\javax\microedition\lcdui\Canvas::$LEFT);
    }
    public function right_0(): void {
        $this->rtsPlayerLayerInterface->getCurrentScrollSelectionForm_0()->processInputKey_1(\javax\microedition\lcdui\Canvas::$RIGHT);
    }
    public function initInputProcessors_0(): void {
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$LEFT] = (new \org\allbinary\game\input\RTSPlayerLeftGameInputProcessor())->jinit_RTSPlayerLeftGameInputProcessor_1($this);
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM0] = $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$LEFT];
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$RIGHT] = (new \org\allbinary\game\input\RTSPlayerRightGameInputProcessor())->jinit_RTSPlayerRightGameInputProcessor_1($this);
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_POUND] = $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$RIGHT];
        $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1] = (new \org\allbinary\game\input\RTSPlayerFireGameInputProcessor())->jinit_RTSPlayerFireGameInputProcessor_1($this);
        $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM3] = $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1];
        $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM3] = $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1];
        $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$LEFT] = $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1];
        $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$RIGHT] = $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1];
        $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM0] = $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1];
        $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_POUND] = $this->removeInputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1];
        \org\allbinary\game\input\GameInputProcessorUtil::init_1($this->inputProcessorArray);
        \org\allbinary\game\input\GameInputProcessorUtil::init_1($this->removeInputProcessorArray);
    }
    public function processInput_1(dynamic $layerManager): void {
        try {
            $this->processMotionInput_1($layerManager);
            $size = $this->inputList->size_0();
            $key = 0;
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $gameKeyEvent = $this->inputList->get_1($index);
                $key = $gameKeyEvent->getKey_0();
                $this->getScrollPlayerGameInput_0()->processInputKey_1($key);
                $this->getSelectedBuildingPlayerGameInput_0()->processInputKey_1($key);
                $this->inputProcessorArray->a[$key]->processEvent_2($layerManager, $gameKeyEvent);
                $this->removeInputProcessorArray->a[$key]->processEvent_2($layerManager, $gameKeyEvent);
            }
            if ($this->isIsSingleKeyProcessing_0()) {
                $this->clear_0();
            } else {
                $this->update_0();
            }
        } catch (\Throwable $jxN97614) {
            $jcN97614 = \JR::caught($jxN97614);
            if (($jcN97614 is \java\lang\Exception)) {
                $e = $jcN97614;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->gameInputStrings->PROCESS_INPUT, $e);
            } else {
                throw $jxN97614;
            }
        }
    }
    public function processMotionInput_1(dynamic $layerManager): void {
    }
    public function select_1(dynamic $motionGestureEvent): void {
        $point = $motionGestureEvent->getCurrentPoint_0();
        $geographicMapCompositeInterface = $this->gameCanvas->getLayerManager_0();
        $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
        $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $x = \JR::i32($point->getX_0() + $allBinaryTiledLayer->getXP_0());
        $y = \JR::i32($point->getY_0() + $allBinaryTiledLayer->getYP_0());
        $geographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow_2($x, $y);
        if ((!\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            \org\allbinary\media\audio\SecondaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\media\audio\SelectSound::getInstance_0());
            $layer = $this->layerPositionFinderInterface->getLayerInterface_1($geographicMapCellPosition);
            if ((\JR::same($layer, \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER))) {
                $layer = \org\allbinary\game\layer\special\CollidableDestroyableDamageableLayer::getNullInstance_0();
            } else {
                $geographicMapCellPosition = $geographicMapInterface->getCellPositionAtXY_2($layer->getXP_0(), $layer->getYP_0());
            }
            $foundRTSLayer = $layer;
            $this->setSelectedRTSLayer_2($foundRTSLayer, $geographicMapCellPosition);
        } else {
            $commonLabels = \org\allbinary\string\CommonLabels::getInstance_0();
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Off Of Map -')->append_1($commonLabels->WIDTH_LABEL)->appendint_1($allBinaryTiledLayer->getWidth_0())->append_1($commonLabels->HEIGHT_LABEL)->appendint_1($allBinaryTiledLayer->getHeight_0())->toString_0(), $this, 'select');
        }
    }
    public function setSelectedRTSLayer_2(dynamic $rtsLayer, dynamic $geographicMapCellPosition): void {
        $this->getSelectedBuildingPlayerGameInput_0()->setSelectedRTSLayer_1($rtsLayer);
    }
    public function paint_1(dynamic $graphics): void {
        $geographicMapCellPosition = $this->getSelectedRtsFormInput_0()->getSelectedGeographicCellPosition_0();
        $geographicMapCompositeInterface = $this->gameCanvas->getLayerManager_0();
        $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
        $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $graphics->setColor_1(\JV::intValue_0(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->GREEN));
        $list = $this->getSelectedBuildingPlayerGameInput_0()->getPaintSelectedRTSLayersList_0();
        $width = 0;
        $height = 0;
        if (($list->size_0() > 0)) {
            $index = \JR::i32($list->size_0() - 1);
            for (; ($index >= 0); $index = \JR::i32($index - 1)) {
                $rtsLayer = $list->get_1($index);
                $width = $rtsLayer->getWidth_0();
                $height = $rtsLayer->getHeight_0();
                $graphics->drawRect_4(\JR::i32($rtsLayer->getXP_0() - $allBinaryTiledLayer->getXP_0()), \JR::i32($rtsLayer->getYP_0() - $allBinaryTiledLayer->getYP_0()), $width, $height);
            }
        } else if ((!\JR::same($geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $point = $geographicMapCellPosition->getPoint_0();
            $width = $allBinaryTiledLayer->getCellWidth_0();
            $height = $allBinaryTiledLayer->getCellHeight_0();
            $graphics->drawRect_4(\JR::i32($point->getX_0() - $allBinaryTiledLayer->getXP_0()), \JR::i32($point->getY_0() - $allBinaryTiledLayer->getYP_0()), $width, $height);
        }
    }
    public function updatePaintable_0(): void {
    }
    public function getSelectedBuildingPlayerGameInput_0(): dynamic {
        return $this->selectedRTSLayerPlayerGameInput;
    }
    public function getSelectedRtsFormInput_0(): dynamic {
        return $this->selectedRtsFormInput;
    }
    public function setSelectedRtsFormInput_1(dynamic $selectedRtsFormInput): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('RTSFormInput: ')->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($selectedRtsFormInput))->toString_0(), $this, 'setSelectedRtsFormInput');
        $this->selectedRtsFormInput = $selectedRtsFormInput;
    }
    public function getRtsPlayerLayerInterface_0(): dynamic {
        return $this->rtsPlayerLayerInterface;
    }
    public function getRTSLayerInfoPaintable_0(): dynamic {
        return $this->towerInfoPaintable;
    }
    public function getMotionGestureInputList_0(): dynamic {
        return $this->motionGestureInputList;
    }
    public function getGameCanvas_0(): dynamic {
        return $this->gameCanvas;
    }
    public function isIsSingleKeyProcessing_0(): bool {
        return $this->isSingleKeyProcessing;
    }
    public function getScrollPlayerGameInput_0(): dynamic {
        return $this->scrollPlayerGameInput;
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSPlayerGameInput(): void {
    \org\allbinary\game\input\RTSPlayerGameInput::jclinit();
}

