// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\quoterequest;

class QuoteRequestEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_QuoteRequestEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_QuoteRequestEntityFactory) {
            return;
        }
        self::$jci_QuoteRequestEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\user\quoterequest\QuoteRequestEntityFactory())->jinit_QuoteRequestEntityFactory_0();
    }

    public function initFields_QuoteRequestEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_QuoteRequestEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_QuoteRequestEntityFactory();
        return $this;
    }
    public function getQuoteRequestEntityInstance_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\user\quoterequest\QuoteRequestEntity())->jinit_QuoteRequestEntity_0();
        } catch (\Throwable $jxN71302) {
            $jcN71302 = \JR::caught($jxN71302);
            if (($jcN71302 is \java\lang\Exception)) {
                $e = $jcN71302;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71302;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_QuoteRequestEntityFactory(): void {
    \org\allbinary\data\tables\user\quoterequest\QuoteRequestEntityFactory::jclinit();
}

