// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class SpecialDemoGameMidlet extends \org\allbinary\game\midlet\DemoGameMidlet {
    public static bool $jci_SpecialDemoGameMidlet = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialDemoGameMidlet) {
            return;
        }
        self::$jci_SpecialDemoGameMidlet = true;
    }

    public function initFields_SpecialDemoGameMidlet(): this {
        return $this;
    }
    public function jinit_SpecialDemoGameMidlet_4(dynamic $clientInformationFactory, dynamic $licenseLoadingType, dynamic $demoSetupFactory, dynamic $licenseCheckRunnableFactory): this {
        $this->jinit_DemoGameMidlet_1($clientInformationFactory);
        $this->initFields_SpecialDemoGameMidlet();
        return $this;
    }
    public function initView_0(): void {
    }
    public function preInit_0(): void {
        (new \org\allbinary\logic\system\security\licensing\LicenseServerInitFileUtil())->jinit_LicenseServerInitFileUtil_0()->init_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialDemoGameMidlet(): void {
    \org\allbinary\game\midlet\SpecialDemoGameMidlet::jclinit();
}

