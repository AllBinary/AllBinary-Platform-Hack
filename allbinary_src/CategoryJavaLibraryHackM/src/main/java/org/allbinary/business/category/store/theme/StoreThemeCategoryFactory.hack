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
        } catch (\Throwable $jxN71168) {
            $jcN71168 = \JR::caught($jxN71168);
            if (($jcN71168 is \java\lang\Exception)) {
                $e = $jcN71168;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getRootInstance()', $e);
            }
            return null;
            } else {
                throw $jxN71168;
            }
        }
    }
    public function getRootInstance_1(dynamic $categoryAbPath): dynamic {
        try {
            $level = \org\allbinary\business\category\CategoryUtil::getPathLevel_1($categoryAbPath);
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryPropertiesFactory())->jinit_RootStoreThemeCategoryPropertiesFactory_2($this->transformInfoInterface, $categoryAbPath);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_3($this->transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN71493) {
            $jcN71493 = \JR::caught($jxN71493);
            if (($jcN71493 is \java\lang\Exception)) {
                $e = $jcN71493;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getRootInstance(String)', $e);
            }
            return null;
            } else {
                throw $jxN71493;
            }
        }
    }
    public function getRootInstanceFromNode_1(dynamic $node): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryPropertiesFactory())->jinit_RootStoreThemeCategoryPropertiesFactory_2($this->transformInfoInterface, $node);
            $categoryPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2(\org\allbinary\business\category\CategoryUtil::getNameFromNode_1($node), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $level = \org\allbinary\business\category\CategoryUtil::getPathLevel_1($categoryPath);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_4($this->transformInfoInterface, $node, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN71900) {
            $jcN71900 = \JR::caught($jxN71900);
            if (($jcN71900 is \java\lang\Exception)) {
                $e = $jcN71900;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getRootInstance(node)', $e);
            }
            return null;
            } else {
                throw $jxN71900;
            }
        }
    }
    public function getInstance_2_String_int(dynamic $categoryPath, int $level): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryPath);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_3($this->transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN72404) {
            $jcN72404 = \JR::caught($jxN72404);
            if (($jcN72404 is \java\lang\Exception)) {
                $e = $jcN72404;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(String, int)', $e);
            }
            return null;
            } else {
                throw $jxN72404;
            }
        }
    }
    public function getInstance_3_CategoryInterface_CategoryInterface_String(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $categoryPath): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryPath);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_4($this->transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN72763) {
            $jcN72763 = \JR::caught($jxN72763);
            if (($jcN72763 is \java\lang\Exception)) {
                $e = $jcN72763;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface , String, int)', $e);
            }
            return null;
            } else {
                throw $jxN72763;
            }
        }
    }
    public function getInstance_2_Node_int(dynamic $node, int $level): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($node);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_3($this->transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN73148) {
            $jcN73148 = \JR::caught($jxN73148);
            if (($jcN73148 is \java\lang\Exception)) {
                $e = $jcN73148;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(Node, int)', $e);
            }
            return null;
            } else {
                throw $jxN73148;
            }
        }
    }
    public function getInstance_3_CategoryInterface_CategoryInterface_Node(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $node): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($node);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_4($this->transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN73503) {
            $jcN73503 = \JR::caught($jxN73503);
            if (($jcN73503 is \java\lang\Exception)) {
                $e = $jcN73503;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, Node, int)', $e);
            }
            return null;
            } else {
                throw $jxN73503;
            }
        }
    }
    public function getInstance_2_HashMap_int(dynamic $categoryPropertiesHashMap, int $level): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_3($this->transformInfoInterface, $categoryPropertiesFactoryInterface, $level);
        } catch (\Throwable $jxN73884) {
            $jcN73884 = \JR::caught($jxN73884);
            if (($jcN73884 is \java\lang\Exception)) {
                $e = $jcN73884;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(HashMap)', $e);
            }
            return null;
            } else {
                throw $jxN73884;
            }
        }
    }
    public function getInstance_3_CategoryInterface_CategoryInterface_HashMap(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $categoryPropertiesHashMap): dynamic {
        try {
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap);
            return (new \org\allbinary\business\category\store\theme\StoreThemeCategory())->jinit_StoreThemeCategory_4($this->transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN74243) {
            $jcN74243 = \JR::caught($jxN74243);
            if (($jcN74243 is \java\lang\Exception)) {
                $e = $jcN74243;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, HashMap)', $e);
            }
            return null;
            } else {
                throw $jxN74243;
            }
        }
    }
    public function getInstance_2(dynamic $a1, int $a2): dynamic {
        if (\JR::isStr($a1) && \JR::isInt($a2)) {
            return $this->getInstance_2_String_int($a1, $a2);
        }
        if (\JR::isA($a1, 'Node') && \JR::isInt($a2)) {
            return $this->getInstance_2_Node_int($a1, $a2);
        }
        if (\JR::isA($a1, 'HashMap') && \JR::isInt($a2)) {
            return $this->getInstance_2_HashMap_int($a1, $a2);
        }
        return $this->getInstance_2_String_int($a1, $a2);
    }
    public function getInstance_3(dynamic $a1, dynamic $a2, dynamic $a3): dynamic {
        if (\JR::isA($a1, 'CategoryInterface') && \JR::isA($a2, 'CategoryInterface') && \JR::isStr($a3)) {
            return $this->getInstance_3_CategoryInterface_CategoryInterface_String($a1, $a2, $a3);
        }
        if (\JR::isA($a1, 'CategoryInterface') && \JR::isA($a2, 'CategoryInterface') && \JR::isA($a3, 'Node')) {
            return $this->getInstance_3_CategoryInterface_CategoryInterface_Node($a1, $a2, $a3);
        }
        if (\JR::isA($a1, 'CategoryInterface') && \JR::isA($a2, 'CategoryInterface') && \JR::isA($a3, 'HashMap')) {
            return $this->getInstance_3_CategoryInterface_CategoryInterface_HashMap($a1, $a2, $a3);
        }
        return $this->getInstance_3_CategoryInterface_CategoryInterface_String($a1, $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreThemeCategoryFactory(): void {
    \org\allbinary\business\category\store\theme\StoreThemeCategoryFactory::jclinit();
}

