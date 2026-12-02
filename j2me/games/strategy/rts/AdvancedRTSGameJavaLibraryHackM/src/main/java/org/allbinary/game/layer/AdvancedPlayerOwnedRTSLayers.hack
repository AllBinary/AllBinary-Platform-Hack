// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class AdvancedPlayerOwnedRTSLayers extends \org\allbinary\game\layer\PlayerOwnedRTSLayers {
    public dynamic $unitsList = null;
    public dynamic $waypointsList = null;
    public dynamic $buildingList = null;
    public dynamic $baseList = null;
    public dynamic $garrisonList = null;
    public dynamic $houseList = null;
    public dynamic $labList = null;
    public dynamic $factoryList = null;
    public static bool $jci_AdvancedPlayerOwnedRTSLayers = false;

    public static function jclinit(): void {
        if (self::$jci_AdvancedPlayerOwnedRTSLayers) {
            return;
        }
        self::$jci_AdvancedPlayerOwnedRTSLayers = true;
    }

    public function initFields_AdvancedPlayerOwnedRTSLayers(): this {
        $this->unitsList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->waypointsList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->buildingList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->baseList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->garrisonList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->houseList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->labList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->factoryList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_AdvancedPlayerOwnedRTSLayers_0(): this {
        $this->jinit_PlayerOwnedRTSLayers_0();
        $this->initFields_AdvancedPlayerOwnedRTSLayers();
        return $this;
    }
    public function addUnit_1(dynamic $rtsLayer): void {
        $this->unitsList->add_1($rtsLayer);
        $this->rtsLayerList->add_1($rtsLayer);
    }
    public function addWaypoint_1(dynamic $rtsLayer): void {
        $this->waypointsList->add_1($rtsLayer);
        $this->rtsLayerList->add_1($rtsLayer);
    }
    public function addBase_1(dynamic $rtsLayer): void {
        $this->baseList->add_1($rtsLayer);
        $this->buildingList->add_1($rtsLayer);
        $this->rtsLayerList->add_1($rtsLayer);
    }
    public function addGarrison_1(dynamic $rtsLayer): void {
        $this->garrisonList->add_1($rtsLayer);
        $this->buildingList->add_1($rtsLayer);
        $this->rtsLayerList->add_1($rtsLayer);
    }
    public function addHouse_1(dynamic $rtsLayer): void {
        $this->houseList->add_1($rtsLayer);
        $this->buildingList->add_1($rtsLayer);
        $this->rtsLayerList->add_1($rtsLayer);
    }
    public function addLab_1(dynamic $rtsLayer): void {
        $this->labList->add_1($rtsLayer);
        $this->buildingList->add_1($rtsLayer);
        $this->rtsLayerList->add_1($rtsLayer);
    }
    public function addFactory_1(dynamic $rtsLayer): void {
        $this->factoryList->add_1($rtsLayer);
        $this->buildingList->add_1($rtsLayer);
        $this->rtsLayerList->add_1($rtsLayer);
    }
    public function removeUnit_1(dynamic $gameLayer): void {
        $this->unitsList->remove_1($gameLayer);
        $this->rtsLayerList->remove_1($gameLayer);
    }
    public function removeWaypoint_1(dynamic $gameLayer): void {
        $this->waypointsList->remove_1($gameLayer);
        $this->rtsLayerList->remove_1($gameLayer);
    }
    public function getUnitsList_0(): dynamic {
        return $this->unitsList;
    }
    public function getWaypointsList_0(): dynamic {
        return $this->waypointsList;
    }
    public function getBaseList_0(): dynamic {
        return $this->baseList;
    }
    public function getGarrisonList_0(): dynamic {
        return $this->garrisonList;
    }
    public function getHouseList_0(): dynamic {
        return $this->houseList;
    }
    public function getLabList_0(): dynamic {
        return $this->labList;
    }
    public function getFactoryList_0(): dynamic {
        return $this->factoryList;
    }
    public function getTotalBuildings_0(): int {
        return \JR::i32(\JR::i32(\JR::i32(\JR::i32($this->baseList->size_0() + $this->garrisonList->size_0()) + $this->houseList->size_0()) + $this->labList->size_0()) + $this->factoryList->size_0());
    }
    public function removeBuilding_1(dynamic $layerInterface): void {
        $this->buildingList->add_1($layerInterface);
        if ($this->getBaseList_0()->remove_1($layerInterface)) {
            $this->rtsLayerList->remove_1($layerInterface);
        } else if ($this->getFactoryList_0()->remove_1($layerInterface)) {
            $this->rtsLayerList->remove_1($layerInterface);
        } else if ($this->getGarrisonList_0()->remove_1($layerInterface)) {
            $this->rtsLayerList->remove_1($layerInterface);
        } else if ($this->getLabList_0()->remove_1($layerInterface)) {
            $this->rtsLayerList->remove_1($layerInterface);
        } else if ($this->getHouseList_0()->remove_1($layerInterface)) {
            $this->rtsLayerList->remove_1($layerInterface);
        }
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(parent::toString_0());
        $stringBuffer->append_1(' Bases: ');
        $stringBuffer->appendint_1($this->getBaseList_0()->size_0());
        $stringBuffer->append_1(' Factory: ');
        $stringBuffer->appendint_1($this->getFactoryList_0()->size_0());
        $stringBuffer->append_1(' Garrison: ');
        $stringBuffer->appendint_1($this->getGarrisonList_0()->size_0());
        $stringBuffer->append_1(' Labs: ');
        $stringBuffer->appendint_1($this->getLabList_0()->size_0());
        $stringBuffer->append_1(' Houses: ');
        $stringBuffer->appendint_1($this->getHouseList_0()->size_0());
        $stringBuffer->append_1(' Waypoints: ');
        $stringBuffer->appendint_1($this->getWaypointsList_0()->size_0());
        $stringBuffer->append_1(' Units: ');
        $stringBuffer->appendint_1($this->getUnitsList_0()->size_0());
        return $stringBuffer->toString_0();
    }
    public function getBuildingList_0(): dynamic {
        return $this->buildingList;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvancedPlayerOwnedRTSLayers(): void {
    \org\allbinary\game\layer\AdvancedPlayerOwnedRTSLayers::jclinit();
}

