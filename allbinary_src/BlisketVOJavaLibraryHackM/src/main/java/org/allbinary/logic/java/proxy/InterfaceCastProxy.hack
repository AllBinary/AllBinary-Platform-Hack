// Generated Code Do Not Modify
namespace org\allbinary\logic\java\proxy;

class InterfaceCastProxy extends \java\lang\Object_ implements \java\lang\reflect\InvocationHandler {
    public dynamic $anyType = null;
    public static bool $jci_InterfaceCastProxy = false;

    public static function jclinit(): void {
        if (self::$jci_InterfaceCastProxy) {
            return;
        }
        self::$jci_InterfaceCastProxy = true;
    }

    public function initFields_InterfaceCastProxy(): this {
        return $this;
    }
    public function jinit_InterfaceCastProxy_1(dynamic $anyType): this {
        $this->jinit_Object_0();
        $this->initFields_InterfaceCastProxy();
        $this->anyType = $anyType;
        return $this;
    }
    public static function newInstance_1(dynamic $anyType): dynamic {
        return \java\lang\reflect\Proxy::newProxyInstance_3(\JR::getClass($anyType)->getClassLoader_0(), \JR::getClass($anyType)->getInterfaces_0(), (new \org\allbinary\logic\java\proxy\InterfaceCastProxy())->jinit_InterfaceCastProxy_1($anyType));
    }
    public function invoke_3(dynamic $proxyObject, dynamic $proxyMethod, dynamic $proxyArgs): dynamic {
        $methodName = $proxyMethod->getName_0();
        $realMethod = \JR::getClass($this->anyType)->getMethod_2($methodName, $proxyMethod->getParameterTypes_0());
        if ((!$realMethod->isAccessible_0())) {
            $realMethod->setAccessible_1(true);
        }
        return $proxyMethod->invoke_2($this->anyType, $proxyArgs);
    }
}

<<__DynamicallyCallable>>
function jclinit_InterfaceCastProxy(): void {
    \org\allbinary\logic\java\proxy\InterfaceCastProxy::jclinit();
}

