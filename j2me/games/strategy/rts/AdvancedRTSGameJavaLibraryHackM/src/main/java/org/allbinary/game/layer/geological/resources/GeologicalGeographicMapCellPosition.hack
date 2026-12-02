// Generated Code Do Not Modify
namespace org\allbinary\game\layer\geological\resources;

class GeologicalGeographicMapCellPosition extends \org\allbinary\media\graphics\geography\map\GeographicMapCellPosition {
    public dynamic $geologicalResource = null;
    public static bool $jci_GeologicalGeographicMapCellPosition = false;

    public static function jclinit(): void {
        if (self::$jci_GeologicalGeographicMapCellPosition) {
            return;
        }
        self::$jci_GeologicalGeographicMapCellPosition = true;
    }

    public function initFields_GeologicalGeographicMapCellPosition(): this {
        return $this;
    }
    public function jinit_GeologicalGeographicMapCellPosition_7(int $column, int $row, int $columns, int $rows, int $width, int $height, dynamic $geologicalResource): this {
        $this->jinit_GeographicMapCellPosition_6($column, $row, $columns, $rows, $width, $height);
        $this->initFields_GeologicalGeographicMapCellPosition();
        $this->geologicalResource = $geologicalResource;
        return $this;
    }
    public function getGeologicalResource_0(): dynamic {
        return $this->geologicalResource;
    }
}

<<__DynamicallyCallable>>
function jclinit_GeologicalGeographicMapCellPosition(): void {
    \org\allbinary\game\layer\geological\resources\GeologicalGeographicMapCellPosition::jclinit();
}

