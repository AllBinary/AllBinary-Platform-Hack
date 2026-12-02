// Generated Code Do Not Modify
namespace org\allbinary\game\layer\geological\resources;

class GeologicalGeographicMapCellPositionFactoryInitVisitor extends \java\lang\Object_ implements \org\allbinary\media\graphics\geography\map\GeographicMapCellPositionFactoryInitVisitorInterface {
    public static bool $jci_GeologicalGeographicMapCellPositionFactoryInitVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_GeologicalGeographicMapCellPositionFactoryInitVisitor) {
            return;
        }
        self::$jci_GeologicalGeographicMapCellPositionFactoryInitVisitor = true;
    }

    public function initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor(): this {
        return $this;
    }

    public function jinit_GeologicalGeographicMapCellPositionFactoryInitVisitor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor();
        return $this;
    }
    public function visit_2(dynamic $tiledLayer, dynamic $cellPosition): void {
        $geologicalGeographicMapCellPosition = ($cellPosition);
        $geologicalGeographicMapCellPosition->getGeologicalResource_0()->init_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GeologicalGeographicMapCellPositionFactoryInitVisitor(): void {
    \org\allbinary\game\layer\geological\resources\GeologicalGeographicMapCellPositionFactoryInitVisitor::jclinit();
}

