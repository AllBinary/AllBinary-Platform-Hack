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
        } catch (\Throwable $jxN69452) {
            $jcN69452 = \JR::caught($jxN69452);
            if (($jcN69452 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN69452;
            $error = ((('Failed To Get Instance Args: HashMap=' . \JR::s($hashMap->toString_0())) . ' HttpServletRequest=') . \JR::str($httpServletRequest));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $logUtil->put_4($error, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN69452 is \java\lang\Exception)) {
                $e = $jcN69452;
            $error = 'Failed To Get Instance';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $logUtil->put_4($error, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return null;
            } else {
                throw $jxN69452;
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
        } catch (\Throwable $jxN70554) {
            $jcN70554 = \JR::caught($jxN70554);
            if (($jcN70554 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70554;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $error = ((('Failed To Get Instance Args: HashMap=' . \JR::s($hashMap->toString_0())) . ' PageContext=') . \JR::str($pageContext));
                $logUtil->put_4($error, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN70554 is \java\lang\Exception)) {
                $e = $jcN70554;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return null;
            } else {
                throw $jxN70554;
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
        } catch (\Throwable $jxN71683) {
            $jcN71683 = \JR::caught($jxN71683);
            if (($jcN71683 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71683;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $error = ((('Failed To Get Instance Args: HashMap=' . \JR::s($hashMap->toString_0())) . ' PageContext=') . \JR::str($pageContext));
                $logUtil->put_4($error, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN71683 is \java\lang\Exception)) {
                $e = $jcN71683;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return null;
            } else {
                throw $jxN71683;
            }
        }
    }
    public static function getInstance_3(dynamic $abeClientInformation, dynamic $factoryName, dynamic $className): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            $anyType = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_2($abeClientInformation, $className);
            return $anyType;
        } catch (\Throwable $jxN72922) {
            $jcN72922 = \JR::caught($jxN72922);
            if (($jcN72922 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN72922;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            throw \JR::t($e);
            } else if (($jcN72922 is \java\lang\Exception)) {
                $e = $jcN72922;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, (\JR::s($factoryName) . '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e);
            }
            return null;
            } else {
                throw $jxN72922;
            }
        }
    }
    public static function getInstance_5(dynamic $a1, dynamic $a2, dynamic $a3, dynamic $a4, dynamic $a5): dynamic {
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isStr($a3) || $a3 === null) && (\JR::isA($a4, 'HashMap') || $a4 === null) && (\JR::isA($a5, 'HttpServletRequest') || $a5 === null)) {
            return self::getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest($a1, $a2, $a3, $a4, $a5);
        }
        if ((\JR::isA($a1, 'AbeClientInformationInterface') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && (\JR::isStr($a3) || $a3 === null) && (\JR::isA($a4, 'HashMap') || $a4 === null) && (\JR::isA($a5, 'PageContext') || $a5 === null)) {
            return self::getInstance_5_AbeClientInformationInterface_String_String_HashMap_PageContext($a1, $a2, $a3, $a4, $a5);
        }
        return self::getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest($a1, $a2, $a3, $a4, $a5);
    }
}

<<__DynamicallyCallable>>
function jclinit_HelperFactory(): void {
    \admin\taghelpers\HelperFactory::jclinit();
}

