// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicTextEmailHelper extends \admin\taghelpers\TagHelper {
    public dynamic $abeClientInformation = null;
    public dynamic $hashMap = null;
    public dynamic $pageContext = null;
    public static bool $jci_BasicTextEmailHelper = false;

    public static function jclinit(): void {
        if (self::$jci_BasicTextEmailHelper) {
            return;
        }
        self::$jci_BasicTextEmailHelper = true;
    }

    public function initFields_BasicTextEmailHelper(): this {
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_BasicTextEmailHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_BasicTextEmailHelper();
        $this->pageContext = $pageContext;
        $this->hashMap = $hashMap;
        return $this;
    }
    public function send_0(): void {
        $adminEmailSubject = $this->hashMap->get_1('Subject');
        $adminEmailTextBody = $this->hashMap->get_1('Body');
        $adminBasicEmailInfo = (new \org\allbinary\logic\communication\smtp\info\AdminEmailInfo())->jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody);
        $adminEmailInfo = (new \org\allbinary\logic\communication\smtp\info\EmailInfo())->jinit_EmailInfo_1($adminBasicEmailInfo);
        $adminUserEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\AdminUserEmailEventHandlerSingletons::getInstance_0()->getInstance_2($this->abeClientInformation, \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$INSTALLER);
        $adminUserEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$INSTALLER, $adminEmailInfo);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicTextEmailHelper(): void {
    \admin\taghelpers\BasicTextEmailHelper::jclinit();
}

