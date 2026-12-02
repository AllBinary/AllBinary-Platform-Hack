// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\users;

class StoreFrontUsersStatistics extends \java\lang\Object_ implements \org\allbinary\business\context\modules\storefront\statistics\users\StoreFrontUsersStatisticsInterface {
    public dynamic $totalNumberOfUsers = null;
    public dynamic $totalUsersByRoleHashMap = null;
    public static bool $jci_StoreFrontUsersStatistics = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontUsersStatistics) {
            return;
        }
        self::$jci_StoreFrontUsersStatistics = true;
    }

    public function initFields_StoreFrontUsersStatistics(): this {
        return $this;
    }
    public function jinit_StoreFrontUsersStatistics_1(dynamic $storeFrontInterface): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontUsersStatistics();
        $this->totalUsersByRoleHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $userEntityInterface = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0();
        $userVector = $userEntityInterface->getCustomers_0();
        $this->totalNumberOfUsers = \JR::box('Long', $userVector->size_0());
        $size = $userVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $userInterface = $userVector->get_1($index);
            $nextUserRole = $userInterface->getRole_0();
            $currentNumberOfUsersForRole = $this->getNewTotal_1($nextUserRole);
            $this->totalUsersByRoleHashMap->put_2($nextUserRole, $currentNumberOfUsersForRole);
        }
        return $this;
    }
    public function getNewTotal_1(dynamic $userRole): dynamic {
        $numberOfUsersForRoleLong = $this->totalUsersByRoleHashMap->get_1($userRole);
        if (($numberOfUsersForRoleLong === null)) {
            $numberOfUsersForRoleLong = \JR::box('Long', 0);
        }
        return \JR::box('Long', \JR::ladd(\JN::longValue_0($numberOfUsersForRoleLong), 1));
    }
    public function getNumberOfUsers_0(): dynamic {
        return $this->totalNumberOfUsers;
    }
    public function getNumberOfUsersByRole_1(dynamic $role): dynamic {
        $totalForRole = $this->totalUsersByRoleHashMap->get_1($role);
        return $totalForRole;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\business\context\modules\storefront\statistics\users\StoreFrontUsersStatisticsData::getInstance_0()->NUMBEROFUSERS, \JN::toString_0($this->getNumberOfUsers_0()));
        $setOfUserRoles = $this->totalUsersByRoleHashMap->keySet_0();
        $nextUserRole = \JR::nul();
        $userRoleArray = $setOfUserRoles->toArray_0();
        $size = \JR::alen($userRoleArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $nextUserRole = $userRoleArray->a[$index];
            $totalForRole = $this->totalUsersByRoleHashMap->get_1($nextUserRole);
            $hashMap->put_2($nextUserRole->toString_0(), \JN::toString_0($totalForRole));
        }
        return $hashMap;
    }
    public function toVector_0(): dynamic {
        return null;
    }
    public function getKey_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontUsersStatistics(): void {
    \org\allbinary\business\context\modules\storefront\statistics\users\StoreFrontUsersStatistics::jclinit();
}

