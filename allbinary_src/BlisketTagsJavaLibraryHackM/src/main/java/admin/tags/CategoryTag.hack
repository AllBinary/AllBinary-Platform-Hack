// Generated Code Do Not Modify
namespace admin\tags;

class CategoryTag extends \admin\tags\TableTag {
    public dynamic $logUtil = null;
    public dynamic $xsl = null;
    public static bool $jci_CategoryTag = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryTag) {
            return;
        }
        self::$jci_CategoryTag = true;
    }

    public function initFields_CategoryTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CategoryTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_CategoryTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\CategoryHelperFactory())->jinit_CategoryHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\CategoryRequestHelperFactory())->jinit_CategoryRequestHelperFactory_0());
        return $this;
    }
    public function setXsl_1(dynamic $value): void {
        $this->xsl = $value;
    }
    public function viewCategory_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\CategoryRequestHelperFactory())->jinit_CategoryRequestHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2('viewCategory', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70199) {
            $jcN70199 = \JR::caught($jxN70199);
            if (($jcN70199 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70199;
            throw \JR::t($e);
            } else if (($jcN70199 is \java\lang\Exception)) {
                $e = $jcN70199;
            $error = 'Failed to view a Category';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'viewCategory()', $e);
            }
            return $error;
            } else {
                throw $jxN70199;
            }
        }
    }
    public function viewCategories_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\CategoryRequestHelperFactory())->jinit_CategoryRequestHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2('viewCategories', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70737) {
            $jcN70737 = \JR::caught($jxN70737);
            if (($jcN70737 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70737;
            throw \JR::t($e);
            } else if (($jcN70737 is \java\lang\Exception)) {
                $e = $jcN70737;
            $error = 'Failed to view a Categories';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'viewCategories()', $e);
            }
            return $error;
            } else {
                throw $jxN70737;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if ($this->isEnabled_0()) {
                if (($this->getCommand_0() !== null)) {
                    $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->TEMPLATEFILENAME, $this->xsl);
                    if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\category\CategoryData::getInstance_0()->VIEW) == 0)) {
                        $output = $this->viewCategory_0();
                        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGEXTRAOUTPUT)) {
                            $this->pageContext->getOut_0()->print_1($output);
                        }
                    } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\category\CategoryData::getInstance_0()->VIEW) == 0)) {
                        $output = $this->viewCategories_0();
                        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGEXTRAOUTPUT)) {
                            $this->pageContext->getOut_0()->print_1($output);
                        }
                    } else {
                        return parent::doStartTag_0();
                    }
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71275) {
            $jcN71275 = \JR::caught($jxN71275);
            if (($jcN71275 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71275;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71275 is \java\lang\Exception)) {
                $e = $jcN71275;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71275;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryTag(): void {
    \admin\tags\CategoryTag::jclinit();
}

