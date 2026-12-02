// Generated Code Do Not Modify
namespace org\allbinary\data\tables\staticpages;

class StaticPagesEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_StaticPagesEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StaticPagesEntityFactory) {
            return;
        }
        self::$jci_StaticPagesEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\staticpages\StaticPagesEntityFactory())->jinit_StaticPagesEntityFactory_0();
    }

    public function initFields_StaticPagesEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_StaticPagesEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StaticPagesEntityFactory();
        return $this;
    }
    public function getStaticPagesEntityInstance_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\staticpages\StaticPagesEntity())->jinit_StaticPagesEntity_0();
        } catch (\Throwable $jxN71299) {
            $jcN71299 = \JR::caught($jxN71299);
            if (($jcN71299 is \java\lang\Exception)) {
                $e = $jcN71299;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71299;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticPagesEntityFactory(): void {
    \org\allbinary\data\tables\staticpages\StaticPagesEntityFactory::jclinit();
}

