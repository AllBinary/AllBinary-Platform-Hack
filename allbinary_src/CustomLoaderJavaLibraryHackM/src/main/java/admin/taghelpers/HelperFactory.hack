// Generated Code Do Not Modify
namespace admin\taghelpers;

class HelperFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_HelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_HelperFactory) {
            return;
        }
        self::$jci_HelperFactory = true;
    }

    public function initFields_HelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_HelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HelperFactory();
        return $this;
    }
    public static function getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest(dynamic $abeClientInformation, dynamic $factoryName, dynamic $className, dynamic $hashMap, dynamic $httpServletRequest): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            $params = \JR::newArray(2, null);
            $classes = \JR::newArray(2, null);
            $abeFactory = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0();
            $classes->a[0] = \JR::getClass($hashMap);
            $classes->a[1] = $abeFactory->getClass_2($abeClientInformation, 'javax.servlet.http.HttpServletRequest');
            $params->a[0] = $hashMap;
            $params->a[1] = $httpServletRequest;
            $anyType = $abeFactory->getInstance_4($abeClientInformation, $className, $classes, $params);
            return $anyType;
        } catch (\Throwable $jxN69421) {
            $jcN69421 = \JR::caught($jxN69421);
            if (($jcN69421 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN69421;
            $error = ((('Failed To Get Instance Args: HashMap=' . \JR::s($hashMap->toString_0())) . ' HttpServletRequest=') . \JR::str($httpServletRequest));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $logUtil->put_4($error, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN69421 is \java\lang\Exception)) {
                $e = $jcN69421;
            $error = 'Failed To Get Instance';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $logUtil->put_4($error, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return null;
            } else {
                throw $jxN69421;
            }
        }
    }
    public static function getInstance_5_AbeClientInformationInterface_String_String_HashMap_PageContext(dynamic $abeClientInformation, dynamic $factoryName, dynamic $className, dynamic $hashMap, dynamic $pageContext): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            $params = \JR::newArray(2, null);
            $classes = \JR::newArray(2, null);
            $abeFactory = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0();
            $classes->a[0] = \JR::getClass($hashMap);
            $classes->a[1] = $abeFactory->getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext');
            $params->a[0] = $hashMap;
            $params->a[1] = $pageContext;
            $anyType = $abeFactory->getInstance_4($abeClientInformation, $className, $classes, $params);
            return $anyType;
        } catch (\Throwable $jxN70523) {
            $jcN70523 = \JR::caught($jxN70523);
            if (($jcN70523 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70523;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $error = ((('Failed To Get Instance Args: HashMap=' . \JR::s($hashMap->toString_0())) . ' PageContext=') . \JR::str($pageContext));
                $logUtil->put_4($error, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN70523 is \java\lang\Exception)) {
                $e = $jcN70523;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return null;
            } else {
                throw $jxN70523;
            }
        }
    }
    public static function getInstance_6(dynamic $abeClientInformation, dynamic $factoryName, dynamic $className, dynamic $hashMap, dynamic $specialhashMap, dynamic $pageContext): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            $params = \JR::newArray(3, null);
            $classes = \JR::newArray(3, null);
            $abeFactory = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0();
            $classes->a[0] = \JR::getClass($hashMap);
            $classes->a[1] = \JR::getClass($specialhashMap);
            $classes->a[2] = $abeFactory->getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext');
            $params->a[0] = $hashMap;
            $params->a[1] = $specialhashMap;
            $params->a[2] = $pageContext;
            $anyType = $abeFactory->getInstance_4($abeClientInformation, $className, $classes, $params);
            return $anyType;
        } catch (\Throwable $jxN71652) {
            $jcN71652 = \JR::caught($jxN71652);
            if (($jcN71652 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71652;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $error = ((('Failed To Get Instance Args: HashMap=' . \JR::s($hashMap->toString_0())) . ' PageContext=') . \JR::str($pageContext));
                $logUtil->put_4($error, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN71652 is \java\lang\Exception)) {
                $e = $jcN71652;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return null;
            } else {
                throw $jxN71652;
            }
        }
    }
    public static function getInstance_3(dynamic $abeClientInformation, dynamic $factoryName, dynamic $className): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            $anyType = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_2($abeClientInformation, $className);
            return $anyType;
        } catch (\Throwable $jxN72891) {
            $jcN72891 = \JR::caught($jxN72891);
            if (($jcN72891 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN72891;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN72891 is \java\lang\Exception)) {
                $e = $jcN72891;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return null;
            } else {
                throw $jxN72891;
            }
        }
    }
    public static function getInstance_5(dynamic $a1, dynamic $a2, dynamic $a3, dynamic $a4, dynamic $a5): dynamic {
        if (\JR::isA($a1, 'AbeClientInformationInterface') && \JR::isStr($a2) && \JR::isStr($a3) && \JR::isA($a4, 'HashMap') && \JR::isA($a5, 'HttpServletRequest')) {
            return self::getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest($a1, $a2, $a3, $a4, $a5);
        }
        if (\JR::isA($a1, 'AbeClientInformationInterface') && \JR::isStr($a2) && \JR::isStr($a3) && \JR::isA($a4, 'HashMap') && \JR::isA($a5, 'PageContext')) {
            return self::getInstance_5_AbeClientInformationInterface_String_String_HashMap_PageContext($a1, $a2, $a3, $a4, $a5);
        }
        return self::getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest($a1, $a2, $a3, $a4, $a5);
    }
}

<<__DynamicallyCallable>>
function jclinit_HelperFactory(): void {
    \admin\taghelpers\HelperFactory::jclinit();
}

