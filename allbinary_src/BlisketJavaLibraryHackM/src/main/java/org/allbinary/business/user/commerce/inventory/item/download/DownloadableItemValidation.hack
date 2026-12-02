// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item\download;

class DownloadableItemValidation extends \org\allbinary\logic\control\validate\Validation {
    public dynamic $logUtil = null;
    public dynamic $downloadableItem = null;
    public static bool $jci_DownloadableItemValidation = false;

    public static function jclinit(): void {
        if (self::$jci_DownloadableItemValidation) {
            return;
        }
        self::$jci_DownloadableItemValidation = true;
    }

    public function initFields_DownloadableItemValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_DownloadableItemValidation_1(dynamic $downloadableItem): this {
        $this->jinit_Validation_0();
        $this->initFields_DownloadableItemValidation();
        $this->downloadableItem = $downloadableItem;
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if (((($this->downloadableItem->getId_0() === null) || (\JS::length_0($this->downloadableItem->getId_0()) < 1)) || (\JS::length_0($this->downloadableItem->getId_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM))) {
                return false;
            }
            if ((($this->downloadableItem->getId_0() !== null) && (!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isNumber_1($this->downloadableItem->getId_0())))) {
                return false;
            }
            if (((($this->downloadableItem->getSystem_0() === null) || (\JS::length_0($this->downloadableItem->getSystem_0()) < 1)) || (\JS::length_0($this->downloadableItem->getSystem_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING))) {
                return false;
            }
            if (((($this->downloadableItem->getPlatform_0() === null) || (\JS::length_0($this->downloadableItem->getPlatform_0()) < 1)) || (\JS::length_0($this->downloadableItem->getPlatform_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING))) {
                return false;
            }
            if (((($this->downloadableItem->getSpecialName_0() === null) || (\JS::length_0($this->downloadableItem->getSpecialName_0()) < 0)) || (\JS::length_0($this->downloadableItem->getSpecialName_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING))) {
                return false;
            }
            if (((($this->downloadableItem->getVersion_0() === null) || (\JS::length_0($this->downloadableItem->getVersion_0()) < 1)) || (\JS::length_0($this->downloadableItem->getVersion_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING))) {
                return false;
            }
            if (((($this->downloadableItem->getChanges_0() === null) || (\JS::length_0($this->downloadableItem->getChanges_0()) < 1)) || (\JS::length_0($this->downloadableItem->getChanges_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXBLOB))) {
                return false;
            }
            if (($this->downloadableItem->getSize_0() === null)) {
                return false;
            } else {
                $size = \JV::toString_0($this->downloadableItem->getSize_0());
                if (((\JS::length_0($size) < 1) || (\JS::length_0($size) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM))) {
                    return false;
                }
            }
            if (($this->downloadableItem->getValidTime_0() === null)) {
                return false;
            } else {
                $size = \JV::toString_0($this->downloadableItem->getValidTime_0());
                if (((\JS::length_0($size) < 1) || (\JS::length_0($size) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM))) {
                    return false;
                }
            }
            if (($this->downloadableItem->getRetries_0() === null)) {
                return false;
            } else {
                $size = \JS::toString_0($this->downloadableItem->getRetries_0());
                if (((\JS::length_0($size) < 1) || (\JS::length_0($size) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM))) {
                    return false;
                }
            }
            return true;
        } catch (\Throwable $jxN69769) {
            $jcN69769 = \JR::caught($jxN69769);
            if (($jcN69769 is \java\lang\Exception)) {
                $e = $jcN69769;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN69769;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if (((($this->downloadableItem->getId_0() === null) || (\JS::length_0($this->downloadableItem->getId_0()) < 1)) || (\JS::length_0($this->downloadableItem->getId_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM))) {
                $stringBuffer->append_1('Id is invalid. Must be number < ');
                $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM);
                $stringBuffer->append_1(' and > 0 digits.<br/>');
            }
            if ((($this->downloadableItem->getId_0() !== null) && (!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isNumber_1($this->downloadableItem->getId_0())))) {
                $stringBuffer->append_1('Id is invalid. Must be > 0.<br/>');
            }
            if (((($this->downloadableItem->getSystem_0() === null) || (\JS::length_0($this->downloadableItem->getSystem_0()) < 1)) || (\JS::length_0($this->downloadableItem->getSystem_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING))) {
                $stringBuffer->append_1('System value is invalid. Must be < ');
                $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING);
                $stringBuffer->append_1(' and > 0 characters long.<br/>');
            }
            if (((($this->downloadableItem->getPlatform_0() === null) || (\JS::length_0($this->downloadableItem->getPlatform_0()) < 1)) || (\JS::length_0($this->downloadableItem->getPlatform_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING))) {
                $stringBuffer->append_1('Platform value is invalid. Must be < ');
                $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING);
                $stringBuffer->append_1(' and > 0 characters long.<br/>');
            }
            if (((($this->downloadableItem->getSpecialName_0() === null) || (\JS::length_0($this->downloadableItem->getSpecialName_0()) < 0)) || (\JS::length_0($this->downloadableItem->getSpecialName_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING))) {
                $stringBuffer->append_1('Special Name value is invalid. Must be < ');
                $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING);
                $stringBuffer->append_1(' and > 0 characters long.<br/>');
            }
            if (((($this->downloadableItem->getVersion_0() === null) || (\JS::length_0($this->downloadableItem->getVersion_0()) < 1)) || (\JS::length_0($this->downloadableItem->getVersion_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING))) {
                $stringBuffer->append_1('Version value is invalid. Must be < ');
                $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXSTRING);
                $stringBuffer->append_1(' and > 0 characters long.<br/>');
            }
            if (((($this->downloadableItem->getChanges_0() === null) || (\JS::length_0($this->downloadableItem->getChanges_0()) < 0)) || (\JS::length_0($this->downloadableItem->getChanges_0()) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXBLOB))) {
                $stringBuffer->append_1('Changes value is invalid. Must be < ');
                $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXBLOB);
                $stringBuffer->append_1(' and >= 0 characters long.<br/>');
            }
            if (($this->downloadableItem->getSize_0() === null)) {
                $stringBuffer->append_1('File Size is null');
            } else {
                $size = \JV::toString_0($this->downloadableItem->getSize_0());
                if (((\JS::length_0($size) < 1) || (\JS::length_0($size) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM))) {
                    $stringBuffer->append_1('File Size is invalid. Must be number < ');
                    $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM);
                    $stringBuffer->append_1(' and > 0 digits.<br/>');
                }
            }
            if (($this->downloadableItem->getValidTime_0() === null)) {
                $stringBuffer->append_1('Valid Time is null');
            } else {
                $size = \JV::toString_0($this->downloadableItem->getValidTime_0());
                if (((\JS::length_0($size) < 1) || (\JS::length_0($size) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM))) {
                    $stringBuffer->append_1('Valid Time is invalid. Must be number < ');
                    $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM);
                    $stringBuffer->append_1(' and > 0 digits.<br/>');
                }
            }
            if (($this->downloadableItem->getRetries_0() === null)) {
                $stringBuffer->append_1('Retries is null');
            } else {
                $size = \JS::toString_0($this->downloadableItem->getRetries_0());
                if (((\JS::length_0($size) < 1) || (\JS::length_0($size) > \org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM))) {
                    $stringBuffer->append_1('Retries is invalid. Must be number < ');
                    $stringBuffer->appendint_1(\org\allbinary\logic\communication\sql\AbSqlData::$MAXNUM);
                    $stringBuffer->append_1(' and > 0 digits.<br/>');
                }
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71685) {
            $jcN71685 = \JR::caught($jxN71685);
            if (($jcN71685 is \java\lang\Exception)) {
                $e = $jcN71685;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN71685;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_DownloadableItemValidation(): void {
    \org\allbinary\business\user\commerce\inventory\item\download\DownloadableItemValidation::jclinit();
}

