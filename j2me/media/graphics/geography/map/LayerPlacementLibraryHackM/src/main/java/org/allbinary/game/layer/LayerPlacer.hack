// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class LayerPlacer extends \java\lang\Object_ {
    public dynamic $enumerationUtil = null;
    public dynamic $layerInterfaceVisitor = null;
    public dynamic $dimension = null;
    public static bool $jci_LayerPlacer = false;

    public static function jclinit(): void {
        if (self::$jci_LayerPlacer) {
            return;
        }
        self::$jci_LayerPlacer = true;
    }

    public function initFields_LayerPlacer(): this {
        $this->enumerationUtil = \org\allbinary\util\EnumerationUtil::getInstance_0();
        return $this;
    }
    public function jinit_LayerPlacer_2(dynamic $layerInterfaceVisitor, dynamic $dimension): this {
        $this->jinit_Object_0();
        $this->initFields_LayerPlacer();
        $this->layerInterfaceVisitor = $layerInterfaceVisitor;
        $this->dimension = $dimension;
        return $this;
    }
    public function processList_1(dynamic $list): void {
        $size = $list->size_0();
        $layerPlacementInterface = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $layerPlacementInterface = $list->objectArray->a[$index];
            $this->process_1($layerPlacementInterface);
        }
    }
    public function process_1(dynamic $layerPlacementInterface): void {
        $relativePoint = $this->getPoint_1($layerPlacementInterface);
        $layerInterfaceFactory = \org\allbinary\layer\LayerInterfaceFactory::getInstance_0();
        $hashtable = $layerPlacementInterface->getInstance_0();
        $enumeration = $hashtable->keys_0();
        $point = \JR::nul();
        $layerHashtable = \JR::nul();
        $x = 0;
        $y = 0;
        $z = 0;
        $layerInterface = \JR::nul();
        while ($this->enumerationUtil->hasMoreElements_1($enumeration)) {
            $point = $this->enumerationUtil->nextElement_1($enumeration);
            $layerHashtable = $hashtable->get_1($point);
            $x = \JR::i32($point->getX_0() + $relativePoint->getX_0());
            $y = \JR::i32($point->getY_0() + $relativePoint->getY_0());
            $z = \JR::i32($point->getZ_0() + $relativePoint->getZ_0());
            $layerInterface = $layerInterfaceFactory->getNexInstance_4($layerHashtable, $x, $y, $z);
            $this->layerInterfaceVisitor->visit_1($layerInterface);
        }
    }
    public function getPoint_1(dynamic $layerPlacementInterface): dynamic {
        $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
        $layerPlacementType = $layerPlacementInterface->getLayerType_0();
        if ((\JR::same($layerPlacementType, \org\allbinary\game\layer\LayerPlacementTypeFactory::getInstance_0()->MAP))) {
            $width = $layerPlacementInterface->getWidth_0();
            $height = $layerPlacementInterface->getHeight_0();
            $x = (\JR::idiv((\JR::i32($this->dimension->getX_0() - $width)), 2));
            $y = (\JR::idiv((\JR::i32($this->dimension->getY_0() - $height)), 2));
            return $pointFactory->createXY_2($x, $y);
        } else if ((\JR::same($layerPlacementType, \org\allbinary\game\layer\LayerPlacementTypeFactory::getInstance_0()->UP))) {
            $width = $layerPlacementInterface->getWidth_0();
            $height = $layerPlacementInterface->getHeight_0();
            $x = (\JR::idiv((\JR::i32($this->dimension->getX_0() - $width)), 2));
            $y = \JR::i32(-$height);
            return $pointFactory->createXY_2($x, $y);
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('PlacementType Not Recognized'));
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerPlacer(): void {
    \org\allbinary\game\layer\LayerPlacer::jclinit();
}

