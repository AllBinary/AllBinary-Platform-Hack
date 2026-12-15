// Generated Code Do Not Modify
namespace org\allbinary\business\category\properties\root\store;

class RootStoreCategoryProperties extends \java\lang\Object_ implements \org\allbinary\business\category\properties\root\RootCategoryPropertiesInterface, \org\allbinary\business\category\properties\CategoryPropertiesInterface {
    public dynamic $logUtil = null;
    public dynamic $pathData = null;
    public dynamic $fileAbPath = null;
    public dynamic $abPath = null;
    public dynamic $category = null;
    public bool $isRealRoot = false;
    public dynamic $webAppAbPath = null;
    public dynamic $transformInfoInterface = null;
    public static bool $jci_RootStoreCategoryProperties = false;

    public static function jclinit(): void {
        if (self::$jci_RootStoreCategoryProperties) {
            return;
        }
        self::$jci_RootStoreCategoryProperties = true;
    }

    public function initFields_RootStoreCategoryProperties(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->pathData = \org\allbinary\logic\io\path\AbPathData::getInstance_0();
        return $this;
    }
    public function jinit_RootStoreCategoryProperties_1(dynamic $transformInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreCategoryProperties();
        $this->transformInfoInterface = $transformInfoInterface;
        $this->abPath = \org\allbinary\logic\io\path\AbPath::createAbPath_0();
        $this->category = \org\allbinary\business\category\CategoryData::getInstance_0()->ROOTCATEGORY;
        $this->isRealRoot = true;
        $this->initPath_0();
        $this->log_0();
        return $this;
    }
    public function jinit_RootStoreCategoryProperties_2_TransformInfoInterface_AbPath(dynamic $transformInfoInterface, dynamic $categoryAbPath): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreCategoryProperties();
        $this->transformInfoInterface = $transformInfoInterface;
        $this->abPath = $categoryAbPath;
        $this->category = $this->pathData->getNameFromPath_1($categoryAbPath->toString_0());
        if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($this->category)) {
            $this->isRealRoot = true;
            $this->category = \org\allbinary\business\category\CategoryData::getInstance_0()->ROOTCATEGORY;
        }
        $this->initPath_0();
        $this->log_0();
        return $this;
    }
    public function jinit_RootStoreCategoryProperties_2_TransformInfoInterface_Node(dynamic $transformInfoInterface, dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreCategoryProperties();
        $this->transformInfoInterface = $transformInfoInterface;
        $categoryPath = \org\allbinary\business\category\CategoryUtil::getNameFromNode_1($node);
        $this->abPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($categoryPath, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $this->category = $this->pathData->getNameFromPath_1($categoryPath);
        if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($this->category)) {
            $this->isRealRoot = true;
            $this->category = \org\allbinary\business\category\CategoryData::getInstance_0()->ROOTCATEGORY;
        }
        $this->initPath_0();
        $this->log_0();
        return $this;
    }
    public function jinit_RootStoreCategoryProperties_2_TransformInfoInterface_HashMap(dynamic $transformInfoInterface, dynamic $categoryPropertiesHashMap): this {
        $this->jinit_Object_0();
        $this->initFields_RootStoreCategoryProperties();
        $this->transformInfoInterface = $transformInfoInterface;
        $categoryPath = \JR::newString($categoryPropertiesHashMap->get_1(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME));
        $this->abPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($categoryPath, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $this->category = $this->pathData->getNameFromPath_1($categoryPath);
        if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($this->category)) {
            $this->isRealRoot = true;
            $this->category = \org\allbinary\business\category\CategoryData::getInstance_0()->ROOTCATEGORY;
        }
        $this->initPath_0();
        $this->log_0();
        return $this;
    }
    public function initPath_0(): void {
        $transformInfoHttpStoreInterface = $this->transformInfoInterface;
        $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($transformInfoHttpStoreInterface->getStoreName_0());
        $postPath = (\JR::s($storeFrontInterface->getCurrentHostNamePath_0()) . \JR::s($storeFrontInterface->getCategoryPath_0()));
        $httpServletRequest = $transformInfoHttpStoreInterface->getPageContext_0()->getRequest_0();
        $this->webAppAbPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((\JR::str($httpServletRequest->getContextPath_0()) . \JR::s($postPath)), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $this->setRootFilePath_1((new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s($postPath)), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING));
    }
    public function isRealRoot_0(): bool {
        return $this->isRealRoot;
    }
    public function isRoot_0(): bool {
        return true;
    }
    public function getKey_0(): dynamic {
        return $this->getValue_0();
    }
    public function setPath_1(dynamic $path): void {
        $this->abPath = $path;
    }
    public function setRootFilePath_1(dynamic $value): void {
        $this->fileAbPath = $value;
    }
    public function getRootFilePath_0(): dynamic {
        return $this->fileAbPath;
    }
    public function getValue_0(): dynamic {
        return $this->category;
    }
    public function getWebAppPath_0(): dynamic {
        return $this->webAppAbPath;
    }
    public function getPath_1(dynamic $categoryHierarchyInterface): dynamic {
        return $this->abPath;
    }
    public function getFileName_0(): dynamic {
        return ((\JR::str($this->getValue_0()) . \JR::s(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->EXTENSION_SEP)) . \JR::s(\org\allbinary\business\category\CategoryData::getInstance_0()->UNCRYPTED_EXTENSION));
    }
    public function setValue_1(dynamic $value): void {
        $this->category = $value;
    }
    public function isValid_0(): dynamic {
        return true;
    }
    public function toHashMap_0(): dynamic {
        $categoryHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $categoryHashMap->put_2(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME, $this->getValue_0());
        return $categoryHashMap;
    }
    public function toVector_0(): dynamic {
        $categoryVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $categoryVector->add_1($this->getValue_0());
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
    public function log_0(): void {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORY)) {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('filePath = ')->append_1($this->fileAbPath->toString_0())->append_1("\npath = ")->append_1($this->abPath->toString_0())->append_1("\ncategory = ")->append_1($this->category)->toString_0(), $this, 'log()');
        }
    }
    public function jinit_RootStoreCategoryProperties_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'AbPath') || $a2 === null)) {
            return $this->jinit_RootStoreCategoryProperties_2_TransformInfoInterface_AbPath($a1, $a2);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'Node') || $a2 === null)) {
            return $this->jinit_RootStoreCategoryProperties_2_TransformInfoInterface_Node($a1, $a2);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'HashMap') || $a2 === null)) {
            return $this->jinit_RootStoreCategoryProperties_2_TransformInfoInterface_HashMap($a1, $a2);
        }
        return $this->jinit_RootStoreCategoryProperties_2_TransformInfoInterface_AbPath($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_RootStoreCategoryProperties(): void {
    \org\allbinary\business\category\properties\root\store\RootStoreCategoryProperties::jclinit();
}

