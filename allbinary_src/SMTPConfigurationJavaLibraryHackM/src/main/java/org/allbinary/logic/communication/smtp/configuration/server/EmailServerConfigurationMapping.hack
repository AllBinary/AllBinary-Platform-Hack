// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\server;

class EmailServerConfigurationMapping extends \java\lang\Object_ implements \org\allbinary\data\tables\TableMappingInterface {
    public dynamic $emailServerConfigurationInterface = null;
    public static bool $jci_EmailServerConfigurationMapping = false;

    public static function jclinit(): void {
        if (self::$jci_EmailServerConfigurationMapping) {
            return;
        }
        self::$jci_EmailServerConfigurationMapping = true;
    }

    public function initFields_EmailServerConfigurationMapping(): this {
        return $this;
    }
    public function jinit_EmailServerConfigurationMapping_1(dynamic $emailServerConfigurationInterface): this {
        $this->jinit_Object_0();
        $this->initFields_EmailServerConfigurationMapping();
        $this->emailServerConfigurationInterface = $emailServerConfigurationInterface;
        return $this;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$SERVER, $this->emailServerConfigurationInterface->getSmtpServer_0());
        $hashMap->put_2(\org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$ACCOUNT, $this->emailServerConfigurationInterface->getAccountName_0());
        $hashMap->put_2(\org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$PASSWORD, $this->emailServerConfigurationInterface->getPassword_0());
        return $hashMap;
    }
    public function getKey_0(): dynamic {
        return \org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$NAME;
    }
    public function toVector_0(): dynamic {
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $vector->add_1($this->emailServerConfigurationInterface->getSmtpServer_0());
        return $vector;
    }
}

<<__DynamicallyCallable>>
function jclinit_EmailServerConfigurationMapping(): void {
    \org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationMapping::jclinit();
}

