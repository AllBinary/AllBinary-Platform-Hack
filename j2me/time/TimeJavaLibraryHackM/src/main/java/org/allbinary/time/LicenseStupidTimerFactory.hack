// Generated Code Do Not Modify
namespace org\allbinary\time;

class LicenseStupidTimerFactory extends \java\lang\Object_ {
    public static bool $jci_LicenseStupidTimerFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LicenseStupidTimerFactory) {
            return;
        }
        self::$jci_LicenseStupidTimerFactory = true;
        self::$instance = (new \org\allbinary\time\StupidTimer())->jinit_StupidTimer_0();
    }

    public function initFields_LicenseStupidTimerFactory(): this {
        return $this;
    }

    public function jinit_LicenseStupidTimerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseStupidTimerFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseStupidTimerFactory(): void {
    \org\allbinary\time\LicenseStupidTimerFactory::jclinit();
}

