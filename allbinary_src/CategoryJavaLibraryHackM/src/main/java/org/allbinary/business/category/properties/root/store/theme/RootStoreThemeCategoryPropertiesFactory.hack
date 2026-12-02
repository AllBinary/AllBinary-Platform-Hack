// Generated Code Do Not Modify
namespace org\allbinary\business\category\properties\root\store\theme;

class RootStoreThemeCategoryPropertiesFactory extends \java\lang\Object_ implements \org\allbinary\business\category\properties\CategoryPropertiesFactoryInterface {
    public dynamic $logUtil = null;
    public dynamic $categoryPropertiesInterface = null;
    public static bool $jci_RootStoreThemeCategoryPropertiesFactory = false;

    public static function jclinit(): void {
        if (self::$jci_RootStoreThemeCategoryPropertiesFactory) {
            return;
        }
        self::$jci_RootStoreThemeCategoryPropertiesFactory = true;
    }

    public function initFields_RootStoreThemeCategoryPropertiesFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_RootStoreThemeCategoryPropertiesFactory_1(dynamic $transformInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreThemeCategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryProperties())->jinit_RootStoreThemeCategoryProperties_1($transformInfoInterface);
        return $this;
    }
    public function jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_AbPath(dynamic $transformInfoInterface, dynamic $abPath): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreThemeCategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryProperties())->jinit_RootStoreThemeCategoryProperties_2($transformInfoInterface, $abPath);
        return $this;
    }
    public function jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_Node(dynamic $transformInfoInterface, dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreThemeCategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryProperties())->jinit_RootStoreThemeCategoryProperties_2($transformInfoInterface, $node);
        return $this;
    }
    public function jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_HashMap(dynamic $transformInfoInterface, dynamic $categoryPropertiesHashMap): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreThemeCategoryPropertiesFactory();
        $this->categoryPropertiesInterface = (new \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryProperties())->jinit_RootStoreThemeCategoryProperties_2($transformInfoInterface, $categoryPropertiesHashMap);
        return $this;
    }
    public function getInstance_0(): dynamic {
        try {
            return $this->categoryPropertiesInterface;
        } catch (\Throwable $jxN70502) {
            $jcN70502 = \JR::caught($jxN70502);
            if (($jcN70502 is \java\lang\Exception)) {
                $e = $jcN70502;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN70502;
            }
        }
    }
    public function jinit_RootStoreThemeCategoryPropertiesFactory_2(dynamic $a1, dynamic $a2): this {
        if (\JR::isA($a1, 'TransformInfoInterface') && \JR::isA($a2, 'AbPath')) {
            return $this->jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_AbPath($a1, $a2);
        }
        if (\JR::isA($a1, 'TransformInfoInterface') && \JR::isA($a2, 'Node')) {
            return $this->jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_Node($a1, $a2);
        }
        if (\JR::isA($a1, 'TransformInfoInterface') && \JR::isA($a2, 'HashMap')) {
            return $this->jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_HashMap($a1, $a2);
        }
        return $this->jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_AbPath($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_RootStoreThemeCategoryPropertiesFactory(): void {
    \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryPropertiesFactory::jclinit();
}

