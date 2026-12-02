// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\topview;

class BasicTopViewGeographicMapCellType extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $name = null;
    public int $cost = 0;
    public dynamic $types = null;
    public static bool $jci_BasicTopViewGeographicMapCellType = false;

    public static function jclinit(): void {
        if (self::$jci_BasicTopViewGeographicMapCellType) {
            return;
        }
        self::$jci_BasicTopViewGeographicMapCellType = true;
    }

    public function initFields_BasicTopViewGeographicMapCellType(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function createType_3(dynamic $name, int $type, int $cost): dynamic {
        $types = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1(1);
        \JA::add_1($types, $type);
        return (new \org\allbinary\media\graphics\geography\map\topview\BasicTopViewGeographicMapCellType())->jinit_BasicTopViewGeographicMapCellType_3($name, $types, $cost);
    }
    public function jinit_BasicTopViewGeographicMapCellType_3(dynamic $name, dynamic $types, int $cost): this {
        $this->jinit_Object_0();
        $this->initFields_BasicTopViewGeographicMapCellType();
        $size = \JA::size_0($types);
        $typeArray = \JR::newArray($size, 0);
        $typeAsInteger = \JR::nul();
        $type = 0;
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $typeAsInteger = (\JA::get_1($types, $index));
            $type = \JN::intValue_0($typeAsInteger);
            if ((\org\allbinary\media\graphics\geography\map\GeographicMapCellTypeFactory::getInstance_0()->getGeographicMapCellTypeArray_0()->a[$type] === null)) {
                (new \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackGeographicMapCellType())->jinit_RaceTrackGeographicMapCellType_4($name, $type, $cost, 0);
            } else {
            }
            $typeArray->a[$index] = $type;
        }
        $this->name = $name;
        $this->cost = $cost;
        $this->types = $typeArray;
        return $this;
    }
    public function isType_1(dynamic $type): bool {
        return $this->hasType_1($type->getType_0());
    }
    public function hasType_1(int $type): bool {
        $size = \JR::alen($this->types);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if (($this->types->a[$index] == $type)) {
                return true;
            }
        }
        return false;
    }
    public function getTypes_0(): dynamic {
        return $this->types;
    }
    public function toString_0(): dynamic {
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $size = \JR::alen($this->types);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $stringMaker->appendint_1($this->types->a[$index])->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->COMMA);
        }
        return $stringMaker->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicTopViewGeographicMapCellType(): void {
    \org\allbinary\media\graphics\geography\map\topview\BasicTopViewGeographicMapCellType::jclinit();
}

