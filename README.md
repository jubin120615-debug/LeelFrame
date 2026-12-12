# Leel Frame

르엘 UI 패밀리의 그래픽 설정 도우미예요. (WoW Forever)

- 진단: 그래픽 카드 · 해상도 · 30초 프레임 측정 → 저사양 · 보통 · 여유 · 고사양
- 점검표: 지금 값 / 추천값 · 평소 · 공격대 · 전장 · 한 번에 맞추기 · 되돌리기
- 프레임 · 밝기: 프레임 고정 · 백그라운드 · 대비 · 감마 · 빛 번짐 · 렌더링 스케일 · 작은 측정기

명령: `/lframe` · `/르엘프레임` (`/lframe undo` = 되돌리기)

설정 값과 단계는 블리자드 포에버 UI 코드(Blizzard_SettingsDefinitions_Shared/Graphics.lua)와 같게 맞췄어요.
추천값 기준: 넵민중 「[와우 포에버] 화질과 프레임 둘 다 잡는 법!」 영상.

## 시험

```
lua5.1 tools/mockrun.lua      # 가짜 환경에서 불러 보기 (Libs 오류는 가짜 환경 탓)
```

## 출처

- 글꼴: Barlow Condensed (SIL OFL)
