// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class RTSLayer2LogHelper extends \java\lang\Object_ {
    public static bool $jci_RTSLayer2LogHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RTSLayer2LogHelper) {
            return;
        }
        self::$jci_RTSLayer2LogHelper = true;
        self::$instance = (new \org\allbinary\game\layer\RTSLayer2LogHelper())->jinit_RTSLayer2LogHelper_0();
    }

    public function initFields_RTSLayer2LogHelper(): this {
        return $this;
    }

    public function jinit_RTSLayer2LogHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RTSLayer2LogHelper();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function steeringUp_1(dynamic $pathFindingLayerInterface): void {
    }
    public function steeringFireOrStop_1(dynamic $pathFindingLayerInterface): void {
    }
    public function buildingAbove_1(dynamic $pathFindingLayerInterface): void {
    }
    public function buildingChaseLeft_2(dynamic $pathFindingLayerInterface, int $angle): void {
    }
    public function buildingChaseRight_2(dynamic $pathFindingLayerInterface, int $angle): void {
    }
    public function buildingDown_1(dynamic $pathFindingLayerInterface): void {
    }
    public function buildingChaseDown_2(dynamic $pathFindingLayerInterface, int $angle): void {
    }
    public function buildingChaseUp_2(dynamic $pathFindingLayerInterface, int $angle): void {
    }
    public function buildingLeft_0(): void {
    }
    public function buildingRight_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayer2LogHelper(): void {
    \org\allbinary\game\layer\RTSLayer2LogHelper::jclinit();
}

