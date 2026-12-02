// Generated Code Do Not Modify
namespace org\allbinary\bundle\logic\system\loader;

class CryptServiceFactory extends \java\lang\Object_ implements \org\osgi\framework\ServiceFactory {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $cryptService = null;
    public static bool $jci_CryptServiceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CryptServiceFactory) {
            return;
        }
        self::$jci_CryptServiceFactory = true;
    }

    public function initFields_CryptServiceFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->cryptService = (new \org\allbinary\bundle\logic\system\loader\CryptService())->jinit_CryptService_0();
        return $this;
    }
    public function jinit_CryptServiceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CryptServiceFactory();
        return $this;
    }
    public function getService_2(dynamic $bundle, dynamic $registration): dynamic {
        $this->logUtil->putF_3($this->commonStrings->START, $this, 'getService');
        return $this->cryptService;
    }
    public function ungetService_3(dynamic $bundle, dynamic $registration, dynamic $service): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_CryptServiceFactory(): void {
    \org\allbinary\bundle\logic\system\loader\CryptServiceFactory::jclinit();
}

