// Generated Code Do Not Modify
namespace org\allbinary\game\tick;

class NullTickable extends \java\lang\Object_ implements \org\allbinary\game\tick\TickableInterface {
    public dynamic $NAME = null;
    public static bool $jci_NullTickable = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NullTickable) {
            return;
        }
        self::$jci_NullTickable = true;
        self::$SINGLETON = (new \org\allbinary\game\tick\NullTickable())->jinit_NullTickable_0();
    }

    public function initFields_NullTickable(): this {
        $this->NAME = 'NulLTickable';
        return $this;
    }

    public function jinit_NullTickable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullTickable();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function processTick_1(dynamic $allBinaryLayerManager): void {
    }
    public function getName_0(): dynamic {
        return $this->NAME;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullTickable(): void {
    \org\allbinary\game\tick\NullTickable::jclinit();
}

