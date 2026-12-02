// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\users;

class StoreFrontUsersStatisticsData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $NUMBEROFUSERS = null;
    public static bool $jci_StoreFrontUsersStatisticsData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontUsersStatisticsData) {
            return;
        }
        self::$jci_StoreFrontUsersStatisticsData = true;
        self::$instance = (new \org\allbinary\business\context\modules\storefront\statistics\users\StoreFrontUsersStatisticsData())->jinit_StoreFrontUsersStatisticsData_0();
    }

    public function initFields_StoreFrontUsersStatisticsData(): this {
        $this->NAME = 'STOREFRONT_USERS_STATISTICS_NAME';
        $this->NUMBEROFUSERS = 'STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS';
        return $this;
    }
    public function jinit_StoreFrontUsersStatisticsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontUsersStatisticsData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontUsersStatisticsData(): void {
    \org\allbinary\business\context\modules\storefront\statistics\users\StoreFrontUsersStatisticsData::jclinit();
}

