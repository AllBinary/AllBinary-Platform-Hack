// Generated Code Do Not Modify
namespace org\allbinary\data\tables\category;

class CategoryEntityFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_CategoryEntityFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CategoryEntityFactory) {
            return;
        }
        self::$jci_CategoryEntityFactory = true;
        self::$instance = (new \org\allbinary\data\tables\category\CategoryEntityFactory())->jinit_CategoryEntityFactory_0();
    }

    public function initFields_CategoryEntityFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_CategoryEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryEntityFactory();
        return $this;
    }
    public function getCategoryEntityInstance_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\category\CategoryEntity())->jinit_CategoryEntity_0();
        } catch (\Throwable $jxN71127) {
            $jcN71127 = \JR::caught($jxN71127);
            if (($jcN71127 is \java\lang\Exception)) {
                $e = $jcN71127;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getCategoryEntityInstance()', $e);
            }
            return null;
            } else {
                throw $jxN71127;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryEntityFactory(): void {
    \org\allbinary\data\tables\category\CategoryEntityFactory::jclinit();
}

