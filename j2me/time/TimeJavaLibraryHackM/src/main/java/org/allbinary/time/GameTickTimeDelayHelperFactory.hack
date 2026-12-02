// Generated Code Do Not Modify
namespace org\allbinary\time;

class GameTickTimeDelayHelperFactory extends \java\lang\Object_ {
    public static bool $jci_GameTickTimeDelayHelperFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameTickTimeDelayHelperFactory) {
            return;
        }
        self::$jci_GameTickTimeDelayHelperFactory = true;
        self::$instance = (new \org\allbinary\time\GameTickTimeDelayHelper())->jinit_GameTickTimeDelayHelper_1(-1);
    }

    public function initFields_GameTickTimeDelayHelperFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GameTickTimeDelayHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameTickTimeDelayHelperFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameTickTimeDelayHelperFactory(): void {
    \org\allbinary\time\GameTickTimeDelayHelperFactory::jclinit();
}

