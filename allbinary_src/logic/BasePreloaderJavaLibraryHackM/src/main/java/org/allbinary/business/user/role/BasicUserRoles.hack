// Generated Code Do Not Modify
namespace org\allbinary\business\user\role;

class BasicUserRoles extends \java\lang\Object_ {
    public dynamic $roleVector = null;
    public static bool $jci_BasicUserRoles = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicUserRoles) {
            return;
        }
        self::$jci_BasicUserRoles = true;
        self::$instance = (new \org\allbinary\business\user\role\BasicUserRoles())->jinit_BasicUserRoles_0();
    }

    public function initFields_BasicUserRoles(): this {
        $this->roleVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_BasicUserRoles_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicUserRoles();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getRole_1(dynamic $role): dynamic {
        $roleVector = $this->getAll_0();
        $size = $roleVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $userRole = $roleVector->get_1($index);
            if ((\JS::compareTo_1($role, $userRole->toString_0()) == 0)) {
                return $userRole;
            }
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Unable to get role - Unknown Role'));
    }
    public function getAll_0(): dynamic {
        return $this->roleVector;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicUserRoles(): void {
    \org\allbinary\business\user\role\BasicUserRoles::jclinit();
}

