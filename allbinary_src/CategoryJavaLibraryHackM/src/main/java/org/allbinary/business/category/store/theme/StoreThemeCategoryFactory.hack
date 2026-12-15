// Generated Code Do Not Modify
namespace org\allbinary\business\category\store\theme;

class StoreThemeCategoryFactory extends \java\lang\Object_ implements \org\allbinary\business\category\CategoryFactoryInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $transformInfoInterface = null;
    public static bool $jci_StoreThemeCategoryFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StoreThemeCategoryFactory) {
            return;
        }
        self::$jci_StoreThemeCategoryFactory = true;
    }

    public function initFields_StoreThemeCategoryFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_StoreThemeCategoryFactory_1(dynamic $transformInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_StoreThemeCategoryFactory();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORY)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)');
        }
        $this->transformInfoInterface = $transformInfoInterface;
        return $this;
    }
    public function getRootInstance_0(): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryPropertiesFactory())->jinit_RootStoreThemeCategoryPropertiesFactory_1($this->transformInfoInterface);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_3($this->transformInfoInterface, $categoryPropertiesFactoryInterface, 0);
        } catch (\Throwable $jxN72350) {
            $jcN72350 = \JR::caught($jxN72350);
            if (($jcN72350 is \java\lang\Exception)) {
                $e = $jcN72350;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getRootInstance()', $e);
            }
            return null;
            } else {
                throw $jxN72350;
            }
        }
    }
    public function getRootInstance_1(dynamic $categoryAbPath): dynamic {
        try {
            $level = \org\allbinary\business\category\CategoryUtil::getPathLevel_1($categoryAbPath);
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryPropertiesFactory())->jinit_RootStoreThemeCategoryPropertiesFactory_2($this->transformInfoInterface, $categoryAbPath);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_3($this->transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN72675) {
            $jcN72675 = \JR::caught($jxN72675);
            if (($jcN72675 is \java\lang\Exception)) {
                $e = $jcN72675;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getRootInstance(String)', $e);
            }
            return null;
            } else {
                throw $jxN72675;
            }
        }
    }
    public function getRootInstanceFromNode_1(dynamic $node): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryPropertiesFactory())->jinit_RootStoreThemeCategoryPropertiesFactory_2($this->transformInfoInterface, $node);
            $categoryPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2(\org\allbinary\business\category\CategoryUtil::getNameFromNode_1($node), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $level = \org\allbinary\business\category\CategoryUtil::getPathLevel_1($categoryPath);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_4($this->transformInfoInterface, $node, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN73082) {
            $jcN73082 = \JR::caught($jxN73082);
            if (($jcN73082 is \java\lang\Exception)) {
                $e = $jcN73082;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getRootInstance(node)', $e);
            }
            return null;
            } else {
                throw $jxN73082;
            }
        }
    }
    public function getInstance_2_String_int(dynamic $categoryPath, int $level): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryPath);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_3($this->transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN73586) {
            $jcN73586 = \JR::caught($jxN73586);
            if (($jcN73586 is \java\lang\Exception)) {
                $e = $jcN73586;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(String, int)', $e);
            }
            return null;
            } else {
                throw $jxN73586;
            }
        }
    }
    public function getInstance_3_CategoryInterface_CategoryInterface_String(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $categoryPath): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryPath);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_4($this->transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN73945) {
            $jcN73945 = \JR::caught($jxN73945);
            if (($jcN73945 is \java\lang\Exception)) {
                $e = $jcN73945;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface , String, int)', $e);
            }
            return null;
            } else {
                throw $jxN73945;
            }
        }
    }
    public function getInstance_2_Node_int(dynamic $node, int $level): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($node);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_3($this->transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN74330) {
            $jcN74330 = \JR::caught($jxN74330);
            if (($jcN74330 is \java\lang\Exception)) {
                $e = $jcN74330;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(Node, int)', $e);
            }
            return null;
            } else {
                throw $jxN74330;
            }
        }
    }
    public function getInstance_3_CategoryInterface_CategoryInterface_Node(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $node): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($node);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_4($this->transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN74685) {
            $jcN74685 = \JR::caught($jxN74685);
            if (($jcN74685 is \java\lang\Exception)) {
                $e = $jcN74685;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, Node, int)', $e);
            }
            return null;
            } else {
                throw $jxN74685;
            }
        }
    }
    public function getInstance_2_HashMap_int(dynamic $categoryPropertiesHashMap, int $level): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_3($this->transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN75066) {
            $jcN75066 = \JR::caught($jxN75066);
            if (($jcN75066 is \java\lang\Exception)) {
                $e = $jcN75066;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(HashMap)', $e);
            }
            return null;
            } else {
                throw $jxN75066;
            }
        }
    }
    public function getInstance_3_CategoryInterface_CategoryInterface_HashMap(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $categoryPropertiesHashMap): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_4($this->transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN75425) {
            $jcN75425 = \JR::caught($jxN75425);
            if (($jcN75425 is \java\lang\Exception)) {
                $e = $jcN75425;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, HashMap)', $e);
            }
            return null;
            } else {
                throw $jxN75425;
            }
        }
    }
    public function getInstance_2(dynamic $a1, int $a2): dynamic {
        if ((\JR::isStr($a1) || $a1 === null) && \JR::isInt($a2)) {
            return $this->getInstance_2_String_int($a1, $a2);
        }
        if ((\JR::isA($a1, 'Node') || $a1 === null) && \JR::isInt($a2)) {
            return $this->getInstance_2_Node_int($a1, $a2);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null) && \JR::isInt($a2)) {
            return $this->getInstance_2_HashMap_int($a1, $a2);
        }
        return $this->getInstance_2_String_int($a1, $a2);
    }
    public function getInstance_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if ((\JR::isA($a1, 'CategoryInterface') || $a1 === null) && (\JR::isA($a2, 'CategoryInterface') || $a2 === null) && (\JR::isStr($a3) || $a3 === null)) {
            return $this->getInstance_3_CategoryInterface_CategoryInterface_String($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'CategoryInterface') || $a1 === null) && (\JR::isA($a2, 'CategoryInterface') || $a2 === null) && (\JR::isA($a3, 'Node') || $a3 === null)) {
            return $this->getInstance_3_CategoryInterface_CategoryInterface_Node($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'CategoryInterface') || $a1 === null) && (\JR::isA($a2, 'CategoryInterface') || $a2 === null) && (\JR::isA($a3, 'HashMap') || $a3 === null)) {
            return $this->getInstance_3_CategoryInterface_CategoryInterface_HashMap($a1, $a2, $a3);
        }
        return $this->getInstance_3_CategoryInterface_CategoryInterface_String($a1, $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreThemeCategoryFactory(): void {
    \org\allbinary\business\category\store\theme\StoreThemeCategoryFactory::jclinit();
}

