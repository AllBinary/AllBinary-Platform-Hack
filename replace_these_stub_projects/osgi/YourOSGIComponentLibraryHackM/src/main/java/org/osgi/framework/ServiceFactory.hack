// Generated Code Do Not Modify
namespace org\osgi\framework;

interface ServiceFactory {
}

class ServiceFactory_jstatics {
    public static bool $jci_ServiceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ServiceFactory) {
            return;
        }
        self::$jci_ServiceFactory = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_ServiceFactory(): void {
    \org\osgi\framework\ServiceFactory_jstatics::jclinit();
}

