// Generated Code Do Not Modify
namespace views\admin\inventory;

class AddFileValidationView extends \views\admin\inventory\InventoryItemView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $basicItemData = null;
    public static bool $jci_AddFileValidationView = false;
    public static dynamic $ADDPRODUCT = 'Add Product';
    public static dynamic $NEXTSTEP = null;

    public static function jclinit(): void {
        if (self::$jci_AddFileValidationView) {
            return;
        }
        self::$jci_AddFileValidationView = true;
        self::$NEXTSTEP = (\JR::s(\org\allbinary\string\CommonLabels::getInstance_0()->NEXT) . ' Step');
    }

    public function initFields_AddFileValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        return $this;
    }
    public function jinit_AddFileValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_InventoryItemView_1($transformInfoInterface);
        $this->initFields_AddFileValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $command = $this->getRequestHashMap_0()->get_1(\org\allbinary\globals\GLOBALS2::$ADMINCOMMAND);
            if ((\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($command) || (((\JS::compareTo_1($command, self::$ADDPRODUCT) != 0) && (\JS::compareTo_1($command, self::$NEXTSTEP) != 0))))) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                    $stringBuffer->append_1('Invalid AdminCommand: ');
                    $stringBuffer->append_1($command);
                    $stringBuffer->append_1(' must be: ');
                    $stringBuffer->append_1(self::$ADDPRODUCT);
                    $stringBuffer->append_1(' or ');
                    $stringBuffer->append_1(self::$NEXTSTEP);
                    $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->commonStrings->IS_VALID);
                }
                return false;
            }
            $basicItemValidation = (new \org\allbinary\business\user\commerce\inventory\item\BasicItemValidation())->jinit_BasicItemValidation_1($this->itemInterface);
            if ((\JR::same($basicItemValidation->isValid_0(), false))) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3($basicItemValidation->validationInfo_0(), $this, $this->commonStrings->IS_VALID);
                }
                return false;
            }
            $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->getWeblisketSession_0()->getStoreName_0());
            $this->itemInterface->setCategory_1((\JR::s($storeFrontInterface->getCategoryPath_0()) . \JR::s($this->itemInterface->getCategory_0())));
            $fullCategory = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\globals\URLGLOBALS::getWebappPath_0())->append_1($storeFrontInterface->getCurrentHostNamePath_0())->append_1($this->itemInterface->getCategory_0())->toString_0();
            $categoryFile = \org\allbinary\logic\io\file\AbFile::createAbFile_1($fullCategory);
            if ((!$categoryFile->isDirectory_0())) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3(('Category Does Not Exist: ' . \JR::s($fullCategory)), $this, $this->commonStrings->IS_VALID);
                }
                return false;
            }
            if ((\org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::getInstance_0()->getInventoryEntityInstance_0()->getItem_1($this->itemInterface->getId_0()) !== null)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('Item Already Exists', $this, $this->commonStrings->IS_VALID);
                }
                return false;
            }
            $imageFileItemObject = $this->getRequestHashMap_0()->get_1($this->basicItemData->IMAGE);
            if (\org\allbinary\logic\communication\http\file\upload\HttpFileUploadUtil::getInstance_0()->isValid_1($imageFileItemObject)) {
                $fileItem = $imageFileItemObject;
                $fileName = $fileItem->getName_0();
                $size = $fileItem->getSize_0();
                \org\allbinary\logic\communication\http\file\upload\HttpFileUploadUtil::log_1($fileItem);
                if ((\JR::same($this->isValid_2($fileName, $size), false))) {
                    return false;
                }
            }
            return true;
        } catch (\Throwable $jxN75553) {
            $jcN75553 = \JR::caught($jxN75553);
            if (($jcN75553 is \java\lang\Exception)) {
                $e = $jcN75553;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Exception in validation', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN75553;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $command = $this->getRequestHashMap_0()->get_1(\org\allbinary\globals\GLOBALS2::$ADMINCOMMAND);
            if ((\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($command) || (((\JS::compareTo_1($command, self::$ADDPRODUCT) != 0) && (\JS::compareTo_1($command, self::$NEXTSTEP) != 0))))) {
                return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            }
            $basicItemValidation = (new \org\allbinary\business\user\commerce\inventory\item\BasicItemValidation())->jinit_BasicItemValidation_1($this->itemInterface);
            if ((\JR::same($basicItemValidation->isValid_0(), false))) {
                $stringBuffer->append_1($basicItemValidation->validationInfo_0());
                $stringBuffer->append_1('<br/>');
            }
            $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->getWeblisketSession_0()->getStoreName_0());
            $fullCategory = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\globals\URLGLOBALS::getWebappPath_0())->append_1($storeFrontInterface->getCurrentHostNamePath_0())->append_1($this->itemInterface->getCategory_0())->toString_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('Category: ' . \JR::s($fullCategory)), $this, 'validationInfo()');
            }
            $categoryFile = \org\allbinary\logic\io\file\AbFile::createAbFile_1($fullCategory);
            if ((!$categoryFile->isDirectory_0())) {
                $stringBuffer->append_1('Category ');
                $stringBuffer->append_1($this->itemInterface->getCategory_0());
                $stringBuffer->append_1(' does not exist.<br />');
            }
            try {
                if ((\org\allbinary\data\tables\user\commerce\inventory\item\InventoryEntityFactory::getInstance_0()->getInventoryEntityInstance_0()->getItem_1($this->itemInterface->getId_0()) !== null)) {
                    $stringBuffer->append_1('Id is already in use. Refresh the page for a valid id.<br/>');
                }
            } catch (\Throwable $jxN78735) {
                $jcN78735 = \JR::caught($jxN78735);
                if (($jcN78735 is \org\allbinary\business\user\commerce\money\MoneyException)) {
                    $e = $jcN78735;
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('Existing Item With MoneyException', $this, 'validationInfo()');
                }
                } else {
                    throw $jxN78735;
                }
            }
            $anyType = $this->getRequestHashMap_0()->get_1($this->basicItemData->IMAGE);
            if (\org\allbinary\logic\communication\http\file\upload\HttpFileUploadUtil::getInstance_0()->isValid_1($anyType)) {
                $fileItem = $anyType;
                $fileName = $fileItem->getName_0();
                $fileItemFieldName = $fileItem->getFieldName_0();
                $size = $fileItem->getSize_0();
                $this->validationInfo_4($stringBuffer, $fileName, $fileItemFieldName, $size);
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN77786) {
            $jcN77786 = \JR::caught($jxN77786);
            if (($jcN77786 is \java\lang\Exception)) {
                $e = $jcN77786;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN77786;
            }
        }
    }
    public function isValid_2(dynamic $fileName, int $size): dynamic {
        $fileData = \org\allbinary\logic\io\file\FileData::getInstance_0();
        if (($size > $fileData->MINIMAGEFILESIZE)) {
            if (($size < $fileData->MAXIMAGEFILESIZE)) {
                if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isValidRequired_3($fileName, $fileData->MINLEN, $fileData->MAXLEN))) {
                    return false;
                } else {
                    $pathData = \org\allbinary\logic\io\path\AbPathData::getInstance_0();
                    $extension = $pathData->getExtension_1($fileName);
                    $uploadMedia = \org\allbinary\logic\communication\http\file\upload\media\UploadMediaSingleton::getInstance_0();
                    if (((!$uploadMedia->isWriterSupported_1($extension)) && (!$uploadMedia->isReaderSupported_1($extension)))) {
                        return false;
                    }
                }
            } else {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                    $stringBuffer->append_1('File Size To Large: ');
                    $stringBuffer->appendlong_1($size);
                    $stringBuffer->append_1('>');
                    $stringBuffer->appendint_1($fileData->MAXIMAGEFILESIZE);
                    $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->commonStrings->IS_VALID);
                }
                return false;
            }
            $this->processImageFiles_0();
        } else {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('File Size To Small: ');
                $stringBuffer->appendlong_1($size);
                $stringBuffer->append_1('>');
                $stringBuffer->appendint_1($fileData->MINIMAGEFILESIZE);
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->commonStrings->IS_VALID);
            }
            return false;
        }
        return true;
    }
    public function validationInfo_4(dynamic $stringBuffer, dynamic $fileName, dynamic $fileItemFieldName, int $size): void {
        $fileData = \org\allbinary\logic\io\file\FileData::getInstance_0();
        if (($size > $fileData->MINIMAGEFILESIZE)) {
            if ((\JS::compareTo_1($fileItemFieldName, $this->basicItemData->IMAGE) == 0)) {
                if (($size < $fileData->MAXIMAGEFILESIZE)) {
                    if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isValidRequired_3($fileName, $fileData->MINLEN, $fileData->MAXLEN))) {
                        $stringBuffer->append_1('FileName must be >');
                        $stringBuffer->appendint_1($fileData->MINLEN);
                        $stringBuffer->append_1(' and <');
                        $stringBuffer->appendint_1($fileData->MAXLEN);
                        $stringBuffer->append_1('<br/>');
                    } else {
                        $pathData = \org\allbinary\logic\io\path\AbPathData::getInstance_0();
                        $extension = $pathData->getExtension_1($fileName);
                        $uploadMedia = \org\allbinary\logic\communication\http\file\upload\media\UploadMediaSingleton::getInstance_0();
                        if (((!$uploadMedia->isWriterSupported_1($extension)) && (!$uploadMedia->isReaderSupported_1($extension)))) {
                            $stringBuffer->append_1('Image type: ');
                            $stringBuffer->append_1($extension);
                            $stringBuffer->append_1(' not supported.<br />');
                        }
                    }
                } else {
                    $stringBuffer->append_1('Image File Is To Large. ');
                    $stringBuffer->appendint_1($fileData->MINIMAGEFILESIZE);
                    $stringBuffer->append_1(' < > ');
                    $stringBuffer->appendint_1($fileData->MAXIMAGEFILESIZE);
                    $stringBuffer->append_1('<br/>');
                }
            }
        } else {
            $stringBuffer->append_1('Image File Is To Small. ');
            $stringBuffer->appendint_1($fileData->MINIMAGEFILESIZE);
            $stringBuffer->append_1(' < > ');
            $stringBuffer->appendint_1($fileData->MAXIMAGEFILESIZE);
            $stringBuffer->append_1('<br/>');
        }
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AddFileValidationView(): void {
    \views\admin\inventory\AddFileValidationView::jclinit();
}

