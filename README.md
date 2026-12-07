# KeepMyMusicROBLOX

An experimental iOS tweak designed to keep background music (Apple Music, Spotify, etc.) playing when launching and playing Roblox.  
로블록스 실행 및 플레이 시 백그라운드 음악(Apple Music, Spotify 등)이 멈추지 않도록 도와주는 iOS용 실험적 트윅입니다.

---

## Features / 주요 기능
- Hooks `AVAudioSession` category configuration methods at runtime using pure Objective-C (`objc/runtime.h`) with zero external substrate dependencies.
- Converts `SoloAmbient` sessions to `Ambient` and enforces `AVAudioSessionCategoryOptionMixWithOthers`.
- 외부 프레임워크 의존성 없는 순수 Objective-C 런타임 후킹으로 `SoloAmbient` 세션을 `Ambient`로 전환하고 `MixWithOthers` 옵션을 강제 적용합니다.

## Tested Environment / 테스트 환경
- **Device:** iPhone 16 Pro
- **OS:** iOS 27.3 dev beta 1
- **Status:** Non-jailbroken (injected via LiveContainer) / 비탈옥 (LiveContainer 주입)
- **Jailbreak Compatibility / 탈옥 환경:** Should work on jailbroken devices via standard tweak injectors (e.g., ElleKit, Substitute, Substrate), **though it has not been tested in a jailbroken environment.** / ElleKit, Substitute, Substrate 등 일반 트윅 로더를 통해 탈옥 환경에서도 작동 가능하지만, **실제 탈옥 환경에서는 테스트되지 않았습니다.**

## Build (GitHub Actions) / 빌드 방법
1. Fork or clone this repository.
2. Go to the **Actions** tab and run the **Build iOS Dylib** workflow (or push to `main`).
3. Download `RobloxKeepMusic.dylib` from the workflow **Artifacts**.

## Usage (Non-Jailbroken / LiveContainer) / 적용 방법
1. Install a decrypted Roblox IPA inside **LiveContainer**.
2. Long-press the Roblox app in LiveContainer and open **Settings**.
3. Add and enable `RobloxKeepMusic.dylib` in **TweakLoader**.
4. Enable **Hide LiveContainer from Dyld API** to avoid injection detection crashes.
5. Start playing music in Apple Music or Spotify, then launch Roblox.

## Disclaimer / 주의사항
- This is an experimental project. Modifying or injecting dylibs into the Roblox client carries a risk of crashes or account enforcement. Test on an alternate account first.
- 실험용 프로젝트입니다. 클라이언트 트윅 주입 시 크래시나 계정 제재 위험이 있을 수 있으므로 부계정으로 먼저 테스트하시기 바랍니다.

---

*All code in this repository was written by Gemini Hydrogen.*
