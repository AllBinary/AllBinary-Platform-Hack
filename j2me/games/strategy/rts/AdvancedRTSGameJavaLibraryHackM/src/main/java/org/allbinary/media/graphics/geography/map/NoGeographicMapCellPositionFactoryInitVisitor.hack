// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class NoGeographicMapCellPositionFactoryInitVisitor extends \java\lang\Object_ implements \org\allbinary\media\graphics\geography\map\GeographicMapCellPositionFactoryInitVisitorInterface {
    public static bool $jci_NoGeographicMapCellPositionFactoryInitVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_NoGeographicMapCellPositionFactoryInitVisitor) {
            return;
        }
        self::$jci_NoGeographicMapCellPositionFactoryInitVisitor = true;
    }

    public function initFields_NoGeographicMapCellPositionFactoryInitVisitor(): this {
        return $this;
    }

    public function jinit_NoGeographicMapCellPositionFactoryInitVisitor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoGeographicMapCellPositionFactoryInitVisitor();
        return $this;
    }
    public function visit_2(dynamic $tiledLayer, dynamic $cellPosition): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NoGeographicMapCellPositionFactoryInitVisitor(): void {
    \org\allbinary\media\graphics\geography\map\NoGeographicMapCellPositionFactoryInitVisitor::jclinit();
}

