// ============================================================================
// Battle Beyond Time (BGMI) 2026 - Supabase & Payment Configuration
// ============================================================================

window.TIMEVERSE_CONFIG = {
    // 1. Event Metadata & Table
    EVENT_NAME: "Battle Beyond Time (BGMI) 2026",
    EVENT_SLUG: "bgmi",
    TABLE_NAME: "registrations_bgmi",

    // 2. Supabase Project URL & Anon Key
    SUPABASE_URL: "https://suglhazqwinljeozowrb.supabase.co",
    SUPABASE_ANON_KEY: "sb_publishable_fFmJgyVh60whobVkDJdB6g_3aIFOQIt",

    // 3. Storage Bucket Name for payment screenshots
    STORAGE_BUCKET: "payment-screenshots",

    // 4. Team Size & Payment QR / Fee Settings
    TEAM_SIZE_MIN: 4,
    TEAM_SIZE_MAX: 4,
    FEE_PER_PERSON: 100,
    PAYMENT_QR_BY_SIZE: {
        4: "./Qrcode%20400.jpeg"
    },
    PAYMENT_QR_IMAGE_URL: "./Qrcode 400.jpeg",
    UPI_ID: "kishanprajpati154@okhdfcbank",
    PAYEE_NAME: "Tantra Utsav - BATTLE BEYOND TIME",
    REGISTRATION_FEE_TEXT: "₹100 per person (₹400 per 4-member squad)",

    // 5. Confirmation Email Settings (EmailJS client-side)
    ORGANIZER_EMAIL: "#tantrautsav26@gmail.com",
    EMAILJS_PUBLIC_KEY: "#1-eWLNdXjKaaWLJ6l",
    EMAILJS_SERVICE_ID: "#tantrautsav26kp@",
    EMAILJS_TEMPLATE_ID: "#template_coknkiq"
};
