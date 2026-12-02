// Generated Code Do Not Modify
namespace admin\tags;

class StaticPagesTag extends \admin\tags\TableTag {
    public dynamic $logUtil = null;
    public dynamic $xslFile = null;
    public static bool $jci_StaticPagesTag = false;

    public static function jclinit(): void {
        if (self::$jci_StaticPagesTag) {
            return;
        }
        self::$jci_StaticPagesTag = true;
    }

    public function initFields_StaticPagesTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StaticPagesTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_StaticPagesTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\StaticPagesHelperFactory())->jinit_StaticPagesHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\StaticPagesRequestHelperFactory())->jinit_StaticPagesRequestHelperFactory_0());
        return $this;
    }
    public function setXsl_1(dynamic $value): void {
        $this->xslFile = $value;
    }
    public function generateStaticPages_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\StaticPagesRequestHelperFactory())->jinit_StaticPagesRequestHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2('generateStaticPages', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70258) {
            $jcN70258 = \JR::caught($jxN70258);
            if (($jcN70258 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70258;
            throw \JR::t($e);
            } else if (($jcN70258 is \java\lang\Exception)) {
                $e = $jcN70258;
            $error = 'Failed to generate staticpages table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'generateStaticPages()', $e);
            }
            return $error;
            } else {
                throw $jxN70258;
            }
        }
    }
    public function makePublic_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\StaticPagesRequestHelperFactory())->jinit_StaticPagesRequestHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2('makePublic', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70800) {
            $jcN70800 = \JR::caught($jxN70800);
            if (($jcN70800 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70800;
            throw \JR::t($e);
            } else if (($jcN70800 is \java\lang\Exception)) {
                $e = $jcN70800;
            $error = 'Failed to makePublic';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'makePublic()', $e);
            }
            return $error;
            } else {
                throw $jxN70800;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if ($this->isEnabled_0()) {
                if (($this->getCommand_0() !== null)) {
                    if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\logic\control\search\SearchData::$GENERATESTATICPAGES) == 0)) {
                        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->TEMPLATEFILENAME, $this->xslFile);
                        $output = $this->generateStaticPages_0();
                        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGEXTRAOUTPUT)) {
                            $this->pageContext->getOut_0()->print_1($output);
                        }
                    } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\logic\control\search\SearchData::$MAKEPUBLIC) == 0)) {
                        $output = $this->makePublic_0();
                        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGEXTRAOUTPUT)) {
                            $this->pageContext->getOut_0()->print_1($output);
                        }
                    } else {
                        return parent::doStartTag_0();
                    }
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71338) {
            $jcN71338 = \JR::caught($jxN71338);
            if (($jcN71338 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71338;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71338 is \java\lang\Exception)) {
                $e = $jcN71338;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71338;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticPagesTag(): void {
    \admin\tags\StaticPagesTag::jclinit();
}

