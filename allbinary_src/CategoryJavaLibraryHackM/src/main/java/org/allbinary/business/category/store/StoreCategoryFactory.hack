// Generated Code Do Not Modify
namespace org\allbinary\business\category\store;

class StoreCategoryFactory extends \org\allbinary\business\category\CategoryAbstractFactory implements \org\allbinary\business\category\CategoryFactoryInterface {
    public dynamic $logUtil = null;
    public dynamic $transformInfoInterface = null;
    public static bool $jci_StoreCategoryFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StoreCategoryFactory) {
            return;
        }
        self::$jci_StoreCategoryFactory = true;
    }

    public function initFields_StoreCategoryFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreCategoryFactory_1(dynamic $transformInfoInterface): this {
        $this->jinit_CategoryAbstractFactory_0();
        $this->initFields_StoreCategoryFactory();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORY)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)');
        }
        $this->transformInfoInterface = $transformInfoInterface;
        return $this;
    }
    public function getRootInstance_0(): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\RootStoreCategoryPropertiesFactory())->jinit_RootStoreCategoryPropertiesFactory_1($this->transformInfoInterface);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_1($categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN72134) {
            $jcN72134 = \JR::caught($jxN72134);
            if (($jcN72134 is \java\lang\Exception)) {
                $e = $jcN72134;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(String, int)', $e);
            }
            return null;
            } else {
                throw $jxN72134;
            }
        }
    }
    public function getRootInstance_1(dynamic $categoryPath): dynamic {
        try {
            $level = \org\allbinary\business\category\CategoryUtil::getPathLevel_1($categoryPath);
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\RootStoreCategoryPropertiesFactory())->jinit_RootStoreCategoryPropertiesFactory_2($this->transformInfoInterface, $categoryPath);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_2($categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN72444) {
            $jcN72444 = \JR::caught($jxN72444);
            if (($jcN72444 is \java\lang\Exception)) {
                $e = $jcN72444;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(String, int)', $e);
            }
            return null;
            } else {
                throw $jxN72444;
            }
        }
    }
    public function getRootInstanceFromNode_1(dynamic $node): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\RootStoreCategoryPropertiesFactory())->jinit_RootStoreCategoryPropertiesFactory_2($this->transformInfoInterface, $node);
            $categoryPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2(\org\allbinary\business\category\CategoryUtil::getNameFromNode_1($node), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $level = \org\allbinary\business\category\CategoryUtil::getPathLevel_1($categoryPath);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_2($categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN72837) {
            $jcN72837 = \JR::caught($jxN72837);
            if (($jcN72837 is \java\lang\Exception)) {
                $e = $jcN72837;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(String, int)', $e);
            }
            return null;
            } else {
                throw $jxN72837;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreCategoryFactory(): void {
    \org\allbinary\business\category\store\StoreCategoryFactory::jclinit();
}

