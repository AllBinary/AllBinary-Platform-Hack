// Generated Code Do Not Modify
namespace admin\tags;

class MultipartRequestParamForwardTag extends \tags\CustomTagSupport {
    public dynamic $page = null;
    public dynamic $command = null;
    public dynamic $paramVector = null;
    public static bool $jci_MultipartRequestParamForwardTag = false;

    public static function jclinit(): void {
        if (self::$jci_MultipartRequestParamForwardTag) {
            return;
        }
        self::$jci_MultipartRequestParamForwardTag = true;
    }

    public function initFields_MultipartRequestParamForwardTag(): this {
        return $this;
    }

    public function jinit_MultipartRequestParamForwardTag_0(): this {
        $this->jinit_CustomTagSupport_0();
        $this->initFields_MultipartRequestParamForwardTag();
        return $this;
    }
    public function setPage_1(dynamic $page): void {
        $this->page = $page;
    }
    public function setCommand_1(dynamic $command): void {
        $this->command = $command;
    }
    public function setParamVector_1(dynamic $paramVector): void {
        $this->paramVector = $paramVector;
    }
    public function doStartTag_0(): int {
        try {
            $parentTag = $this->getParent_0();
            \admin\tags\ParentInventoryTagHelper::getInstance_0()->isValid_2($this, $parentTag);
            $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $hashMap->put_2(\admin\tags\AbTagData::$PARENT, $parentTag);
            $multipartRequestParamForwardHelper = (new \admin\taghelpers\MultipartRequestParamForwardHelper())->jinit_MultipartRequestParamForwardHelper_5($parentTag, $this->page, $this->command, $this->paramVector, $this->pageContext);
            $multipartRequestParamForwardHelper->forward_0();
            return \javax\servlet\jsp\tagext\Tag::$SKIP_BODY;
        } catch (\Throwable $jxN69215) {
            $jcN69215 = \JR::caught($jxN69215);
            if (($jcN69215 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN69215;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return \javax\servlet\jsp\tagext\Tag::$SKIP_BODY;
            } else if (($jcN69215 is \java\lang\Exception)) {
                $e = $jcN69215;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return \javax\servlet\jsp\tagext\Tag::$SKIP_BODY;
            } else {
                throw $jxN69215;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MultipartRequestParamForwardTag(): void {
    \admin\tags\MultipartRequestParamForwardTag::jclinit();
}

