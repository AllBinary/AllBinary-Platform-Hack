// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class ClientInformationFactory extends \java\lang\Object_ {
    public static bool $jci_ClientInformationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ClientInformationFactory) {
            return;
        }
        self::$jci_ClientInformationFactory = true;
    }

    public function initFields_ClientInformationFactory(): this {
        return $this;
    }

    public function jinit_ClientInformationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ClientInformationFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $logUtil->putF_3($commonStrings->NOT_IMPLEMENTED, $this, $commonStrings->GET_INSTANCE);
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        return (new \org\allbinary\logic\system\security\licensing\ClientInformation())->jinit_ClientInformation_4($stringUtil->NULL_STRING, $stringUtil->NULL_STRING, $stringUtil->NULL_STRING, $stringUtil->NULL_STRING);
    }
}

<<__DynamicallyCallable>>
function jclinit_ClientInformationFactory(): void {
    \org\allbinary\logic\system\security\licensing\ClientInformationFactory::jclinit();
}

