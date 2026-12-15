// Generated Code Do Not Modify
namespace tags;

class ModifyTag extends \tags\HelperTag {
    public dynamic $logUtil = null;
    public static bool $jci_ModifyTag = false;

    public static function jclinit(): void {
        if (self::$jci_ModifyTag) {
            return;
        }
        self::$jci_ModifyTag = true;
    }

    public function initFields_ModifyTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ModifyTag_1(dynamic $tagHelperFactoryInterface): this {
        $this->jinit_HelperTag_1($tagHelperFactoryInterface);
        $this->initFields_ModifyTag();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function insert_0(): dynamic {
        try {
            $helperClass = \JR::getClass($this->getHelper_0());
            $method = $helperClass->getMethod_2('insert', null);
            $result = $method->invoke_2($this->getHelper_0(), null);
            return $result;
        } catch (\Throwable $jxN69754) {
            $jcN69754 = \JR::caught($jxN69754);
            if (($jcN69754 is \java\lang\Exception)) {
                $e = $jcN69754;
            $error = 'Failed to insert';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'insert()', $e);
            }
            return $error;
            } else {
                throw $jxN69754;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            $helperClass = \JR::getClass($this->getHelper_0());
            $method = $helperClass->getMethod_2($this->commonStrings->delete, null);
            $result = $method->invoke_2($this->getHelper_0(), null);
            return $result;
        } catch (\Throwable $jxN70186) {
            $jcN70186 = \JR::caught($jxN70186);
            if (($jcN70186 is \java\lang\Exception)) {
                $e = $jcN70186;
            $error = 'Failed to delete';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
            }
            return $error;
            } else {
                throw $jxN70186;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $helperClass = \JR::getClass($this->getHelper_0());
            $method = $helperClass->getMethod_2('update', null);
            $result = $method->invoke_2($this->getHelper_0(), null);
            return $result;
        } catch (\Throwable $jxN70630) {
            $jcN70630 = \JR::caught($jxN70630);
            if (($jcN70630 is \java\lang\Exception)) {
                $e = $jcN70630;
            $error = 'Failed to update';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN70630;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $request = $this->pageContext->getRequest_0();
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Command: ');
                $stringBuffer->append_1($this->getCommand_0());
                $stringBuffer->append_1(' Request URI: ');
                $stringBuffer->append_1($request->getRequestURI_0());
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->tagStrings->DO_START_TAG);
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            }
            if (($this->getCommand_0() !== null)) {
                $this->setHelper_0();
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                if ((\JV::compareTo_1($this->getCommand_0(), $commonStrings->INSERT) == 0)) {
                    $output = $this->insert_0();
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGEXTRAOUTPUT)) {
                        $this->pageContext->getOut_0()->print_1((\JR::s($output) . '<br />'));
                    }
                } else if ((\JV::compareTo_1($this->getCommand_0(), $commonStrings->DELETE) == 0)) {
                    $output = $this->delete_0();
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGEXTRAOUTPUT)) {
                        $this->pageContext->getOut_0()->print_1((\JR::s($output) . '<br />'));
                    }
                } else if ((\JV::compareTo_1($this->getCommand_0(), $commonStrings->UPDATE) == 0)) {
                    $output = $this->update_0();
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGEXTRAOUTPUT)) {
                        $this->pageContext->getOut_0()->print_1((\JR::s($output) . '<br />'));
                    }
                }
            }
            return $this->EVAL_BODY_INCLUDE;
        } catch (\Throwable $jxN71062) {
            $jcN71062 = \JR::caught($jxN71062);
            if (($jcN71062 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71062;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71062 is \java\lang\Exception)) {
                $e = $jcN71062;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71062;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ModifyTag(): void {
    \tags\ModifyTag::jclinit();
}

