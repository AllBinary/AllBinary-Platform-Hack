// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class SecondaryPlayerQueueFactory extends \java\lang\Object_ {
    public static bool $jci_SecondaryPlayerQueueFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_SecondaryPlayerQueueFactory) {
            return;
        }
        self::$jci_SecondaryPlayerQueueFactory = true;
        self::$SINGLETON = (new \org\allbinary\media\audio\PlayerQueue())->jinit_PlayerQueue_1(4);
    }

    public function initFields_SecondaryPlayerQueueFactory(): this {
        return $this;
    }

    public function jinit_SecondaryPlayerQueueFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SecondaryPlayerQueueFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_SecondaryPlayerQueueFactory(): void {
    \org\allbinary\media\audio\SecondaryPlayerQueueFactory::jclinit();
}

