// Where the review screen finds the backend API (the prescription module, /api/v1/rx). Patient upload links are built
// from it too, so they always open the backend's upload page. Change per environment if needed.
window.RX_CONFIG = { apiBase: "https://vda-api.mdtlabs.org/api/v1/rx" };
