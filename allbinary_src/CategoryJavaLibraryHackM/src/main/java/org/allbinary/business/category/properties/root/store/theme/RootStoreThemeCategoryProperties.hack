// Generated Code Do Not Modify
namespace org\allbinary\business\category\properties\root\store\theme;

class RootStoreThemeCategoryProperties extends \org\allbinary\business\category\properties\root\store\RootStoreCategoryProperties {
    public static bool $jci_RootStoreThemeCategoryProperties = false;

    public static function jclinit(): void {
        if (self::$jci_RootStoreThemeCategoryProperties) {
            return;
        }
        self::$jci_RootStoreThemeCategoryProperties = true;
    }

    public function initFields_RootStoreThemeCategoryProperties(): this {
        return $this;
    }
    public function jinit_RootStoreThemeCategoryProperties_1(dynamic $transformInfoInterface): this {
        $this->jinit_RootStoreCategoryProperties_1($transformInfoInterface);
        $this->initFields_RootStoreThemeCategoryProperties();
        return $this;
    }
    public function jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_AbPath(dynamic $transformInfoInterface, dynamic $abPath): this {
        $this->jinit_RootStoreCategoryProperties_2($transformInfoInterface, $abPath);
        $this->initFields_RootStoreThemeCategoryProperties();
        return $this;
    }
    public function jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_Node(dynamic $transformInfoInterface, dynamic $node): this {
        $this->jinit_RootStoreCategoryProperties_2($transformInfoInterface, $node);
        $this->initFields_RootStoreThemeCategoryProperties();
        return $this;
    }
    public function jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_HashMap(dynamic $transformInfoInterface, dynamic $categoryPropertiesHashMap): this {
        $this->jinit_RootStoreCategoryProperties_2($transformInfoInterface, $categoryPropertiesHashMap);
        $this->initFields_RootStoreThemeCategoryProperties();
        return $this;
    }
    public function initPath_0(): void {
        $transformInfoHttpStoreInterface = $this->transformInfoInterface;
        $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($transformInfoHttpStoreInterface->getStoreName_0());
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->SEPARATOR);
        $stringBuffer->append_1(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH);
        $stringBuffer->append_1($storeFrontInterface->getName_0());
        $stringBuffer->append_1(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->SEPARATOR);
        $stringBuffer->append_1(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->THEMEPATH);
        $abPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($stringBuffer->toString_0(), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $httpServletRequest = $transformInfoHttpStoreInterface->getPageContext_0()->getRequest_0();
        $this->webAppAbPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((\JR::str($httpServletRequest->getContextPath_0()) . \JR::s($abPath->toString_0())), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $this->setRootFilePath_1((new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s($abPath->toString_0())), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING));
    }
    public function jinit_RootStoreThemeCategoryProperties_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'AbPath') || $a2 === null)) {
            return $this->jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_AbPath($a1, $a2);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'Node') || $a2 === null)) {
            return $this->jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_Node($a1, $a2);
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'HashMap') || $a2 === null)) {
            return $this->jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_HashMap($a1, $a2);
        }
        return $this->jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_AbPath($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_RootStoreThemeCategoryProperties(): void {
    \org\allbinary\business\category\properties\root\store\theme\RootStoreThemeCategoryProperties::jclinit();
}

