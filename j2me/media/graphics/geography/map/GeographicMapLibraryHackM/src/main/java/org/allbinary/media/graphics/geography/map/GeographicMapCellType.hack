// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class GeographicMapCellType extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public int $type = 0;
    public static bool $jci_GeographicMapCellType = false;
    public static dynamic $NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = null;
    public static dynamic $NULL_GEOGRAPHIC_MAP_CELL_TYPE = null;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellType) {
            return;
        }
        self::$jci_GeographicMapCellType = true;
        self::$NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = \JR::newArray(0, null);
        self::$NULL_GEOGRAPHIC_MAP_CELL_TYPE = (new \org\allbinary\media\graphics\geography\map\GeographicMapCellType())->jinit_GeographicMapCellType_2(\java\lang\Integer::$MIN_VALUE, 0);
    }

    public function initFields_GeographicMapCellType(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_GeographicMapCellType_2(int $type, int $reset): this {
        $this->jinit_Object_0();
        $this->initFields_GeographicMapCellType();
        $this->type = $type;
        if (($type != \java\lang\Integer::$MIN_VALUE)) {
            $geographicMapCellTypeFactory = \org\allbinary\media\graphics\geography\map\GeographicMapCellTypeFactory::getInstance_0();
            $geographicMapCellTypeArray = $geographicMapCellTypeFactory->getGeographicMapCellTypeArray_0();
            if ((($geographicMapCellTypeArray->a[$type] === null) || ($reset == 1))) {
                $geographicMapCellTypeArray->a[$type] = $this;
            } else {
                if (($reset != -1)) {
                    throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
                }
            }
        }
        return $this;
    }
    public function getType_0(): int {
        return $this->type;
    }
    public function toString_0(): dynamic {
        return \JV::toString_0(\org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1($this->type));
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellType(): void {
    \org\allbinary\media\graphics\geography\map\GeographicMapCellType::jclinit();
}

