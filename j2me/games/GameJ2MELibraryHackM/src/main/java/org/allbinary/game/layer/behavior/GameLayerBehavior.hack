// Generated Code Do Not Modify
namespace org\allbinary\game\layer\behavior;

class GameLayerBehavior extends \java\lang\Object_ {
    public static bool $jci_GameLayerBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_GameLayerBehavior) {
            return;
        }
        self::$jci_GameLayerBehavior = true;
    }

    public function initFields_GameLayerBehavior(): this {
        return $this;
    }

    public function jinit_GameLayerBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameLayerBehavior();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameLayerBehavior(): void {
    \org\allbinary\game\layer\behavior\GameLayerBehavior::jclinit();
}

