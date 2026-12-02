// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules;

class UserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_UserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_UserFactory) {
            return;
        }
        self::$jci_UserFactory = true;
    }

    public function initFields_UserFactory(): this {
        return $this;
    }
    public function jinit_UserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserFactory();
        return $this;
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\User())->jinit_User_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_UserFactory(): void {
    \org\allbinary\business\user\modules\UserFactory::jclinit();
}

