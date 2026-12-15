// Generated Code Do Not Modify
namespace org\allbinary\business\category\properties\root;

class RootCategoryPropertiesAbstract extends \java\lang\Object_ implements \org\allbinary\business\category\properties\root\RootCategoryPropertiesInterface {
    public dynamic $category = null;
    public dynamic $fileName = null;
    public static bool $jci_RootCategoryPropertiesAbstract = false;

    public static function jclinit(): void {
        if (self::$jci_RootCategoryPropertiesAbstract) {
            return;
        }
        self::$jci_RootCategoryPropertiesAbstract = true;
    }

    public function initFields_RootCategoryPropertiesAbstract(): this {
        $this->category = \org\allbinary\business\category\CategoryData::getInstance_0()->ROOTCATEGORY;
        $this->fileName = ((\JR::s($this->category) . \JR::s(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->EXTENSION_SEP)) . \JR::s(\org\allbinary\business\category\CategoryData::getInstance_0()->UNCRYPTED_EXTENSION));
        return $this;
    }
    public function jinit_RootCategoryPropertiesAbstract_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RootCategoryPropertiesAbstract();
        return $this;
    }
    public function getKey_0(): dynamic {
        return $this->getValue_0();
    }
    public function getValue_0(): dynamic {
        return $this->category;
    }
    public function setValue_1(dynamic $value): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Value Allowed'));
    }
    public function setRootFilePath_1_AbPath(dynamic $value): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setRootFilePath_1_String(dynamic $value): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Value Allowed'));
    }
    public function getRootFilePath_0(): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Value Allowed'));
    }
    public function isRealRoot_0(): bool {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No A Real Root'));
    }
    public function isRoot_0(): bool {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Root but not implemented'));
    }
    public function getWebAppPath_1(dynamic $categoryHierarchyInterface): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Not Root'));
    }
    public function getPath_1(dynamic $categoryHierarchyInterface): dynamic {
        return \org\allbinary\logic\io\path\AbPath::createAbPath_0();
    }
    public function getFileName_0(): dynamic {
        return $this->fileName;
    }
    public function isValid_0(): dynamic {
        return true;
    }
    public function toHashMap_0(): dynamic {
        $categoryHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $categoryHashMap->put_2(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME, $this->category);
        return $categoryHashMap;
    }
    public function toVector_0(): dynamic {
        $categoryVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $categoryVector->add_1($this->category);
        return $categoryVector;
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function validationInfo_0(): dynamic {
        return null;
    }
    public function setRootFilePath_1(dynamic $a1): void {
        if ((\JR::isStr($a1) || $a1 === null)) {
            $this->setRootFilePath_1_String($a1); return;
        }
        if ((\JR::isA($a1, 'AbPath') || $a1 === null)) {
            $this->setRootFilePath_1_AbPath($a1); return;
        }
        $this->setRootFilePath_1_String($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_RootCategoryPropertiesAbstract(): void {
    \org\allbinary\business\category\properties\root\RootCategoryPropertiesAbstract::jclinit();
}

