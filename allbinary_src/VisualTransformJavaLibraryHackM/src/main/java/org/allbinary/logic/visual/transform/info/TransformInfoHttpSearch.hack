// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfoHttpSearch extends \org\allbinary\logic\visual\transform\info\TransformInfoHttp {
    public static bool $jci_TransformInfoHttpSearch = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoHttpSearch) {
            return;
        }
        self::$jci_TransformInfoHttpSearch = true;
    }

    public function initFields_TransformInfoHttpSearch(): this {
        return $this;
    }
    public function jinit_TransformInfoHttpSearch_1(dynamic $searchRequest): this {
        $this->jinit_TransformInfoHttp_2($searchRequest->getPropertiesHashMap_0(), $searchRequest->getPageContext_0());
        $this->initFields_TransformInfoHttpSearch();
        if (($searchRequest->getStoreFront_0()->getName_0() !== null)) {
            $this->setStoreName_1($searchRequest->getStoreFront_0()->getName_0());
        } else {
            $this->setStoreName_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        }
        $dataFileName = $searchRequest->getXslFile_0();
        $this->setTemplateFile_1($dataFileName);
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
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoHttpSearch(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfoHttpSearch::jclinit();
}

