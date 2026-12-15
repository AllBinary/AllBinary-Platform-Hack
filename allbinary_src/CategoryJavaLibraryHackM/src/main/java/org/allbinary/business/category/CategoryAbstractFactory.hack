// Generated Code Do Not Modify
namespace org\allbinary\business\category;

class CategoryAbstractFactory extends \java\lang\Object_ implements \org\allbinary\business\category\CategoryFactoryInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_CategoryAbstractFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryAbstractFactory) {
            return;
        }
        self::$jci_CategoryAbstractFactory = true;
    }

    public function initFields_CategoryAbstractFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_CategoryAbstractFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryAbstractFactory();
        return $this;
    }
    public function getRootInstance_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getRootInstance_1(dynamic $categoryAbPath): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getRootInstanceFromNode_1(dynamic $node): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getInstance_1_String(dynamic $categoryName): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORY)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, 'getInstance(String)');
            }
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryName);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_1($categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN71590) {
            $jcN71590 = \JR::caught($jxN71590);
            if (($jcN71590 is \java\lang\Exception)) {
                $e = $jcN71590;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(String, int)', $e);
            }
            return null;
            } else {
                throw $jxN71590;
            }
        }
    }
    public function getInstance_3_CategoryInterface_CategoryInterface_String(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $categoryName): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORY)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, 'getInstance(CategoryInterface, CategoryInterface, String)');
            }
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryName);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN72031) {
            $jcN72031 = \JR::caught($jxN72031);
            if (($jcN72031 is \java\lang\Exception)) {
                $e = $jcN72031;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface , String, int)', $e);
            }
            return null;
            } else {
                throw $jxN72031;
            }
        }
    }
    public function getInstance_1_Node(dynamic $node): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORY)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, 'getInstance(Node)');
            }
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($node);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_1($categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN72522) {
            $jcN72522 = \JR::caught($jxN72522);
            if (($jcN72522 is \java\lang\Exception)) {
                $e = $jcN72522;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(Node, int)', $e);
            }
            return null;
            } else {
                throw $jxN72522;
            }
        }
    }
    public function getInstance_3_CategoryInterface_CategoryInterface_Node(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $node): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORY)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, 'getInstance(CategoryInterface, CategoryInterface, Node)');
            }
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($node);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN72959) {
            $jcN72959 = \JR::caught($jxN72959);
            if (($jcN72959 is \java\lang\Exception)) {
                $e = $jcN72959;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->ENTITYFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, Node, int)', $e);
            }
            return null;
            } else {
                throw $jxN72959;
            }
        }
    }
    public function getInstance_3_CategoryInterface_CategoryInterface_HashMap(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $categoryPropertiesHashMap): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORY)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, 'getInstance(CategoryInterface, CategoryInterface, HashMap)');
            }
            $categoryPropertiesFactoryInterface = (new \org\allbinary\business\category\properties\CategoryPropertiesFactory())->jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap);
            return (new \org\allbinary\business\category\Category_())->jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch (\Throwable $jxN73447) {
            $jcN73447 = \JR::caught($jxN73447);
            if (($jcN73447 is \java\lang\Exception)) {
                $e = $jcN73447;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, HashMap)', $e);
            }
            return null;
            } else {
                throw $jxN73447;
            }
        }
    }
    public function getInstance_1(dynamic $a1): dynamic {
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->getInstance_1_String($a1);
        }
        if ((\JR::isA($a1, 'Node') || $a1 === null)) {
            return $this->getInstance_1_Node($a1);
        }
        return $this->getInstance_1_String($a1);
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
function jclinit_CategoryAbstractFactory(): void {
    \org\allbinary\business\category\CategoryAbstractFactory::jclinit();
}

