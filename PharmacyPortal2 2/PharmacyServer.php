<?php
/**
 * CIS 344 — Pharmacy Portal 2.0 (STUDENT STARTER)
 * Controller / routing layer. Complete the marked TODO actions.
 * The original project's templates are NOT included in these two PHP files.
 * Keep or create the referenced templates as part of your implementation.
 */
require_once __DIR__ . '/PharmacyDatabase.php';

class PharmacyPortal
{
    private PharmacyDatabase $db;

    public function __construct()
    {
        $this->db = new PharmacyDatabase();
    }

    public function handleRequest(): void
    {
        $action = $_GET['action'] ?? 'home';
        try {
            switch ($action) {
                case 'addPrescription':
                    $this->addPrescription();
                    break;
                case 'viewPrescription':
                    $this->viewPrescriptions();
                    break;
                case 'viewInventory':
                    $this->viewInventory();
                    break;
                case 'addUser':
                    $this->addUser();
                    break;
                case 'patientHistory':
                    $this->patientHistory();
                    break;
                case 'lowStock':
                    $this->lowStock();
                    break;
                case 'processSale':
                    $this->processSale();
                    break;
                default:
                    $this->home();
            }
        } catch (InvalidArgumentException $error) {
            http_response_code(400); $message=$error->getMessage(); include __DIR__ . "/templates/error.php";
        } catch (Throwable $error) {
            // Starter-only error handler. Students should avoid displaying
            // sensitive DB details in production and implement user-friendly errors.
            http_response_code(500);
            error_log($error->getMessage());
            echo 'Unable to complete the request. Check the application log.';
        }
    }

    /** WORKING EXAMPLE: include the homepage template. */
    private function home(): void
    {
        include __DIR__ . '/templates/home.php';
    }

    /** WORKING EXAMPLE: call a DB method and pass rows to a template. */
    private function viewPrescriptions(): void
    {
        $prescriptions = $this->db->getAllPrescriptions();
        include __DIR__ . '/templates/viewPrescription.php';
    }

    /** PARTIAL EXAMPLE: validation + routing provided; DB insert is student work. */
    private function addPrescription(): void
    {
        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            include __DIR__ . '/templates/addPrescription.php';
            return;
        }

        $patientUserName = trim((string) ($_POST['patient_username'] ?? ''));
        $medicationId = filter_var($_POST['medication_id'] ?? null, FILTER_VALIDATE_INT);
        $quantity = filter_var($_POST['quantity'] ?? null, FILTER_VALIDATE_INT);
        $instructions = trim((string) ($_POST['dosage_instructions'] ?? ''));

        if ($patientUserName === '' || !is_int($medicationId) || $medicationId < 1
            || !is_int($quantity) || $quantity < 1) {
            http_response_code(400);
            echo 'Provide a patient username, valid medication ID, and positive quantity.';
            return;
        }

        $this->db->addPrescription($patientUserName, $medicationId, $instructions, $quantity);
        header('Location: index.php?action=viewPrescription');
        exit;
    }

    /** STUDENT TASK: finish each route and create the corresponding template. */
    private function viewInventory(): void
    {
        $rows=$this->db->medicationInventory(); include __DIR__.'/templates/viewInventory.php';
    }

    private function addUser(): void
    {
        if ($_SERVER['REQUEST_METHOD']==='POST') { $this->db->addUser(trim((string)($_POST['userName']??'')),trim((string)($_POST['contactInfo']??'')),(string)($_POST['userType']??'')); header('Location: index.php?action=addUser&success=1'); exit; } include __DIR__.'/templates/addUser.php';
    }

    private function patientHistory(): void
    {
        if (isset($_GET['patientId'])) { $id=filter_var($_GET['patientId'],FILTER_VALIDATE_INT); if ($id===false || $id<1) throw new InvalidArgumentException('Invalid patient ID.'); $rows=$this->db->getPatientPrescriptionHistory($id); } include __DIR__.'/templates/patientHistory.php';
    }

    private function lowStock(): void
    {
        if (isset($_GET['threshold'])) { $n=filter_var($_GET['threshold'],FILTER_VALIDATE_INT); if ($n===false || $n<0) throw new InvalidArgumentException('Enter a nonnegative threshold.'); $rows=$this->db->getLowStockMedications($n); } include __DIR__.'/templates/lowStock.php';
    }

    private function processSale(): void
    {
        if ($_SERVER['REQUEST_METHOD']==='POST') { $id=filter_var($_POST['prescriptionId']??null,FILTER_VALIDATE_INT); $q=filter_var($_POST['quantitySold']??null,FILTER_VALIDATE_INT); if (!is_int($id)||!is_int($q)) throw new InvalidArgumentException('Enter whole numbers.'); $this->db->processSale($id,$q); header('Location: index.php?action=processSale&success=1'); exit; } include __DIR__.'/templates/processSale.php';
    }
}

try { $portal = new PharmacyPortal(); $portal->handleRequest(); } catch (Throwable $e) { http_response_code(500); error_log($e->getMessage()); echo 'Database connection unavailable. Check XAMPP and configuration.'; }
