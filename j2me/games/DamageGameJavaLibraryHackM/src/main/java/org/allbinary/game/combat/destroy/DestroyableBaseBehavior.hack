// Generated Code Do Not Modify
namespace org\allbinary\game\combat\destroy;

class DestroyableBaseBehavior extends \java\lang\Object_ implements \org\allbinary\game\combat\destroy\DestroyableInterface {
    public static bool $jci_DestroyableBaseBehavior = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DestroyableBaseBehavior) {
            return;
        }
        self::$jci_DestroyableBaseBehavior = true;
        self::$instance = (new \org\allbinary\game\combat\destroy\DestroyableBaseBehavior())->jinit_DestroyableBaseBehavior_0();
    }

    public function initFields_DestroyableBaseBehavior(): this {
        return $this;
    }

    public function jinit_DestroyableBaseBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DestroyableBaseBehavior();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getName_0(): dynamic {
        return \JR::getClass($this)->getName_0();
    }
    public function isDestroyed_0(): bool {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(\org\allbinary\string\CommonStrings::getInstance_0()->NOT_IMPLEMENTED));
    }
    public function setDestroyed_1(bool $destroyed): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_DestroyableBaseBehavior(): void {
    \org\allbinary\game\combat\destroy\DestroyableBaseBehavior::jclinit();
}

