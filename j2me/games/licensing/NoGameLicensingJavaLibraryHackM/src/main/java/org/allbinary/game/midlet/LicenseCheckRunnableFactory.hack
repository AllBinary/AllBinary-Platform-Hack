// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class LicenseCheckRunnableFactory extends \java\lang\Object_ {
    public static bool $jci_LicenseCheckRunnableFactory = false;

    public static function jclinit(): void {
        if (self::$jci_LicenseCheckRunnableFactory) {
            return;
        }
        self::$jci_LicenseCheckRunnableFactory = true;
    }

    public function initFields_LicenseCheckRunnableFactory(): this {
        return $this;
    }

    public function jinit_LicenseCheckRunnableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseCheckRunnableFactory();
        return $this;
    }
    public function getInstance_1(dynamic $specialDemoGameMidlet): dynamic {
        return \org\allbinary\thread\NullABRunnable::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseCheckRunnableFactory(): void {
    \org\allbinary\game\midlet\LicenseCheckRunnableFactory::jclinit();
}

