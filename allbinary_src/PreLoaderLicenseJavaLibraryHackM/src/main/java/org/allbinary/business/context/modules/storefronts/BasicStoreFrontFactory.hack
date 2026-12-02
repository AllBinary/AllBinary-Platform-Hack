// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefronts;

class BasicStoreFrontFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_BasicStoreFrontFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicStoreFrontFactory) {
            return;
        }
        self::$jci_BasicStoreFrontFactory = true;
        self::$instance = (new \org\allbinary\business\context\modules\storefronts\BasicStoreFrontFactory())->jinit_BasicStoreFrontFactory_0();
    }

    public function initFields_BasicStoreFrontFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BasicStoreFrontFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicStoreFrontFactory();
        return $this;
    }
    public function getInstance_1(dynamic $storeName): dynamic {
        try {
            $storeFronts = (new \org\allbinary\business\context\modules\storefronts\BasicStoreFrontsEntity())->jinit_BasicStoreFrontsEntity_0();
            return $storeFronts->getStoreFrontInterface_1($storeName);
        } catch (\Throwable $jxN70844) {
            $jcN70844 = \JR::caught($jxN70844);
            if (($jcN70844 is \java\lang\Exception)) {
                $e = $jcN70844;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN70844;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicStoreFrontFactory(): void {
    \org\allbinary\business\context\modules\storefronts\BasicStoreFrontFactory::jclinit();
}

