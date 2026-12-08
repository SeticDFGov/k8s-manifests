# Segredos da API do GeDê (fora do Git)

Este repositório é público: os Secrets são criados à mão no namespace `default`.

| Secret | Chaves | Uso |
|---|---|---|
| `jwt-secrets` | `SigningKeyProd`, `PostgreSqlProdConn` | assinatura e banco |
| `ghcr-seticdfgov` | docker-registry | leitura das imagens no GHCR (ver `ghcr.md`) |
| `gede-decisoes-ia` | `Decisoes__Ia__Chave` | chave da IA do módulo Decisões (opcional) |

## gede-decisoes-ia

```bash
read -rsp 'Chave da IA: ' CHAVE; echo
kubectl -n default create secret generic gede-decisoes-ia \
  --from-literal=Decisoes__Ia__Chave="$CHAVE" --dry-run=client -o yaml | kubectl apply -f -
unset CHAVE
kubectl -n default rollout restart deploy/meu-backend-deployment
```

O endereço (`Decisoes__Ia__UrlBase`) está no `backend/deployment.yaml`; o modelo vem do
`appsettings.json` da API (`deepseek-flash`). Sem endereço ou sem chave, a leitura pela IA
fica desligada e o resto do módulo funciona.

A VM não alcança `api.deepseek.com` direto, então a chamada passa por uma VPS na Hostinger
(`http://147.79.82.87/`), que responde em `/chat/completions` no formato da OpenAI. A VM
precisa de saída para `147.79.82.87:80`. A chave do Secret é a que a VPS espera.

Teste da saída, na VM (`000` ou timeout = bloqueado; outro código = chegou na VPS):

```bash
curl -sS -m 10 -o /dev/null -w "%{http_code}\n" -X POST http://147.79.82.87/chat/completions \
  -H 'Content-Type: application/json' -d '{}'
```

Pendente: o tráfego vai em HTTP pela internet (chave e texto dos PDFs sem TLS). Colocar
HTTPS na VPS (domínio + Let's Encrypt) e trocar o endereço para `https://`.
