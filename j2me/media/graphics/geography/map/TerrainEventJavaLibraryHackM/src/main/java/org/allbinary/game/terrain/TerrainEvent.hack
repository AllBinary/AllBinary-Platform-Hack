// Generated Code Do Not Modify
namespace org\allbinary\game\terrain;

class TerrainEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $basicTerrainInfo = null;
    public static bool $jci_TerrainEvent = false;

    public static function jclinit(): void {
        if (self::$jci_TerrainEvent) {
            return;
        }
        self::$jci_TerrainEvent = true;
    }

    public function initFields_TerrainEvent(): this {
        $this->basicTerrainInfo = \org\allbinary\game\terrain\BasicTerrainInfo::$NULL_BASIC_TERRAIN_INFO;
        return $this;
    }
    public function jinit_TerrainEvent_1(dynamic $basicTerrainInfo): this {
        $this->jinit_AllBinaryEventObject_1($basicTerrainInfo);
        $this->initFields_TerrainEvent();
        $this->setBasicTerrainInfo_1($this->basicTerrainInfo);
        return $this;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("TerrainEvent: \n");
        $stringBuffer->append_1('LayerInterface: ');
        $stringBuffer->append_1($this->basicTerrainInfo->toString_0());
        return $stringBuffer->toString_0();
    }
    public function getBasicTerrainInfo_0(): dynamic {
        return $this->basicTerrainInfo;
    }
    public function setBasicTerrainInfo_1(dynamic $basicTerrainInfo): void {
        $this->basicTerrainInfo = $basicTerrainInfo;
    }
    public function setBasicTerrainInfoForCircularStaticPool_1(dynamic $basicTerrainInfo): void {
        $this->basicTerrainInfo = $basicTerrainInfo;
    }
}

<<__DynamicallyCallable>>
function jclinit_TerrainEvent(): void {
    \org\allbinary\game\terrain\TerrainEvent::jclinit();
}

