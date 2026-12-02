// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\event;

class UserEmailEventNameData extends \java\lang\Object_ {
    public int $eventNameId = 0;
    public dynamic $eventHandlerName = null;
    public static bool $jci_UserEmailEventNameData = false;
    public static dynamic $userNameEvenNameHashMap = null;
    public static int $nextId = 0;
    public static dynamic $INSTALLER = null;
    public static dynamic $EXCEPTION = null;
    public static dynamic $LOGGEDEXCEPTION = null;
    public static dynamic $ERROR = null;
    public static dynamic $OUTOFMEMORY = null;
    public static dynamic $ADMINGENERATINGSTATICPAGES = null;
    public static dynamic $STOREERROROCCURRED = null;
    public static dynamic $STOREOUTOFMEMORY = null;
    public static dynamic $STORECREATED = null;
    public static dynamic $STOREOPENED = null;
    public static dynamic $STORECLOSED = null;
    public static dynamic $STOREGENERATINGSTATICPAGES = null;
    public static dynamic $PRODUCTISOUT = null;
    public static dynamic $PRODUCTISAVAILABLE = null;
    public static dynamic $PRODUCTISOLD = null;
    public static dynamic $PRODUCTISONSALE = null;
    public static dynamic $PRODUCTSALEISOVER = null;
    public static dynamic $ORDERPREPROCESSING = null;
    public static dynamic $ORDERPROCESSING = null;
    public static dynamic $ORDERCANCELLED = null;
    public static dynamic $ORDERPARTIALLYSHIPPED = null;
    public static dynamic $ORDERSHIPPED = null;
    public static dynamic $QUOTEREQUEST = null;
    public static dynamic $NEWPASSWORD = null;

    public static function jclinit(): void {
        if (self::$jci_UserEmailEventNameData) {
            return;
        }
        self::$jci_UserEmailEventNameData = true;
        self::$userNameEvenNameHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        self::$INSTALLER = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Installer');
        self::$EXCEPTION = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Exception');
        self::$LOGGEDEXCEPTION = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Logged Exception');
        self::$ERROR = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Error');
        self::$OUTOFMEMORY = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Out Of Memory Error');
        self::$ADMINGENERATINGSTATICPAGES = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Admin Generating Static Pages');
        self::$STOREERROROCCURRED = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Store Error Occurred');
        self::$STOREOUTOFMEMORY = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Store Out Of Memory Error');
        self::$STORECREATED = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Store Created');
        self::$STOREOPENED = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Store Opened');
        self::$STORECLOSED = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Store Closed');
        self::$STOREGENERATINGSTATICPAGES = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Store Generating Static Pages');
        self::$PRODUCTISOUT = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Product Is Out');
        self::$PRODUCTISAVAILABLE = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Product Is Available');
        self::$PRODUCTISOLD = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Product Is Old');
        self::$PRODUCTISONSALE = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Product Is On Sale');
        self::$PRODUCTSALEISOVER = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Product Sale Is Over');
        self::$ORDERPREPROCESSING = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$PREPROCESSING);
        self::$ORDERPROCESSING = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$PROCESSING);
        self::$ORDERCANCELLED = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$CANCELLED);
        self::$ORDERPARTIALLYSHIPPED = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$PARTIALLYSHIPPED);
        self::$ORDERSHIPPED = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPED);
        self::$QUOTEREQUEST = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('Quote Request');
        self::$NEWPASSWORD = (new \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData())->jinit_UserEmailEventNameData_1('New Password');
    }

    public function initFields_UserEmailEventNameData(): this {
        return $this;
    }
    public function jinit_UserEmailEventNameData_1(dynamic $eventHandlerName): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailEventNameData();
        $this->eventHandlerName = $eventHandlerName;
        $this->initNextId_0();
        self::$userNameEvenNameHashMap->put_2($this->eventHandlerName, $this);
        return $this;
    }
    public function initNextId_0(): void {
        $this->eventNameId = self::$nextId;
        self::$nextId = \JR::i32(self::$nextId + 1);
    }
    public function isEvent_1(dynamic $userEmailEventNameString): bool {
        return self::$userNameEvenNameHashMap->containsKey_1($userEmailEventNameString);
    }
    public static function getInstance_1(dynamic $userEmailEventNameString): dynamic {
        $userEmailEventNameData = self::$userNameEvenNameHashMap->get_1($userEmailEventNameString);
        if (($userEmailEventNameData === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_0());
        } else {
            return $userEmailEventNameData;
        }
    }
    public function toString_0(): dynamic {
        return $this->eventHandlerName;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailEventNameData(): void {
    \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::jclinit();
}

