// Generated Code Do Not Modify
namespace org\osgi\framework;

interface ServiceRegistration {
}

class ServiceRegistration_jstatics {
    public static bool $jci_ServiceRegistration = false;

    public static function jclinit(): void {
        if (self::$jci_ServiceRegistration) {
            return;
        }
        self::$jci_ServiceRegistration = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_ServiceRegistration(): void {
    \org\osgi\framework\ServiceRegistration_jstatics::jclinit();
}

