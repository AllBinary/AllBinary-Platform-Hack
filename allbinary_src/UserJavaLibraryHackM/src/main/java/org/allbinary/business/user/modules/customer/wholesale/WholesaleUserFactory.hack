// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\customer\wholesale;

class WholesaleUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_WholesaleUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_WholesaleUserFactory) {
            return;
        }
        self::$jci_WholesaleUserFactory = true;
    }

    public function initFields_WholesaleUserFactory(): this {
        return $this;
    }
    public function jinit_WholesaleUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WholesaleUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\customer\wholesale\WholesaleUser())->jinit_WholesaleUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\customer\wholesale\WholesaleUser())->jinit_WholesaleUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_WholesaleUserFactory(): void {
    \org\allbinary\business\user\modules\customer\wholesale\WholesaleUserFactory::jclinit();
}

