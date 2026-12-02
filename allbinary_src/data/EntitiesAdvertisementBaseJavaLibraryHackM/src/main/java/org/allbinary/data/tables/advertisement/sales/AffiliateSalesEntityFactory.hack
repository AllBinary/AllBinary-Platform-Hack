// Generated Code Do Not Modify
namespace org\allbinary\data\tables\advertisement\sales;

class AffiliateSalesEntityFactory extends \java\lang\Object_ {
    public static bool $jci_AffiliateSalesEntityFactory = false;
    public static dynamic $CLASSNAME = 'org.allbinary.data.tables.AffiliatesSalesEntity';

    public static function jclinit(): void {
        if (self::$jci_AffiliateSalesEntityFactory) {
            return;
        }
        self::$jci_AffiliateSalesEntityFactory = true;
    }

    public function initFields_AffiliateSalesEntityFactory(): this {
        return $this;
    }
    public function jinit_AffiliateSalesEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AffiliateSalesEntityFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            return (new \org\allbinary\data\tables\advertisement\sales\AffiliateSalesEntity())->jinit_AffiliateSalesEntity_0();
        } catch (\Throwable $jxN71045) {
            $jcN71045 = \JR::caught($jxN71045);
            if (($jcN71045 is \java\lang\Exception)) {
                $e = $jcN71045;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, 'AffiliateEntityFactory', $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71045;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AffiliateSalesEntityFactory(): void {
    \org\allbinary\data\tables\advertisement\sales\AffiliateSalesEntityFactory::jclinit();
}

