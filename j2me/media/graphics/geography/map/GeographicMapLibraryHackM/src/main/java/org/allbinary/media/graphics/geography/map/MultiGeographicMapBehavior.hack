// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class MultiGeographicMapBehavior extends \java\lang\Object_ {
    public static bool $jci_MultiGeographicMapBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_MultiGeographicMapBehavior) {
            return;
        }
        self::$jci_MultiGeographicMapBehavior = true;
    }

    public function initFields_MultiGeographicMapBehavior(): this {
        return $this;
    }

    public function jinit_MultiGeographicMapBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MultiGeographicMapBehavior();
        return $this;
    }
    public function getCellTypeAt_3(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $geographicMapCellPosition): dynamic {
        $size = \JR::alen($geographicMapInterfaceArray);
        $cellType = \org\allbinary\media\graphics\geography\map\GeographicMapCellType::$NULL_GEOGRAPHIC_MAP_CELL_TYPE;
        $index = $size;
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $cellType = $geographicMapInterfaceArray->a[$index]->getCellTypeAt_1($geographicMapCellPosition);
            $geographicMapCellTypeArray->a[$index] = $cellType;
        }
        return $geographicMapCellTypeArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_MultiGeographicMapBehavior(): void {
    \org\allbinary\media\graphics\geography\map\MultiGeographicMapBehavior::jclinit();
}

