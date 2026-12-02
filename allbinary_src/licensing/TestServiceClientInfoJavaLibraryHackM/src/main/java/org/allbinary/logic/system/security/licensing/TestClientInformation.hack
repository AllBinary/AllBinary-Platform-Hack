// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class TestClientInformation extends \org\allbinary\logic\system\security\licensing\AbeClientInformation {
    public static bool $jci_TestClientInformation = false;

    public static function jclinit(): void {
        if (self::$jci_TestClientInformation) {
            return;
        }
        self::$jci_TestClientInformation = true;
    }

    public function initFields_TestClientInformation(): this {
        return $this;
    }
    public function jinit_TestClientInformation_0(): this {
        $this->jinit_AbeClientInformation_4('Test App Name', '0.0.1', 'Test App Name 0.0.1', 'TA');
        $this->initFields_TestClientInformation();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TestClientInformation(): void {
    \org\allbinary\logic\system\security\licensing\TestClientInformation::jclinit();
}

