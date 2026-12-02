// Generated Code Do Not Modify
namespace org\allbinary\game\gd\resource;

class GDLazyResources extends \java\lang\Object_ {
    public dynamic $imageResourceWidthArray = null;
    public dynamic $imageResourceHeightArray = null;
    public dynamic $requiredResourcesBeforeLoadingArray = null;
    public static bool $jci_GDLazyResources = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GDLazyResources) {
            return;
        }
        self::$jci_GDLazyResources = true;
        self::$instance = (new \org\allbinary\game\gd\resource\GDLazyResources())->jinit_GDLazyResources_0();
    }

    public function initFields_GDLazyResources(): this {
        $this->imageResourceWidthArray = \JR::arr(vec[]);
        $this->imageResourceHeightArray = \JR::arr(vec[]);
        $this->requiredResourcesBeforeLoadingArray = \JR::arr(vec[]);
        return $this;
    }

    public function jinit_GDLazyResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GDLazyResources();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GDLazyResources(): void {
    \org\allbinary\game\gd\resource\GDLazyResources::jclinit();
}

