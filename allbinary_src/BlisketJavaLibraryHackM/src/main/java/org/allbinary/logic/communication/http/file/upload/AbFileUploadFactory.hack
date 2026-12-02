// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\file\upload;

class AbFileUploadFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_AbFileUploadFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AbFileUploadFactory) {
            return;
        }
        self::$jci_AbFileUploadFactory = true;
        self::$instance = (new \org\allbinary\logic\communication\http\file\upload\AbFileUploadFactory())->jinit_AbFileUploadFactory_0();
    }

    public function initFields_AbFileUploadFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AbFileUploadFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbFileUploadFactory();
        return $this;
    }
    public function getFileItemStreamList_1(dynamic $httpServletRequest): dynamic {
        try {
            $fileUpload = (new \org\allbinary\logic\communication\http\file\upload\AbFileUpload())->jinit_AbFileUpload_1((new \org\allbinary\logic\communication\http\AbFileItemFactory())->jinit_AbFileItemFactory_0());
            $iterator = $fileUpload->getItemIterator_1($httpServletRequest);
            $items = (new \java\util\ArrayList())->jinit_ArrayList_0();
            while ($iterator->hasNext_0()) {
                $fileItemStream = $iterator->next_0();
                \org\allbinary\logic\communication\http\file\upload\HttpFileUploadUtil::log_1($fileItemStream);
                $fileItem = (new \org\allbinary\logic\communication\http\file\upload\AbFileItem())->jinit_AbFileItem_3($fileItemStream->getName_0(), $fileItemStream->getFieldName_0(), \org\apache\commons\fileupload\FileItemUtil::getInstance_0()->getBytes_1($fileItemStream));
                $items->add_1($fileItem);
            }
            return $items;
        } catch (\Throwable $jxN77746) {
            $jcN77746 = \JR::caught($jxN77746);
            if (($jcN77746 is \java\lang\Exception)) {
                $e = $jcN77746;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->HTTPERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'get()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN77746;
            }
        }
    }
    public function getFileItemList_1(dynamic $httpServletRequest): dynamic {
        try {
            $abFileUpload = (new \org\allbinary\logic\communication\http\file\upload\AbFileUpload())->jinit_AbFileUpload_1((new \org\allbinary\logic\communication\http\AbFileItemFactory())->jinit_AbFileItemFactory_0());
            return $abFileUpload->parseRequest_1($httpServletRequest);
        } catch (\Throwable $jxN78431) {
            $jcN78431 = \JR::caught($jxN78431);
            if (($jcN78431 is \java\lang\Exception)) {
                $e = $jcN78431;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->HTTPERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'get()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN78431;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFileUploadFactory(): void {
    \org\allbinary\logic\communication\http\file\upload\AbFileUploadFactory::jclinit();
}

