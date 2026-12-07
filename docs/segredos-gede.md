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

A VM precisa de saída para `api.deepseek.com:443`. O endereço fica atrás da CloudFront,
então a liberação no firewall da infra é por nome, não por IP.
