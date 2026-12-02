// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\commerce\inventory\item\options;

class XmlOptionItemsEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_XmlOptionItemsEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_XmlOptionItemsEntityFactory) {
            return;
        }
        self::$jci_XmlOptionItemsEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\user\commerce\inventory\item\options\XmlOptionItemsEntityFactory())->jinit_XmlOptionItemsEntityFactory_0();
    }

    public function initFields_XmlOptionItemsEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_XmlOptionItemsEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_XmlOptionItemsEntityFactory();
        return $this;
    }
    public function getXmlOptionItemsEntityInstance_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\user\commerce\inventory\item\options\XmlOptionItemsEntity())->jinit_XmlOptionItemsEntity_0();
        } catch (\Throwable $jxN71307) {
            $jcN71307 = \JR::caught($jxN71307);
            if (($jcN71307 is \java\lang\Exception)) {
                $e = $jcN71307;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71307;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlOptionItemsEntityFactory(): void {
    \org\allbinary\data\tables\user\commerce\inventory\item\options\XmlOptionItemsEntityFactory::jclinit();
}

