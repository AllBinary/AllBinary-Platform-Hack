// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class LicensedDemoSetupFactory extends \java\lang\Object_ {
    public static bool $jci_LicensedDemoSetupFactory = false;

    public static function jclinit(): void {
        if (self::$jci_LicensedDemoSetupFactory) {
            return;
        }
        self::$jci_LicensedDemoSetupFactory = true;
    }

    public function initFields_LicensedDemoSetupFactory(): this {
        return $this;
    }

    public function jinit_LicensedDemoSetupFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicensedDemoSetupFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\game\midlet\DemoSetup())->jinit_DemoSetup_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_LicensedDemoSetupFactory(): void {
    \org\allbinary\game\midlet\LicensedDemoSetupFactory::jclinit();
}

