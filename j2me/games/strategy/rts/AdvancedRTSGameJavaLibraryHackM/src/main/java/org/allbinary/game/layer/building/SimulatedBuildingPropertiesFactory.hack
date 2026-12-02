// Generated Code Do Not Modify
namespace org\allbinary\game\layer\building;

class SimulatedBuildingPropertiesFactory extends \org\allbinary\game\layer\building\BuildingPropertiesFactory {
    public static bool $jci_SimulatedBuildingPropertiesFactory = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_SimulatedBuildingPropertiesFactory) {
            return;
        }
        self::$jci_SimulatedBuildingPropertiesFactory = true;
        self::$instanceC = (new \org\allbinary\game\layer\building\SimulatedBuildingPropertiesFactory())->jinit_SimulatedBuildingPropertiesFactory_0();
    }

    public function initFields_SimulatedBuildingPropertiesFactory(): this {
        return $this;
    }

    public function jinit_SimulatedBuildingPropertiesFactory_0(): this {
        $this->jinit_BuildingPropertiesFactory_0();
        $this->initFields_SimulatedBuildingPropertiesFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function getEfficiencyPerLevel_1(dynamic $buildingLayer): int {
        return 0;
    }
    public function getDamageFloaters_1(dynamic $buildingLayer): dynamic {
        $damageFloaters = \org\allbinary\game\combat\damage\DamageFloaters::getInstance_0();
        $this->damageFloatersPaintableInterface = $damageFloaters;
        return $damageFloaters;
    }
    public function getHealthBar_1(dynamic $buildingLayer): dynamic {
        return \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
    }
    public function getHashtable_0(): dynamic {
        return \org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE;
    }
    public function getTrackingEvent_1(dynamic $buildingLayer): dynamic {
        return (new \org\allbinary\game\tracking\TrackingEvent())->jinit_TrackingEvent_1(\org\allbinary\game\tracking\TrackingEventHandler::getInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_SimulatedBuildingPropertiesFactory(): void {
    \org\allbinary\game\layer\building\SimulatedBuildingPropertiesFactory::jclinit();
}

