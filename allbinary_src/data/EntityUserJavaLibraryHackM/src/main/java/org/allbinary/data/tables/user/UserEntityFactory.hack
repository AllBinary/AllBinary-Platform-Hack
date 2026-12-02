// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user;

class UserEntityFactory extends \java\lang\Object_ {
    public static bool $jci_UserEntityFactory = false;

    public static function jclinit(): void {
        if (self::$jci_UserEntityFactory) {
            return;
        }
        self::$jci_UserEntityFactory = true;
    }

    public function initFields_UserEntityFactory(): this {
        return $this;
    }
    public function jinit_UserEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserEntityFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            return (new \org\allbinary\data\tables\user\UserEntity())->jinit_UserEntity_0();
        } catch (\Throwable $jxN71484) {
            $jcN71484 = \JR::caught($jxN71484);
            if (($jcN71484 is \java\lang\Exception)) {
                $e = $jcN71484;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $logUtil->put_4($commonStrings->EXCEPTION, 'UserEntityFactory', $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71484;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEntityFactory(): void {
    \org\allbinary\data\tables\user\UserEntityFactory::jclinit();
}

