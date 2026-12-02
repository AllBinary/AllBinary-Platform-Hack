// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\event\handler\factory;

class StoreAdminUserEmailEventHandlerSingletons extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $userEmailEventHandlerHashMap = null;
    public static bool $jci_StoreAdminUserEmailEventHandlerSingletons = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreAdminUserEmailEventHandlerSingletons) {
            return;
        }
        self::$jci_StoreAdminUserEmailEventHandlerSingletons = true;
        self::$instance = (new \org\allbinary\logic\communication\smtp\event\handler\factory\StoreAdminUserEmailEventHandlerSingletons())->jinit_StoreAdminUserEmailEventHandlerSingletons_0();
    }

    public function initFields_StoreAdminUserEmailEventHandlerSingletons(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->userEmailEventHandlerHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StoreAdminUserEmailEventHandlerSingletons_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreAdminUserEmailEventHandlerSingletons();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function getInstance_3(dynamic $userEmailEventNameData, dynamic $abeClientInformation, dynamic $storeFrontInterface): dynamic {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->GET_INSTANCE);
        }
        $userEmailEventHandler = $this->userEmailEventHandlerHashMap->get_1($userEmailEventNameData);
        if (($userEmailEventHandler === null)) {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
                $this->logUtil->putF_3('Creating New Named UserEmailEventHandler', $this, $this->commonStrings->GET_INSTANCE);
            }
            $userVector = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->getStoreManagers_1($storeFrontInterface);
            $newUserEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\EmailEventHandlerUtil::getInstance_0()->getEventHandler_3($abeClientInformation, $userEmailEventNameData, $userVector);
            $this->userEmailEventHandlerHashMap->put_2($userEmailEventNameData, $newUserEmailEventHandler);
            return $newUserEmailEventHandler;
        } else {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
                $this->logUtil->putF_3('Returning existing UserEmailEventHandler', $this, $this->commonStrings->GET_INSTANCE);
            }
            return $userEmailEventHandler;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreAdminUserEmailEventHandlerSingletons(): void {
    \org\allbinary\logic\communication\smtp\event\handler\factory\StoreAdminUserEmailEventHandlerSingletons::jclinit();
}

