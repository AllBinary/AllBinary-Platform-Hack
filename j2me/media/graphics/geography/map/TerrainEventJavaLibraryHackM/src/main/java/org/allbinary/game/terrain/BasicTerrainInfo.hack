// Generated Code Do Not Modify
namespace org\allbinary\game\terrain;

class BasicTerrainInfo extends \java\lang\Object_ {
    public dynamic $angle = null;
    public static bool $jci_BasicTerrainInfo = false;
    public static dynamic $NULL_BASIC_TERRAIN_INFO = null;

    public static function jclinit(): void {
        if (self::$jci_BasicTerrainInfo) {
            return;
        }
        self::$jci_BasicTerrainInfo = true;
        self::$NULL_BASIC_TERRAIN_INFO = (new \org\allbinary\game\terrain\BasicTerrainInfo())->jinit_BasicTerrainInfo_1(\org\allbinary\math\AngleFactory::getInstance_0()->NOT_ANGLE);
    }

    public function initFields_BasicTerrainInfo(): this {
        return $this;
    }
    public function jinit_BasicTerrainInfo_1(dynamic $angle): this {
        $this->jinit_Object_0();
        $this->initFields_BasicTerrainInfo();
        $this->angle = $angle;
        return $this;
    }
    public function getAngle_0(): dynamic {
        return $this->angle;
    }
    public function setAngle_1(dynamic $angle): void {
        $this->angle = $angle;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicTerrainInfo(): void {
    \org\allbinary\game\terrain\BasicTerrainInfo::jclinit();
}

