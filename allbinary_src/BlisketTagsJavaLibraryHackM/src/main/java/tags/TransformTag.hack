// Generated Code Do Not Modify
namespace tags;

class TransformTag extends \tags\transform\info\TransformInfoTag {
    public dynamic $logUtil = null;
    public static bool $jci_TransformTag = false;

    public static function jclinit(): void {
        if (self::$jci_TransformTag) {
            return;
        }
        self::$jci_TransformTag = true;
    }

    public function initFields_TransformTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TransformTag_0(): this {
        $this->jinit_TransformInfoTag_1((new \taghelpers\ViewHelperFactory())->jinit_ViewHelperFactory_0());
        $this->initFields_TransformTag();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function jinit_TransformTag_1(dynamic $tagHelperFactoryInterface): this {
        $this->jinit_TransformInfoTag_1($tagHelperFactoryInterface);
        $this->initFields_TransformTag();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function view_0(): dynamic {
        try {
            $result = \JR::getClass($this->getHelper_0())->getMethod_2('view', null)->invoke_2($this->getHelper_0(), null);
            return $result;
        } catch (\Throwable $jxN69232) {
            $jcN69232 = \JR::caught($jxN69232);
            if (($jcN69232 is \java\lang\Exception)) {
                $e = $jcN69232;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69232;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $this->logUtil->putF_3(("Creating with: \n" . \JR::s(\JV::toString_0($this->getPropertiesHashMap_0()))), $this, $this->tagStrings->DO_START_TAG);
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('ViewTag Start For: ');
                $stringBuffer->append_1($this->getName_0());
                $stringBuffer->append_1("\nViewFile: ");
                $stringBuffer->append_1($this->getObjectFile_0());
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->tagStrings->DO_START_TAG);
            }
            $this->setHelper_0();
            $this->pageContext->getOut_0()->print_1($this->view_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $this->logUtil->putF_3('Tag End', $this, $this->tagStrings->DO_START_TAG);
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN69563) {
            $jcN69563 = \JR::caught($jxN69563);
            if (($jcN69563 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN69563;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN69563 is \java\lang\Exception)) {
                $e = $jcN69563;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN69563;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformTag(): void {
    \tags\TransformTag::jclinit();
}

