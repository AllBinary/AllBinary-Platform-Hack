// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\user\event;

class UserEmailEventListenerFactory extends \java\lang\Object_ {
    public static bool $jci_UserEmailEventListenerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_UserEmailEventListenerFactory) {
            return;
        }
        self::$jci_UserEmailEventListenerFactory = true;
    }

    public function initFields_UserEmailEventListenerFactory(): this {
        return $this;
    }
    public function jinit_UserEmailEventListenerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailEventListenerFactory();
        return $this;
    }
    public static function getInstance_3(dynamic $abeClientInformation, dynamic $userEmailEventConfigurationInterface, dynamic $userInterface): dynamic {
        $params = \JR::newArray(1, null);
        $classes = \JR::newArray(1, null);
        $classes->a[0] = \JR::classOf('\org\allbinary\business\user\UserInterface');
        $params->a[0] = $userInterface;
        return \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_4($abeClientInformation, $userEmailEventConfigurationInterface->getEventListenerClassPath_0(), $classes, $params);
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailEventListenerFactory(): void {
    \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventListenerFactory::jclinit();
}

