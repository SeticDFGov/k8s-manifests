<#assign nome = (user.firstName)!"">
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Ative seu acesso ao GeDê</title>
</head>
<body style="margin:0;padding:0;background:#f3f4f6;font-family:Arial,Helvetica,sans-serif;color:#1f2937;">
  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#f3f4f6;padding:24px 0;">
    <tr><td align="center">
      <table role="presentation" width="600" cellpadding="0" cellspacing="0" style="max-width:600px;width:100%;background:#ffffff;border:1px solid #e5e7eb;border-radius:8px;overflow:hidden;">
        <!-- Faixa institucional -->
        <tr><td style="background:#0b2b5b;padding:20px 28px;">
          <span style="color:#ffffff;font-size:18px;font-weight:bold;">Governo do Distrito Federal</span><br>
          <span style="color:#9fb6da;font-size:13px;">GeDê &middot; Gestão de Designações do PGIA</span>
        </td></tr>
        <!-- Corpo -->
        <tr><td style="padding:28px;">
          <p style="margin:0 0 16px;font-size:16px;">Olá<#if nome?has_content>, ${nome?capitalize}</#if>,</p>

          <p style="margin:0 0 16px;font-size:15px;line-height:1.6;">
            A <strong>SUBGD</strong> criou um acesso para você no <strong>GeDê</strong>, o sistema que
            gerencia as designações do <strong>PGIA</strong>. Para ativar o seu acesso, defina a sua
            senha clicando no botão abaixo:
          </p>

          <p style="margin:28px 0;text-align:center;">
            <a href="${link}" style="background:#1d4ed8;color:#ffffff;text-decoration:none;padding:14px 30px;border-radius:6px;font-size:16px;font-weight:bold;display:inline-block;">Definir minha senha</a>
          </p>

          <p style="margin:0 0 16px;font-size:14px;line-height:1.6;color:#4b5563;">
            Este link é pessoal e expira em <strong>${linkExpirationFormatter(linkExpiration)}</strong>.
            Depois de definir a senha, você será levado ao sistema em
            <a href="https://subgd.df.gov.br/" style="color:#1d4ed8;">subgd.df.gov.br</a>.
          </p>

          <p style="margin:0 0 16px;font-size:13px;line-height:1.6;color:#6b7280;">
            Se o botão não funcionar, copie e cole este endereço no navegador:<br>
            <span style="word-break:break-all;color:#1d4ed8;">${link}</span>
          </p>

          <hr style="border:none;border-top:1px solid #e5e7eb;margin:24px 0;">

          <p style="margin:0 0 8px;font-size:13px;line-height:1.6;color:#6b7280;">
            Você recebeu este e-mail porque o seu endereço foi indicado como responsável no PGIA.
            Se não era esperado, basta ignorar esta mensagem &mdash; <strong>sem clicar no link, nada é
            alterado</strong> &mdash; ou falar com o suporte.
          </p>
          <p style="margin:0;font-size:13px;color:#6b7280;">
            Suporte: <a href="mailto:SUPORTE@EXEMPLO.DF.GOV.BR" style="color:#1d4ed8;">SUPORTE@EXEMPLO.DF.GOV.BR</a>
          </p>
        </td></tr>
        <!-- Rodapé -->
        <tr><td style="background:#f9fafb;padding:16px 28px;border-top:1px solid #e5e7eb;">
          <span style="font-size:12px;color:#9ca3af;">
            SUBGD &middot; Governo do Distrito Federal. Mensagem automática &mdash; por favor, não responda.
          </span>
        </td></tr>
      </table>
    </td></tr>
  </table>
</body>
</html>
