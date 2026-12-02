// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class LicenseInitInfoUtil extends \java\lang\Object_ {
    public dynamic $INITFILENAME = null;
    public dynamic $ABOUT = null;
    public dynamic $PRIVACY_POLICY = null;
    public dynamic $OFFICIAL_ALLBINARY_SERVICES_SERVER = null;
    public static bool $jci_LicenseInitInfoUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LicenseInitInfoUtil) {
            return;
        }
        self::$jci_LicenseInitInfoUtil = true;
        self::$instance = (new \org\allbinary\business\init\LicenseInitInfoUtil())->jinit_LicenseInitInfoUtil_0();
    }

    public function initFields_LicenseInitInfoUtil(): this {
        $this->INITFILENAME = 'licenseinitdata.dat';
        $this->ABOUT = 'about';
        $this->PRIVACY_POLICY = 'privacy_policy';
        $this->OFFICIAL_ALLBINARY_SERVICES_SERVER = 'https://services.allbinary.com/LicServ/serverssl.php';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setFilePath_1(dynamic $filePath): void {
    }
    public function jinit_LicenseInitInfoUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseInitInfoUtil();
        return $this;
    }
    public function write_1(dynamic $initData): void {
    }
    public function read_0(): dynamic {
        return $this->readAgain_1(0);
    }
    public function readAgain_1(int $initializeCounter): dynamic {
        $licenseInitInfo = (new \org\allbinary\business\init\LicenseInitInfo())->jinit_LicenseInitInfo_0();
        $licenseInitInfo->clearServers_0();
        $licenseInitInfo->addServer_1($this->OFFICIAL_ALLBINARY_SERVICES_SERVER);
        return $licenseInitInfo;
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseInitInfoUtil(): void {
    \org\allbinary\business\init\LicenseInitInfoUtil::jclinit();
}

