// Generated Code Do Not Modify
namespace org\allbinary\data\tree\category;

class CategoryLoaderFactory extends \java\lang\Object_ {
    public static bool $jci_CategoryLoaderFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryLoaderFactory) {
            return;
        }
        self::$jci_CategoryLoaderFactory = true;
    }

    public function initFields_CategoryLoaderFactory(): this {
        return $this;
    }
    public function jinit_CategoryLoaderFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryLoaderFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $categoryFactoryInterface): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            return (new \org\allbinary\data\tree\category\CategoryLoader())->jinit_CategoryLoader_1($categoryFactoryInterface);
        } catch (\Throwable $jxN68864) {
            $jcN68864 = \JR::caught($jxN68864);
            if (($jcN68864 is \java\lang\Exception)) {
                $e = $jcN68864;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $logUtil->put_4($commonStrings->EXCEPTION, 'CategoryNodeFactory', $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68864;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryLoaderFactory(): void {
    \org\allbinary\data\tree\category\CategoryLoaderFactory::jclinit();
}

