// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\commerce\inventory\item\downloads;

class DownloadItemsEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_DownloadItemsEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DownloadItemsEntityFactory) {
            return;
        }
        self::$jci_DownloadItemsEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory())->jinit_DownloadItemsEntityFactory_0();
    }

    public function initFields_DownloadItemsEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_DownloadItemsEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DownloadItemsEntityFactory();
        return $this;
    }
    public function getDownloadItemsEntityInstance_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntity())->jinit_DownloadItemsEntity_0();
        } catch (\Throwable $jxN71319) {
            $jcN71319 = \JR::caught($jxN71319);
            if (($jcN71319 is \java\lang\Exception)) {
                $e = $jcN71319;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71319;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DownloadItemsEntityFactory(): void {
    \org\allbinary\data\tables\user\commerce\inventory\item\downloads\DownloadItemsEntityFactory::jclinit();
}

