// Generated Code Do Not Modify
namespace org\allbinary\game\gd\resource;

class GDResources extends \java\lang\Object_ {
    public dynamic $resourceStringArray = null;
    public int $currentLayoutRequiredTotal = 0;
    public static bool $jci_GDResources = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GDResources) {
            return;
        }
        self::$jci_GDResources = true;
        self::$instance = (new \org\allbinary\game\gd\resource\GDResources())->jinit_GDResources_0();
    }

    public function initFields_GDResources(): this {
        $this->resourceStringArray = \JR::arr(vec[]);
        return $this;
    }

    public function jinit_GDResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GDResources();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GDResources(): void {
    \org\allbinary\game\gd\resource\GDResources::jclinit();
}

