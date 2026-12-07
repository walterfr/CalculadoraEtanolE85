# Calculadora Etanol E85

Aplicativo Android para calcular a mistura correta de **gasolina + etanol** para atingir uma mistura alvo (ex.: E85), feito em Kotlin com Jetpack Compose.

🔗 **Site / Política de Privacidade:** https://walterfr.github.io/CalculadoraEtanolE85/

## Funcionalidades

O app oferece três modos de cálculo:

| Aba | O que faz |
|---|---|
| **Vol. Fixo** | Calcula quantos litros de gasolina e de etanol abastecer para um volume total desejado |
| **Completar** | Considera o combustível já presente no tanque (volume e % de etanol atual) e calcula o que falta para atingir a mistura alvo ao encher o tanque |
| **Por Valor** | A partir de um valor em dinheiro e dos preços por litro, divide o gasto entre gasolina e etanol mantendo a mistura alvo |

As porcentagens de etanol da gasolina (padrão 27%, E27 brasileiro) e do etanol hidratado (padrão 100%) são configuráveis.

## Idiomas

O app é internacionalizado e acompanha o idioma do dispositivo (incluindo seleção de idioma por app no Android 13+):

- 🇧🇷 Português
- 🇺🇸 Inglês (padrão/fallback)
- 🇪🇸 Espanhol

Moeda e formato numérico (vírgula/ponto decimal) seguem o locale do dispositivo.

## Tecnologias

- Kotlin 2.3 / JVM 17
- Jetpack Compose + Material 3
- MVVM com `ViewModel` + `StateFlow`
- minSdk 24 / targetSdk 36

## Como compilar

```bash
cd android-app
./gradlew assembleDebug
```

### Build de release (assinado)

As credenciais de assinatura **não** ficam no repositório. Crie/edite `android-app/local.properties` (ou defina variáveis de ambiente com os mesmos nomes):

```properties
RELEASE_STORE_PASSWORD=...
RELEASE_KEY_ALIAS=upload
RELEASE_KEY_PASSWORD=...
```

E coloque o arquivo `release.keystore` em `android-app/app/` (também ignorado pelo git). Depois:

```bash
./gradlew assembleRelease   # APK
./gradlew bundleRelease     # AAB (formato exigido pelo Google Play)
```

## Publicação no Google Play

O projeto usa o [Gradle Play Publisher](https://github.com/Triple-T/gradle-play-publisher) (GPP 4.x, necessário para AGP 9) para enviar versões pela linha de comando.

### Configuração inicial (uma vez)

1. No **Google Cloud Console**, na conta ligada ao Play: ative a *Google Play Android Developer API*, crie uma **conta de serviço** e gere uma chave **JSON**.
2. No **Play Console** → *Usuários e permissões*: convide o e-mail dessa conta de serviço e conceda as permissões de release.
3. Salve o JSON em `android-app/app/play-service-account.json` (já ignorado pelo git). Para usar outro caminho, defina `PLAY_SERVICE_ACCOUNT_JSON` no `local.properties` ou como variável de ambiente.

> ⚠️ O JSON dá direito de publicar em seu nome. Trate como o keystore: nunca no repositório; em CI, use um *secret*.

### Enviando uma versão

```bash
./gradlew publishReleaseBundle    # envia o AAB para a faixa configurada
./gradlew publishReleaseListing   # envia apenas os metadados da ficha
```

A faixa padrão é **`alpha`** (teste fechado), definida no bloco `play {}` do [app/build.gradle.kts](android-app/app/build.gradle.kts). Para enviar a outra faixa sem alterar o arquivo:

```bash
./gradlew publishReleaseBundle --track internal
```

### Promovendo entre faixas

Depois que uma build é aprovada numa faixa, o mesmo pacote é **promovido** para a próxima sem re-upload nem novo `versionCode`. O script [publish.ps1](android-app/publish.ps1) mapeia cada passo:

```powershell
./publish.ps1 beta          # promove alpha (teste fechado) -> beta (teste aberto)
./publish.ps1 prod          # promove beta -> produção, rollout gradual 10%
./publish.ps1 prod 0.5      # produção, rollout 50%
./publish.ps1 prod-full     # produção, 100%
./publish.ps1 upload beta   # sobe uma build NOVA direto (exige bump de versionCode)
```

Por baixo, usa `promoteReleaseArtifact` (promoção) e `publishReleaseBundle` (upload novo) do GPP. As mesmas flags funcionam direto no Gradle:

```bash
./gradlew promoteReleaseArtifact --from-track alpha --promote-track beta
./gradlew promoteReleaseArtifact --promote-track production --release-status inProgress --user-fraction 0.10
```

Nomes de faixa: `internal` · `alpha` (fechado) · `beta` (aberto) · `production`.
Rollout em produção é gradual: `--release-status inProgress` + `--user-fraction` (0.0–1.0), depois `--release-status completed` para 100%.

### Notas de versão

Ficam em `app/src/main/play/release-notes/<locale>/default.txt`, com um arquivo por idioma (`pt-BR`, `en-US`, `es-ES`), acompanhando os idiomas do app. Limite de 500 caracteres por idioma.

> **Acesso de produção:** contas pessoais precisam de um teste fechado com no mínimo **12 testadores por 14 dias contínuos**. Enquanto o requisito não é cumprido, promover para `production` falha na API — use `beta` (teste aberto) nesse meio-tempo.

## Estrutura do repositório

```
├── android-app/        # Projeto Android (Gradle)
├── index.html          # Página do GitHub Pages
├── privacidade.html    # Política de privacidade (Google Play)
└── CHANGELOG.md        # Histórico de versões
```

## Versões

Veja o [CHANGELOG.md](CHANGELOG.md). Versão atual: **1.1** (versionCode 2).

## Apoie o projeto

Se este projeto te ajudou, considere apoiar o desenvolvimento — qualquer contribuição ajuda a manter e melhorar o projeto:

- ❤️ [GitHub Sponsors](https://github.com/sponsors/walterfr)
- ☕ [Ko-fi](https://ko-fi.com/walterfr)
- ☕ [Buy Me a Coffee](https://buymeacoffee.com/walterfr)

### Pix (Brasil)

Escaneie o QR code no app do seu banco, ou use a chave **copia e cola** abaixo:

<img src="https://raw.githubusercontent.com/walterfr/UltraStarKaraokeMaker/main/docs/pix-qr.png" alt="QR Code Pix" width="200" />

```
00020101021126400014br.gov.bcb.pix0118walterfr@gmail.com5204000053039865802BR5915WALTER REBOUCAS6009FORTALEZA62070503***63045603
```
