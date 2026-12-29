// TODO: this is the Figma copy. Replace it with approved legal text before release.
struct PPETermsSection {
    let icon: String
    let title: String
    let text: String

    static let all = [
        PPETermsSection(
            icon: "cube.transparent",
            title: "1. Biometric 3D Sizing Purpose",
            text: "SmartFitIQ uses LiDAR depth mapping and TrueDepth sensory arrays solely to capture morphological measurements. These parameters dictate precise tolerances for protective headgear, flame-retardant coveralls, fall-arrest harnesses, and respirator sealing surfaces compliant with employer safety mandates."
        ),
        PPETermsSection(
            icon: "lock",
            title: "2. On-Device Encryption & Data Handling",
            text: "All biometric depth data is processed strictly in your iPhone's Secure Enclave using AES-256 hardware encryption. Raw facial point-clouds or bodily contours never leave this device unencrypted. Only anonymized structural sizing vectors are transmitted to your workplace equipment depot."
        ),
        PPETermsSection(
            icon: "checkmark.shield",
            title: "3. PPE Inspection & Compliance (OSHA/ISO)",
            text: "Equipment selections generated through this application adhere to OSHA Standard 1910.132 and ISO 45001 ergonomics criteria. The employer guarantees that scans are deployed exclusively for physical worker safety and protective equipment deployment, never for performance surveillance."
        ),
        PPETermsSection(
            icon: "ruler",
            title: "4. Traditional Fitting Opt-Out Option",
            text: "Participation in camera-assisted biometric measurement is fully voluntary under corporate safety charter. If you decline digital capture, an authorized site safety officer will conduct manual physical caliper measurements at the central equipment depot without penalty."
        ),
        PPETermsSection(
            icon: "signature",
            title: "5. Employee Acknowledgment & Consent",
            text: "By proceeding, you certify that you understand how your biometric sizing model is evaluated, stored on-device, and converted into gear assignments. Scans may be renewed every 12 months or post physical incident."
        ),
    ]
}
