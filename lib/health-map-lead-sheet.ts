import type { RegistrationData, HealthMapResult } from '@/lib/health-map/types'

// Mesma lógica do meta-capi-webhook.ts: URL pública fixada no código porque
// o build da Hostinger não repassa variáveis de ambiente pro `next build`.
const N8N_WEBHOOK_URL = 'https://n8n.corporetraininggym.com.br/webhook/health-map-lead-sheet-riopreto'

// Envia o lead completo (cadastro + resultado) pro n8n, que adiciona uma
// linha na planilha "Health Map - Leads Rio Preto" pro time comercial
// acompanhar e entrar em contato.
export function sendLeadToSheet(registration: RegistrationData, result: HealthMapResult) {
  if (typeof window === 'undefined') return

  fetch(N8N_WEBHOOK_URL, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ registration, result }),
  }).catch(error => console.error('Erro ao enviar lead para a planilha:', error))
}
