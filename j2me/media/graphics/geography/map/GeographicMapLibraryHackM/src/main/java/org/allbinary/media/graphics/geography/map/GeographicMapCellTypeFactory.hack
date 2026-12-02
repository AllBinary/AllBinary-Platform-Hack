// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class GeographicMapCellTypeFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $geographicMapCellTypeArray = null;
    public static bool $jci_GeographicMapCellTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellTypeFactory) {
            return;
        }
        self::$jci_GeographicMapCellTypeFactory = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\GeographicMapCellTypeFactory())->jinit_GeographicMapCellTypeFactory_0();
    }

    public function initFields_GeographicMapCellTypeFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->geographicMapCellTypeArray = \JR::newArray(512, null);
        return $this;
    }

    public function jinit_GeographicMapCellTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GeographicMapCellTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function get_1(int $type): dynamic {
        return $this->geographicMapCellTypeArray->a[$type];
    }
    public function getGeographicMapCellTypeArray_0(): dynamic {
        return $this->geographicMapCellTypeArray;
    }
    public function getStartType_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getEndType_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getEmptyType_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isPath_1(dynamic $cellType): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellTypeFactory(): void {
    \org\allbinary\media\graphics\geography\map\GeographicMapCellTypeFactory::jclinit();
}

