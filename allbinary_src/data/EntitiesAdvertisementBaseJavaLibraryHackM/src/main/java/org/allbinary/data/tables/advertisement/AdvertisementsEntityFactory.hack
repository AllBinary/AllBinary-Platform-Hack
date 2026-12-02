// Generated Code Do Not Modify
namespace org\allbinary\data\tables\advertisement;

class AdvertisementsEntityFactory extends \java\lang\Object_ {
    public static bool $jci_AdvertisementsEntityFactory = false;
    public static dynamic $CLASSNAME = 'org.allbinary.data.tables.AdvertisementEntity';

    public static function jclinit(): void {
        if (self::$jci_AdvertisementsEntityFactory) {
            return;
        }
        self::$jci_AdvertisementsEntityFactory = true;
    }

    public function initFields_AdvertisementsEntityFactory(): this {
        return $this;
    }
    public function jinit_AdvertisementsEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementsEntityFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            return (new \org\allbinary\data\tables\advertisement\AdvertisementsEntity())->jinit_AdvertisementsEntity_0();
        } catch (\Throwable $jxN71057) {
            $jcN71057 = \JR::caught($jxN71057);
            if (($jcN71057 is \java\lang\Exception)) {
                $e = $jcN71057;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, 'AdvertisementEntityFactory', $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71057;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementsEntityFactory(): void {
    \org\allbinary\data\tables\advertisement\AdvertisementsEntityFactory::jclinit();
}

