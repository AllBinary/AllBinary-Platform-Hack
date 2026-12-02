// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class AbeClientInformationData extends \java\lang\Object_ {
    public dynamic $KEY = null;
    public dynamic $NAME = null;
    public dynamic $VERSION = null;
    public dynamic $SPECIALNAME = null;
    public dynamic $LICENSEID = null;
    public dynamic $LICENSE_TYPE = null;
    public dynamic $PREVIOUSLICENSEID = null;
    public dynamic $OSNAME = null;
    public dynamic $OSARCH = null;
    public dynamic $OSVERSION = null;
    public dynamic $OS = null;
    public dynamic $HARDWARE = null;
    public dynamic $LICENSESERVERS = null;
    public dynamic $NEWLICENSE = null;
    public dynamic $ISNEW = null;
    public dynamic $SPECIAL = null;
    public static bool $jci_AbeClientInformationData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AbeClientInformationData) {
            return;
        }
        self::$jci_AbeClientInformationData = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\AbeClientInformationData())->jinit_AbeClientInformationData_0();
    }

    public function initFields_AbeClientInformationData(): this {
        $this->KEY = 'KEY';
        $this->NAME = 'NAME';
        $this->VERSION = 'VERSION';
        $this->SPECIALNAME = 'SPECIALNAME';
        $this->LICENSEID = 'LICENSEID';
        $this->LICENSE_TYPE = 'LICENSETYPE';
        $this->PREVIOUSLICENSEID = 'PREVIOUSLICENSEID';
        $this->OSNAME = 'OSNAME';
        $this->OSARCH = 'OSARCH';
        $this->OSVERSION = 'OSVERSION';
        $this->OS = 'OS';
        $this->HARDWARE = 'HARDWARE';
        $this->LICENSESERVERS = 'LICENSESERVERS';
        $this->NEWLICENSE = 'NEWLICENSE';
        $this->ISNEW = 'ISNEW';
        $this->SPECIAL = 'SPECIAL';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AbeClientInformationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbeClientInformationData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbeClientInformationData(): void {
    \org\allbinary\logic\system\security\licensing\AbeClientInformationData::jclinit();
}

