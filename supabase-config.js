
/* =====================================================================
 * supabase-config.js
 * ---------------------------------------------------------------------
 * Antes de cargar este archivo, la página debe incluir el SDK v2:
 *   <script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>
 *   <script src="supabase-config.js"></script>
 *
 * 1) Supabase > Project Settings > API
 * 2) Copia "Project URL"  -> pégala en SUPABASE_URL
 * 3) Copia "anon public"  -> pégala en SUPABASE_ANON_KEY
 *
 * La anon key es pública por diseño: la seguridad real la dan las
 * políticas RLS de SUPABASE_SETUP.sql. NUNCA pegues aquí la service_role key.
 * ===================================================================== */

// >>> PEGA AQUÍ LA URL DE TU PROYECTO <<<
const SUPABASE_URL = "https://TU-PROYECTO.supabase.co";

// >>> PEGA AQUÍ TU ANON KEY (public) <<<
const SUPABASE_ANON_KEY = "TU-ANON-KEY";

if (!window.supabase) {
  console.error("SDK de Supabase no cargado. Incluye supabase-js@2 antes de supabase-config.js");
} else {
  window.SB = supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
}
