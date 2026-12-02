// Generated Code Do Not Modify
namespace org\allbinary\time;

class RendererInitializedStupidTimerFactory extends \java\lang\Object_ {
    public static bool $jci_RendererInitializedStupidTimerFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RendererInitializedStupidTimerFactory) {
            return;
        }
        self::$jci_RendererInitializedStupidTimerFactory = true;
        self::$instance = (new \org\allbinary\time\StupidTimer())->jinit_StupidTimer_0();
    }

    public function initFields_RendererInitializedStupidTimerFactory(): this {
        return $this;
    }

    public function jinit_RendererInitializedStupidTimerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RendererInitializedStupidTimerFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_RendererInitializedStupidTimerFactory(): void {
    \org\allbinary\time\RendererInitializedStupidTimerFactory::jclinit();
}

