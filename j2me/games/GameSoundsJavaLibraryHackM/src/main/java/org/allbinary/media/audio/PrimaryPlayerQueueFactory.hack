// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class PrimaryPlayerQueueFactory extends \java\lang\Object_ {
    public static bool $jci_PrimaryPlayerQueueFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_PrimaryPlayerQueueFactory) {
            return;
        }
        self::$jci_PrimaryPlayerQueueFactory = true;
        self::$SINGLETON = (new \org\allbinary\media\audio\PlayerQueue())->jinit_PlayerQueue_1(4);
    }

    public function initFields_PrimaryPlayerQueueFactory(): this {
        return $this;
    }

    public function jinit_PrimaryPlayerQueueFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PrimaryPlayerQueueFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_PrimaryPlayerQueueFactory(): void {
    \org\allbinary\media\audio\PrimaryPlayerQueueFactory::jclinit();
}

