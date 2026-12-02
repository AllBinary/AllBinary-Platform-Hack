// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\info;

class AdminEmailInfo extends \org\allbinary\logic\communication\smtp\info\BasicEmailInfo {
    public dynamic $logUtil = null;
    public static bool $jci_AdminEmailInfo = false;

    public static function jclinit(): void {
        if (self::$jci_AdminEmailInfo) {
            return;
        }
        self::$jci_AdminEmailInfo = true;
    }

    public function initFields_AdminEmailInfo(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AdminEmailInfo_2(dynamic $subject, dynamic $textBody): this {
        $this->jinit_BasicEmailInfo_2($subject, $textBody);
        $this->initFields_AdminEmailInfo();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->putF_3($commonStrings->START, $this, $commonStrings->CONSTRUCTOR);
        }
        $this->init_0();
        return $this;
    }
    public function init_0(): void {
        $adminConfigurationInterface = (new \org\allbinary\business\user\modules\admin\configuration\AdminConfiguration())->jinit_AdminConfiguration_0();
        $contextConfigurationInterface = $adminConfigurationInterface->getContextConfigurationInterface_0();
        $emailServerConfigurationInterface = $contextConfigurationInterface->getEmailServerConfigurationInterface_0();
        $this->setEmailServerConfigurationInterface_1($emailServerConfigurationInterface);
    }
}

<<__DynamicallyCallable>>
function jclinit_AdminEmailInfo(): void {
    \org\allbinary\logic\communication\smtp\info\AdminEmailInfo::jclinit();
}

