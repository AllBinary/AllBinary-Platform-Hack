// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class RTSLayer2SelectedLogHelper extends \org\allbinary\game\layer\RTSLayer2LogHelper {
    public dynamic $logUtil = null;
    public dynamic $TRACK_TO_FIRE_OR_MOVE = null;
    public dynamic $BUILDING_CHASE = null;
    public static bool $jci_RTSLayer2SelectedLogHelper = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_RTSLayer2SelectedLogHelper) {
            return;
        }
        self::$jci_RTSLayer2SelectedLogHelper = true;
        self::$instanceC = (new \org\allbinary\game\layer\RTSLayer2SelectedLogHelper())->jinit_RTSLayer2SelectedLogHelper_0();
    }

    public function initFields_RTSLayer2SelectedLogHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->TRACK_TO_FIRE_OR_MOVE = 'trackTo:fireOrMove';
        $this->BUILDING_CHASE = 'buildingChase';
        return $this;
    }

    public function jinit_RTSLayer2SelectedLogHelper_0(): this {
        $this->jinit_RTSLayer2LogHelper_0();
        $this->initFields_RTSLayer2SelectedLogHelper();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function steeringUp_1(dynamic $pathFindingLayerInterface): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' steering - Up')->toString_0(), $this, $this->TRACK_TO_FIRE_OR_MOVE);
    }
    public function steeringFireOrStop_1(dynamic $pathFindingLayerInterface): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' steering - Fire/All Stop')->toString_0(), $this, $this->TRACK_TO_FIRE_OR_MOVE);
    }
    public function buildingAbove_1(dynamic $pathFindingLayerInterface): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' Building Above')->toString_0(), $this, $this->BUILDING_CHASE);
    }
    public function buildingChaseLeft_2(dynamic $pathFindingLayerInterface, int $angle): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' steering - Going Left: ')->appendint_1($angle)->toString_0(), $this, $this->BUILDING_CHASE);
    }
    public function buildingChaseRight_2(dynamic $pathFindingLayerInterface, int $angle): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' steering - Going Right: ')->appendint_1($angle)->toString_0(), $this, $this->BUILDING_CHASE);
    }
    public function buildingDown_1(dynamic $pathFindingLayerInterface): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' Building Below')->toString_0(), $this, $this->BUILDING_CHASE);
    }
    public function buildingChaseDown_2(dynamic $pathFindingLayerInterface, int $angle): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' steering - Going Down: ')->appendint_1($angle)->toString_0(), $this, $this->BUILDING_CHASE);
    }
    public function buildingChaseUp_2(dynamic $pathFindingLayerInterface, int $angle): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' steering - Going Up: ')->appendint_1($angle)->toString_0(), $this, $this->BUILDING_CHASE);
    }
    public function buildingLeft_1(dynamic $pathFindingLayerInterface): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' Building Left')->toString_0(), $this, $this->BUILDING_CHASE);
    }
    public function buildingRight_1(dynamic $pathFindingLayerInterface): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($pathFindingLayerInterface->getName_0())->append_1(' Building Right')->toString_0(), $this, $this->BUILDING_CHASE);
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayer2SelectedLogHelper(): void {
    \org\allbinary\game\layer\RTSLayer2SelectedLogHelper::jclinit();
}

