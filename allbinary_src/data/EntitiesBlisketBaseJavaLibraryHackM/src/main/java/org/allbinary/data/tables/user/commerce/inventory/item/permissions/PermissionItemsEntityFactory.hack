// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\commerce\inventory\item\permissions;

class PermissionItemsEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_PermissionItemsEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PermissionItemsEntityFactory) {
            return;
        }
        self::$jci_PermissionItemsEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntityFactory())->jinit_PermissionItemsEntityFactory_0();
    }

    public function initFields_PermissionItemsEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_PermissionItemsEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PermissionItemsEntityFactory();
        return $this;
    }
    public static function getPermissionItemsEntityInstance_0(): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            return (new \org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntity())->jinit_PermissionItemsEntity_0();
        } catch (\Throwable $jxN71357) {
            $jcN71357 = \JR::caught($jxN71357);
            if (($jcN71357 is \java\lang\Exception)) {
                $e = $jcN71357;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $logUtil->put_4($commonStrings->EXCEPTION, 'PermissionItemsEntityFactory', $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71357;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PermissionItemsEntityFactory(): void {
    \org\allbinary\data\tables\user\commerce\inventory\item\permissions\PermissionItemsEntityFactory::jclinit();
}

