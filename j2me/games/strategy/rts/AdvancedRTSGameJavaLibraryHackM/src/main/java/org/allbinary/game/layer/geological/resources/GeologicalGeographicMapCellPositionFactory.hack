// Generated Code Do Not Modify
namespace org\allbinary\game\layer\geological\resources;

class GeologicalGeographicMapCellPositionFactory extends \java\lang\Object_ implements \org\allbinary\media\graphics\geography\map\GeographicMapCellPositionFactoryInterface {
    public dynamic $resourcePerMapCellType = null;
    public static bool $jci_GeologicalGeographicMapCellPositionFactory = false;

    public static function jclinit(): void {
        if (self::$jci_GeologicalGeographicMapCellPositionFactory) {
            return;
        }
        self::$jci_GeologicalGeographicMapCellPositionFactory = true;
    }

    public function initFields_GeologicalGeographicMapCellPositionFactory(): this {
        return $this;
    }
    public function jinit_GeologicalGeographicMapCellPositionFactory_1(dynamic $resourcePerMapCellType): this {
        $this->jinit_Object_0();
        $this->initFields_GeologicalGeographicMapCellPositionFactory();
        $this->resourcePerMapCellType = $resourcePerMapCellType;
        return $this;
    }
    public function getInstance_7(dynamic $geographicMapInterface, int $i_column, int $i_row, int $columns, int $rows, int $width, int $height): dynamic {
        $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $resources = \JR::i32($this->resourcePerMapCellType->a[$tiledLayer->getCell_2($i_column, $i_row)] + \org\allbinary\game\rand\MyRandomFactory::getInstance_0()->getAbsoluteNextInt_1(1000));
        return (new \org\allbinary\game\layer\geological\resources\GeologicalGeographicMapCellPosition())->jinit_GeologicalGeographicMapCellPosition_7($i_column, $i_row, $columns, $rows, $width, $height, (new \org\allbinary\game\layer\geological\resources\GeologicalResource())->jinit_GeologicalResource_1($resources));
    }
}

<<__DynamicallyCallable>>
function jclinit_GeologicalGeographicMapCellPositionFactory(): void {
    \org\allbinary\game\layer\geological\resources\GeologicalGeographicMapCellPositionFactory::jclinit();
}

