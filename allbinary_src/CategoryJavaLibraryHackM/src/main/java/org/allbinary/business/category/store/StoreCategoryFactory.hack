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
        } catch (\Throwable $jxN70955) {
            $jcN70955 = \JR::caught($jxN70955);
            if (($jcN70955 is \java\lang\Exception)) {
                $e = $jcN70955;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(String, int)', $e);
            }
            return null;
            } else {
                throw $jxN70955;
            }
        }
    }
    public function getRootInstance_1(dynamic $categoryPath): dynamic {
        try {
            $level = \org\allbinary\business\category\CategoryUtil::getPathLevel_1($categoryPath);
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\RootStoreCategoryPropertiesFactory())->jinit_RootStoreCategoryPropertiesFactory_2($this->transformInfoInterface, $categoryPath);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_2($categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN71265) {
            $jcN71265 = \JR::caught($jxN71265);
            if (($jcN71265 is \java\lang\Exception)) {
                $e = $jcN71265;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(String, int)', $e);
            }
            return null;
            } else {
                throw $jxN71265;
            }
        }
    }
    public function getRootInstanceFromNode_1(dynamic $node): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\RootStoreCategoryPropertiesFactory())->jinit_RootStoreCategoryPropertiesFactory_2($this->transformInfoInterface, $node);
            $categoryPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2(\org\allbinary\business\category\CategoryUtil::getNameFromNode_1($node), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $level = \org\allbinary\business\category\CategoryUtil::getPathLevel_1($categoryPath);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_2($categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN71658) {
            $jcN71658 = \JR::caught($jxN71658);
            if (($jcN71658 is \java\lang\Exception)) {
                $e = $jcN71658;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(String, int)', $e);
            }
            return null;
            } else {
                throw $jxN71658;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreCategoryFactory(): void {
    \org\allbinary\business\category\store\StoreCategoryFactory::jclinit();
}

