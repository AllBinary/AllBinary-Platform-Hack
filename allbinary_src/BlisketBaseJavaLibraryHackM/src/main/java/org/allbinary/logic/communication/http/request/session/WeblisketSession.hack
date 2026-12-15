// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\request\session;

class WeblisketSession extends \java\lang\Object_ implements \org\allbinary\logic\communication\http\request\session\WeblisketSessionInterface {
    public dynamic $session = null;
    public static bool $jci_WeblisketSession = false;

    public static function jclinit(): void {
        if (self::$jci_WeblisketSession) {
            return;
        }
        self::$jci_WeblisketSession = true;
    }

    public function initFields_WeblisketSession(): this {
        return $this;
    }
    public function jinit_WeblisketSession_2_HashMap_PageContext(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_WeblisketSession_2($hashMap, $pageContext->getRequest_0());
        return $this;
    }
    public function jinit_WeblisketSession_2_HashMap_HttpServletRequest(dynamic $hashMap, dynamic $httpServletRequest): this {
        $this->jinit_Object_0();
        $this->initFields_WeblisketSession();
        $propertiesHashMap = $hashMap;
        $request = $httpServletRequest;
        $this->session = $request->getSession_1(true);
        if (($this->getStoreName_0() === null)) {
            $this->setStoreName_1($propertiesHashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME));
        }
        return $this;
    }
    public function getId_0(): dynamic {
        return $this->session->getId_0();
    }
    public function setPassword_1(dynamic $password): void {
        $this->session->setAttribute_2(\org\allbinary\business\user\UserData::$PASSWORD, $password);
    }
    public function setUserName_1(dynamic $userName): void {
        $this->session->setAttribute_2(\org\allbinary\business\user\UserData::$USERNAME, $userName);
    }
    public function setPaymentMethod_1(dynamic $value): void {
        $this->session->setAttribute_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME), $value);
    }
    public function setAuthenticated_0(): void {
        $this->session->setAttribute_2(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$AUTHENTICATED, \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE_STRING);
    }
    public function setRole_1(dynamic $aRole): void {
        $this->session->setAttribute_2(\JV::toString_0(\org\allbinary\business\user\role\UserRoleData::$NAME), $aRole);
    }
    public function setAttempts_1(dynamic $value): void {
        $this->session->setAttribute_2(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$ATTEMPTS, $value);
    }
    public function setTimeout_1(dynamic $value): void {
        $this->session->setAttribute_2(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$TIMEOUT, $value);
    }
    public function setStoreName_1(dynamic $value): void {
        $this->session->setAttribute_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $value);
    }
    public function getWebAppPath_0(): dynamic {
        return $this->session->getAttribute_1(\org\allbinary\globals\GLOBALS2::$WEBAPPPATH);
    }
    public function getUserName_0(): dynamic {
        return $this->session->getAttribute_1(\org\allbinary\business\user\UserData::$USERNAME);
    }
    public function getPassword_0(): dynamic {
        return $this->session->getAttribute_1(\org\allbinary\business\user\UserData::$PASSWORD);
    }
    public function getPaymentMethod_0(): dynamic {
        return $this->session->getAttribute_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME));
    }
    public function getAuthentication_0(): dynamic {
        return $this->session->getAttribute_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$AUTHENTICATED);
    }
    public function getAttempts_0(): dynamic {
        return $this->session->getAttribute_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$ATTEMPTS);
    }
    public function getTimeout_0(): dynamic {
        return $this->session->getAttribute_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$TIMEOUT);
    }
    public function getStoreName_0(): dynamic {
        return $this->session->getAttribute_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
    }
    public function getRole_0(): dynamic {
        $userRole = $this->session->getAttribute_1(\JV::toString_0(\org\allbinary\business\user\role\UserRoleData::$NAME));
        if (($userRole !== null)) {
            return \org\allbinary\business\user\role\UserRoleB::getRole_1($userRole->getBasicUserRole_0()->getRole_0());
        } else {
            return null;
        }
    }
    public function getOrder_0(): dynamic {
        $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->getStoreName_0());
        $basketName = $storeFrontInterface->getBasketName_0();
        if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($basketName))) {
            $orderInterface = $this->session->getAttribute_1($basketName);
            if (($orderInterface === null)) {
                $orderInterface = (new \org\allbinary\business\user\commerce\inventory\order\Order())->jinit_Order_1((new \org\allbinary\business\user\commerce\inventory\basket\Basket())->jinit_Basket_0());
            }
            $this->session->setAttribute_2($basketName, $orderInterface);
            return $orderInterface;
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Basket Name Not Found'));
        }
    }
    public function setAuthenticated_1(bool $value): void {
        $this->session->setAttribute_2(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$AUTHENTICATED, \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE_STRING);
    }
    public function clear_0(): void {
        $this->session->removeAttribute_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$AUTHENTICATED);
        $this->session->removeAttribute_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$TIMEOUT);
        $this->session->removeAttribute_1(\JV::toString_0(\org\allbinary\business\user\role\UserRoleData::$NAME));
        $this->session->removeAttribute_1(\org\allbinary\business\user\UserData::$USERNAME);
    }
    public function getCreationTime_0(): int {
        return $this->session->getCreationTime_0();
    }
    public function getLastAccessedTime_0(): int {
        return $this->session->getLastAccessedTime_0();
    }
    public function removeBasket_0(): void {
        $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->getStoreName_0());
        $basketName = $storeFrontInterface->getBasketName_0();
        if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($basketName))) {
            $this->session->removeAttribute_1($basketName);
        }
    }
    public function jinit_WeblisketSession_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isA($a1, 'HashMap') || $a1 === null) && (\JR::isA($a2, 'PageContext') || $a2 === null)) {
            return $this->jinit_WeblisketSession_2_HashMap_PageContext($a1, $a2);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null) && (\JR::isA($a2, 'HttpServletRequest') || $a2 === null)) {
            return $this->jinit_WeblisketSession_2_HashMap_HttpServletRequest($a1, $a2);
        }
        return $this->jinit_WeblisketSession_2_HashMap_PageContext($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_WeblisketSession(): void {
    \org\allbinary\logic\communication\http\request\session\WeblisketSession::jclinit();
}

