// Generated Code Do Not Modify
namespace org\allbinary\business\category\properties;

class CategoryPropertiesFactory extends \java\lang\Object_ implements \org\allbinary\business\category\properties\CategoryPropertiesFactoryInterface {
    public dynamic $logUtil = null;
    public dynamic $categoryPropertiesInterface = null;
    public static bool $jci_CategoryPropertiesFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryPropertiesFactory) {
            return;
        }
        self::$jci_CategoryPropertiesFactory = true;
    }

    public function initFields_CategoryPropertiesFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CategoryPropertiesFactory_1_String(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\CategoryProperties())->jinit_CategoryProperties_1($name);
        return $this;
    }
    public function jinit_CategoryPropertiesFactory_1_Node(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\CategoryProperties())->jinit_CategoryProperties_1($node);
        return $this;
    }
    public function jinit_CategoryPropertiesFactory_1_HashMap(dynamic $categoryPropertiesHashMap): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\CategoryProperties())->jinit_CategoryProperties_1($categoryPropertiesHashMap);
        return $this;
    }
    public function getInstance_0(): dynamic {
        try {
            return $this->categoryPropertiesInterface;
        } catch (\Throwable $jxN69601) {
            $jcN69601 = \JR::caught($jxN69601);
            if (($jcN69601 is \java\lang\Exception)) {
                $e = $jcN69601;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69601;
            }
        }
    }
    public function jinit_CategoryPropertiesFactory_1(dynamic $a1): this {
        if (\JR::isStr($a1)) {
            return $this->jinit_CategoryPropertiesFactory_1_String($a1);
        }
        if (\JR::isA($a1, 'Node')) {
            return $this->jinit_CategoryPropertiesFactory_1_Node($a1);
        }
        if (\JR::isA($a1, 'HashMap')) {
            return $this->jinit_CategoryPropertiesFactory_1_HashMap($a1);
        }
        return $this->jinit_CategoryPropertiesFactory_1_String($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryPropertiesFactory(): void {
    \org\allbinary\business\category\properties\CategoryPropertiesFactory::jclinit();
}

