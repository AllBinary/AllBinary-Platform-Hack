// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront;

class StoreFrontData extends \java\lang\Object_ {
    public dynamic $CANCEL = null;
    public dynamic $SELECT = null;
    public dynamic $INSTALL = null;
    public dynamic $INSTALL_COMPLETE = null;
    public dynamic $NAME = null;
    public dynamic $CURRENTHOSTNAME = null;
    public dynamic $CURRENTHOSTNAMEPATH = null;
    public dynamic $CURRENTHOMEHOSTNAME = null;
    public dynamic $CURRENTHOMEHOSTNAMEPATH = null;
    public dynamic $HOMEHOSTNAME = null;
    public dynamic $HOMEHOSTNAMEPATH = null;
    public dynamic $HOSTNAME = null;
    public dynamic $HOSTNAMEPATH = null;
    public dynamic $TESTHOMEHOSTNAME = null;
    public dynamic $TESTHOMEHOSTNAMEPATH = null;
    public dynamic $TESTHOSTNAME = null;
    public dynamic $TESTHOSTNAMEPATH = null;
    public dynamic $IMAGEPATH = null;
    public dynamic $STATICPATH = null;
    public dynamic $CATEGORYPATH = null;
    public dynamic $INVENTORYCONTROL = null;
    public dynamic $CONFIGURATION = null;
    public dynamic $SUBSTORES = null;
    public dynamic $TAGLOCATION = null;
    public dynamic $PACKAGELOCATION = null;
    public dynamic $FTP = null;
    public dynamic $FTPPATH = null;
    public dynamic $FTPUSERNAME = null;
    public dynamic $FTPPASSWORD = null;
    public dynamic $TESTFTP = null;
    public dynamic $TESTFTPPATH = null;
    public dynamic $TESTFTPUSERNAME = null;
    public dynamic $TESTFTPPASSWORD = null;
    public dynamic $SELECTSTORENAME = null;
    public static bool $jci_StoreFrontData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontData) {
            return;
        }
        self::$jci_StoreFrontData = true;
        self::$instance = (new \org\allbinary\business\context\modules\storefront\StoreFrontData())->jinit_StoreFrontData_0();
    }

    public function initFields_StoreFrontData(): this {
        $this->CANCEL = 'Cancel Store Front';
        $this->SELECT = 'Select Store Front';
        $this->INSTALL = 'Install Store Front';
        $this->INSTALL_COMPLETE = 'Install Store Front Complete';
        $this->NAME = 'STOREFRONT_NAME';
        $this->CURRENTHOSTNAME = 'STOREFRONT_CURRENTHOSTNAME';
        $this->CURRENTHOSTNAMEPATH = 'STOREFRONT_CURRENTHOSTNAMEPATH';
        $this->CURRENTHOMEHOSTNAME = 'STOREFRONT_CURRENTHOMEHOSTNAME';
        $this->CURRENTHOMEHOSTNAMEPATH = 'STOREFRONT_CURRENTHOMEHOSTNAMEPATH';
        $this->HOMEHOSTNAME = 'STOREFRONT_HOMEHOSTNAME';
        $this->HOMEHOSTNAMEPATH = 'STOREFRONT_HOMEHOSTNAMEPATH';
        $this->HOSTNAME = 'STOREFRONT_HOSTNAME';
        $this->HOSTNAMEPATH = 'STOREFRONT_HOSTNAMEPATH';
        $this->TESTHOMEHOSTNAME = 'STOREFRONT_TESTHOMEHOSTNAME';
        $this->TESTHOMEHOSTNAMEPATH = 'STOREFRONT_TESTHOMEHOSTNAMEPATH';
        $this->TESTHOSTNAME = 'STOREFRONT_TESTHOSTNAME';
        $this->TESTHOSTNAMEPATH = 'STOREFRONT_TESTHOSTNAMEPATH';
        $this->IMAGEPATH = 'STOREFRONT_IMAGEPATH';
        $this->STATICPATH = 'STOREFRONT_STATICPATH';
        $this->CATEGORYPATH = 'STOREFRONT_CATEGORYPATH';
        $this->INVENTORYCONTROL = 'STOREFRONT_INVENTORYCONTROL';
        $this->CONFIGURATION = 'STOREFRONT_CONFIGURATION';
        $this->SUBSTORES = 'STOREFRONT_SUBSTORES';
        $this->TAGLOCATION = 'STOREFRONT_TAGLOCATION';
        $this->PACKAGELOCATION = 'STOREFRONT_PACKAGELOCATION';
        $this->FTP = 'STOREFRONT_FTP';
        $this->FTPPATH = 'STOREFRONT_FTPPATH';
        $this->FTPUSERNAME = 'STOREFRONT_FTPUSERNAME';
        $this->FTPPASSWORD = 'STOREFRONT_FTPPASSWORD';
        $this->TESTFTP = 'STOREFRONT_TESTFTP';
        $this->TESTFTPPATH = 'STOREFRONT_TESTFTPPATH';
        $this->TESTFTPUSERNAME = 'STOREFRONT_TESTFTPUSERNAME';
        $this->TESTFTPPASSWORD = 'STOREFRONT_TESTFTPPASSWORD';
        $this->SELECTSTORENAME = 'STOREFRONT_SELECTSTORENAME';
        return $this;
    }

    public function jinit_StoreFrontData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontData(): void {
    \org\allbinary\business\context\modules\storefront\StoreFrontData::jclinit();
}

