// Generated Code Do Not Modify
namespace org\allbinary\game\layer\resources;

class OnDemandResourcesFactory extends \java\lang\Object_ {
    public static bool $jci_OnDemandResourcesFactory = false;

    public static function jclinit(): void {
        if (self::$jci_OnDemandResourcesFactory) {
            return;
        }
        self::$jci_OnDemandResourcesFactory = true;
    }

    public function initFields_OnDemandResourcesFactory(): this {
        return $this;
    }

    public function jinit_OnDemandResourcesFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OnDemandResourcesFactory();
        return $this;
    }
    public function size_0(): int {
        return 0;
    }
    public function remove_1(int $layerId): dynamic {
        return \org\allbinary\game\layer\resources\OnDemandResources::$NULL_ON_DEMAND_RESOURCES;
    }
}

<<__DynamicallyCallable>>
function jclinit_OnDemandResourcesFactory(): void {
    \org\allbinary\game\layer\resources\OnDemandResourcesFactory::jclinit();
}

