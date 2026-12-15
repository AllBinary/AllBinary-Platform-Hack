// Generated Code Do Not Modify
namespace org\allbinary\business\category\properties\root\store;

class RootStoreCategoryPropertiesFactory extends \java\lang\Object_ implements \org\allbinary\business\category\properties\CategoryPropertiesFactoryInterface {
    public dynamic $logUtil = null;
    public dynamic $categoryPropertiesInterface = null;
    public static bool $jci_RootStoreCategoryPropertiesFactory = false;

    public static function jclinit(): void {
        if (self::$jci_RootStoreCategoryPropertiesFactory) {
            return;
        }
        self::$jci_RootStoreCategoryPropertiesFactory = true;
    }

    public function initFields_RootStoreCategoryPropertiesFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_RootStoreCategoryPropertiesFactory_1(dynamic $transformInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreCategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\root\store\RootStoreCategoryProperties())->jinit_RootStoreCategoryProperties_1($transformInfoInterface);
        return $this;
    }
    public function jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath(dynamic $transformInfoInterface, dynamic $abPath): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreCategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\root\store\RootStoreCategoryProperties())->jinit_RootStoreCategoryProperties_2($transformInfoInterface, $abPath);
        return $this;
    }
    public function jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node(dynamic $transformInfoInterface, dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreCategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\root\store\RootStoreCategoryProperties())->jinit_RootStoreCategoryProperties_2($transformInfoInterface, $node);
        return $this;
    }
    public function jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_HashMap(dynamic $transformInfoInterface, dynamic $categoryPropertiesHashMap): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreCategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\root\store\RootStoreCategoryProperties())->jinit_RootStoreCategoryProperties_2($transformInfoInterface, $categoryPropertiesHashMap);
        return $this;
    }
    public function getInstance_0(): dynamic {
        try {
            return $this->categoryPropertiesInterface;
        } catch (\Throwable $jxN71639) {
            $jcN71639 = \JR::caught($jxN71639);
            if (($jcN71639 is \java\lang\Exception)) {
                $e = $jcN71639;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN71639;
            }
        }
    }
    public function jinit_RootStoreCategoryPropertiesFactory_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'AbPath') || $a2 === null)) {
            return $this->jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath($a1, $a2);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'Node') || $a2 === null)) {
            return $this->jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node($a1, $a2);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'HashMap') || $a2 === null)) {
            return $this->jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_HashMap($a1, $a2);
        }
        return $this->jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_RootStoreCategoryPropertiesFactory(): void {
    \org\allbinary\business\category\properties\root\store\RootStoreCategoryPropertiesFactory::jclinit();
}

