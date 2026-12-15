// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfoHttpStore extends \org\allbinary\logic\visual\transform\info\TransformInfoHttp implements \org\allbinary\logic\visual\transform\info\TransformInfoHttpStoreInterface {
    public dynamic $logUtil = null;
    public static bool $jci_TransformInfoHttpStore = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoHttpStore) {
            return;
        }
        self::$jci_TransformInfoHttpStore = true;
    }

    public function initFields_TransformInfoHttpStore(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TransformInfoHttpStore_2(dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_TransformInfoHttp_3($propertiesHashMap, $pageContext, true);
        $this->initFields_TransformInfoHttpStore();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('Properties HashMap: ' . \JR::s($propertiesHashMap->toString_0())), $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function jinit_TransformInfoHttpStore_3_HashMap_HashMap_PageContext(dynamic $databaseHashMap, dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_TransformInfoHttp_3($databaseHashMap, $propertiesHashMap, $pageContext);
        $this->initFields_TransformInfoHttpStore();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Database HashMap: ');
            $stringBuffer->append_1($databaseHashMap->toString_0());
            $stringBuffer->append_1("\nProperties HashMap: ");
            $stringBuffer->append_1($propertiesHashMap->toString_0());
            $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'Constructor(HashMap, HashMap , PageContext)');
        }
        $this->setStoreName_1($databaseHashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME));
        return $this;
    }
    public function jinit_TransformInfoHttpStore_3_StoreFrontInterface_HashMap_PageContext(dynamic $storeFrontInterface, dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_TransformInfoHttp_2($propertiesHashMap, $pageContext);
        $this->initFields_TransformInfoHttpStore();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('Properties HashMap: ' . \JR::s($propertiesHashMap->toString_0())), $this, $this->commonStrings->CONSTRUCTOR);
        }
        $this->setStoreName_1($storeFrontInterface->getName_0());
        return $this;
    }
    public function getPath_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getMainPath_0());
        $stringBuffer->append_1(\org\allbinary\globals\FREEBLISKET_PATH_GLOBALS::getInstance_0()->XSLPATH);
        $stringBuffer->append_1($this->getStoreName_0());
        $stringBuffer->append_1(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->SEPARATOR);
        return $stringBuffer->toString_0();
    }
    public function getTemplateFilePath_0(): dynamic {
        return (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($this->getPath_0(), $this->getTemplateFile_0());
    }
    public function getObjectConfigFilePath_0(): dynamic {
        return (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($this->getPath_0(), $this->getObjectConfigFile_0());
    }
    public function getDataFilePath_0(): dynamic {
        return (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($this->getPath_0(), $this->getDataFile_0());
    }
    public function setStoreName_1(dynamic $value): void {
        parent::setStoreName_1($value);
    }
    public function getStoreName_0(): dynamic {
        return parent::getStoreName_0();
    }
    public function jinit_TransformInfoHttpStore_3(dynamic $a1, dynamic $a2, dynamic $a3): this {
        if ((\JR::isA($a1, 'HashMap') || $a1 === null) && (\JR::isA($a2, 'HashMap') || $a2 === null) && (\JR::isA($a3, 'PageContext') || $a3 === null)) {
            return $this->jinit_TransformInfoHttpStore_3_HashMap_HashMap_PageContext($a1, $a2, $a3);
        }
        if ((\JR::isA($a1, 'StoreFrontInterface') || $a1 === null) && (\JR::isA($a2, 'HashMap') || $a2 === null) && (\JR::isA($a3, 'PageContext') || $a3 === null)) {
            return $this->jinit_TransformInfoHttpStore_3_StoreFrontInterface_HashMap_PageContext($a1, $a2, $a3);
        }
        return $this->jinit_TransformInfoHttpStore_3_HashMap_HashMap_PageContext($a1, $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoHttpStore(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfoHttpStore::jclinit();
}

