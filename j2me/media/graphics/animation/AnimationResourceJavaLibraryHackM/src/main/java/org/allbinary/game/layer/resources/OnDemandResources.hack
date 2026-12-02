// Generated Code Do Not Modify
namespace org\allbinary\game\layer\resources;

class OnDemandResources extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_OnDemandResources = false;
    public static dynamic $NULL_ON_DEMAND_RESOURCES = null;

    public static function jclinit(): void {
        if (self::$jci_OnDemandResources) {
            return;
        }
        self::$jci_OnDemandResources = true;
        self::$NULL_ON_DEMAND_RESOURCES = (new \org\allbinary\game\layer\resources\OnDemandResources())->jinit_OnDemandResources_0();
    }

    public function initFields_OnDemandResources(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OnDemandResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OnDemandResources();
        return $this;
    }
    public function waitFor_0(): void {
    }
    public function init_0(): void {
    }
    public function initAt_5(dynamic $imageCache, dynamic $resourceAnimationInterfaceFactoryInterfaceFactory, int $portion, dynamic $loadingString, int $index): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_OnDemandResources(): void {
    \org\allbinary\game\layer\resources\OnDemandResources::jclinit();
}

