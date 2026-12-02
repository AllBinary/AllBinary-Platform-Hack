// Generated Code Do Not Modify
namespace org\allbinary\osgi\service;

class OSGIServiceUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_OSGIServiceUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OSGIServiceUtil) {
            return;
        }
        self::$jci_OSGIServiceUtil = true;
        self::$instance = (new \org\allbinary\osgi\service\OSGIServiceUtil())->jinit_OSGIServiceUtil_0();
    }

    public function initFields_OSGIServiceUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_OSGIServiceUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OSGIServiceUtil();
        return $this;
    }
    public function getServicesObjectVector_2(dynamic $bundleContext, dynamic $serviceReferences): dynamic {
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        if (($serviceReferences !== null)) {
            $size = \JR::alen($serviceReferences);
            $this->logUtil->putF_3(('Service References: ' . ($size)), $this, 'getServicesObjectVector');
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $serviceReference = $serviceReferences->a[$index];
                if (($serviceReference !== null)) {
                    $osgiServiceInterface = $bundleContext->getService_1($serviceReference);
                    if (($osgiServiceInterface === null)) {
                        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Service For Reference'));
                    }
                    $vector->add_1($osgiServiceInterface);
                }
            }
        }
        return $vector;
    }
}

<<__DynamicallyCallable>>
function jclinit_OSGIServiceUtil(): void {
    \org\allbinary\osgi\service\OSGIServiceUtil::jclinit();
}

