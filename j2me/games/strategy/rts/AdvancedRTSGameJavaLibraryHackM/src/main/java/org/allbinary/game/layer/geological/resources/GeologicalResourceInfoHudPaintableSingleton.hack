// Generated Code Do Not Modify
namespace org\allbinary\game\layer\geological\resources;

class GeologicalResourceInfoHudPaintableSingleton extends \java\lang\Object_ {
    public static bool $jci_GeologicalResourceInfoHudPaintableSingleton = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GeologicalResourceInfoHudPaintableSingleton) {
            return;
        }
        self::$jci_GeologicalResourceInfoHudPaintableSingleton = true;
        self::$instance = (new \org\allbinary\game\layer\geological\resources\GeologicalResourceInfoHudPaintable())->jinit_GeologicalResourceInfoHudPaintable_0();
    }

    public function initFields_GeologicalResourceInfoHudPaintableSingleton(): this {
        return $this;
    }

    public function jinit_GeologicalResourceInfoHudPaintableSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GeologicalResourceInfoHudPaintableSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GeologicalResourceInfoHudPaintableSingleton(): void {
    \org\allbinary\game\layer\geological\resources\GeologicalResourceInfoHudPaintableSingleton::jclinit();
}

