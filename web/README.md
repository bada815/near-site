# 내 곁에(Near) 소개 사이트

앱 「내 곁에 · 힘든 날 성경 한 구절」(Near: Bible for Hard Days)의 정적 웹사이트예요.
프레임워크와 자바스크립트 없이 HTML과 CSS만 써요. GitHub Pages 주소는
<https://bada815.github.io/near-site/> 이고, 스토어에 올릴 개인정보처리방침 주소는 아래와 같아요.

- 한국어: https://bada815.github.io/near-site/privacy/
- 영어: https://bada815.github.io/near-site/en/privacy/
- 고객 지원: https://bada815.github.io/near-site/support/ (영어 /en/support/)

## 폴더 구조

이 폴더(`near-site/`)의 내용을 저장소 루트에 그대로 두면 돼요. 저장소의 기존 `docs/`(내부 문서)는 건드리지 않아요.

```
.github/workflows/pages.yml   main에 web/** 변경이 푸시되면 web/ 폴더를 GitHub Pages에 배포
tool/fill_site_email.sh       {{CONTACT_EMAIL}} 자리표시자를 실제 이메일로 바꾸는 스크립트
web/                          배포되는 사이트 루트
  index.html                  한국어 첫 화면 (lang=ko)
  en/index.html               영어 첫 화면
  privacy/, en/privacy/       개인정보처리방침
  support/, en/support/       고객 지원·자주 묻는 질문 (위기 상담 안내는 사용자 결정으로 넣지 않음)
  topics/                     마음 주제 목록 (en/topics/ 도 같음)
    anxiety/  (불안, 데이터 id anx)
    loneliness/ (외로움, lonely)
    loss/     (상실, loss)
    fear/     (두려움, fear)
    tired/    (지침, tired)
  assets/css/site.css         디자인 토큰(라이트/다크)과 모든 스타일
  assets/img/                 아이콘, 파비콘, OG 이미지(og-2.png 1200x630, og.png는 옛 그림), topics/<id>.webp 배경
  sitemap.xml                 모든 페이지 + ko/en hreflang
  robots.txt, 404.html, .nojekyll
```

모든 내부 링크는 상대 경로예요(`../privacy/` 처럼). 단, `404.html`은 어느 경로에서나 열리기 때문에
`/near-site/...` 절대 경로를 써요. 저장소 이름이 바뀌면 404.html, sitemap.xml, robots.txt, 그리고 각 페이지
`<head>`의 canonical·hreflang·og:url·JSON-LD 주소(`https://bada815.github.io/near-site/`)를 함께 바꿔 주세요.

## 처음 배포하기

1. 저장소 Settings → Pages → Build and deployment → Source를 **GitHub Actions**로 고르세요.
2. `main`에 푸시하면 `pages.yml`이 `web/`을 배포해요. Actions 탭에서 수동 실행(workflow_dispatch)도 돼요.
3. 이메일 자리표시자가 남아 있으면 배포는 되지만 경고가 떠요.

## 출시 전에 바꿀 자리표시자

| 무엇 | 어디 | 어떻게 |
| --- | --- | --- |
| 문의 이메일 `{{CONTACT_EMAIL}}` | 모든 HTML(푸터, 개인정보처리방침, 지원) | `.env.release`에 `CONTACT_EMAIL=you@example.com` 을 넣고 `sh tool/fill_site_email.sh path/to/.env.release` 실행. 값이 비어 있거나 이상하면 실패해요. 실행 후 커밋하세요. |
| 스토어 링크 `#app-store`, `#google-play` | 첫 화면 2곳, 각 주제 페이지(10개) | `<!-- TODO: STORE_URL -->` 주석을 검색해 바로 아래 `href`를 실제 스토어 주소로 바꾸세요. 출시 후에는 "곧 만나요 / Coming soon" 문구도 지우거나 바꾸세요. |
| 네이버·구글 소유 확인 | `web/index.html`의 `<head>` 주석 | 서치어드바이저·서치콘솔에서 받은 코드로 content="TODO"를 바꾸고 주석을 푸세요. |

찾기: `grep -rn "TODO\|{{CONTACT_EMAIL}}" web/`

## 고치는 방법

- 페이지는 손으로 고치는 평범한 HTML이에요. 한국어 페이지를 고치면 같은 경로의 `en/` 페이지도 함께 맞춰 주세요.
- 새 페이지를 더하면: 상단 KO/EN 전환 링크, `<link rel="canonical">`, `hreflang` 3줄(ko/en/x-default), og 태그, `sitemap.xml` 항목을 같이 넣어 주세요.
- 색과 글꼴은 `assets/css/site.css` 맨 위 변수(`--bg`, `--accent` 등)에 있어요. 값은 디자인 토큰(Tokens.dc.html)의 라이트/다크 값과 같고, 다크 모드는 `prefers-color-scheme`으로 자동 전환돼요.
- 성경 본문은 앱 레포 `assets/data/bundle.json`의 문장을 **글자 하나 바꾸지 않고** 옮겼어요. 구절을 바꿀 때도 데이터 파일에서 그대로 복사해 주세요.
- 주제마다 6구절씩 골랐어요. 앱 안 구절 수가 바뀌면 각 주제 페이지의 "앱에서는 ○○에 맞는 N개 구절을" 문구와 첫 화면(한·영)의 주제 수·전체 구절 수도 고쳐 주세요(2026-12-30: 21주제 252구절).

## 이미지와 출처

- 아이콘·파비콘은 `design/app-store-1024.png`(실제 앱 아이콘)에서 만들었어요. `design/app-icon-final.png`는 아이콘 네 개를 나란히 놓은 설명용 시트라 그대로 쓰지 않았어요.
- 주제 배경은 `design/backgrounds/<id>.webp`를 그대로 복사했어요. 모두 위키미디어 커먼즈의 CC0 또는 퍼블릭 도메인이라 표시 의무는 없지만, 각 주제 페이지 아래와 `topics/` 페이지에 출처를 적었어요.
- OG 이미지(`assets/img/og-2.png`, 옛 이름이 적힌 `og.png`는 이미 공유된 링크용으로 남김)는 앱 아이콘 + "내 곁에" + 소개 문구로 만들었어요(Noto Serif KR / Noto Sans KR, OFL).

## 확인이 필요한 내용 (출시 전 점검)

1. **TelemetryDeck 보관 기간**: TelemetryDeck 공개 문서에서 앱 신호의 정해진 보관 기간을 찾지 못했어요(2026-12-17 확인). 개인정보 FAQ에는 "백업에 최대 3개월 남을 수 있음", "원시 데이터를 무기한 보관하지 않도록 바꿀 예정"이라고만 있어요. 그래서 방침에는 "목적에 필요한 기간만 보관하고, 위탁사 정책을 함께 따름"이라고 중립적으로 적었어요. TelemetryDeck 대시보드(Organization Settings)에서 월 단위 삭제를 쓰거나 기간을 정하면 그 기간을 방침 3항과 5항에 적어 주세요.
2. **신호 항목**: 방침에는 피드 세션 요약, 복음 단계 진입·완료, 텍스트 공유 사용, 온보딩 완료, OS 버전·기기 모델·앱 버전 "등"을 적었어요. TelemetryDeck SDK는 언어·지역 등 기본 파라미터를 더 보낼 수 있으니 실제 앱 코드의 신호 목록과 맞는지 확인해 주세요. 공유 신호에는 공유한 글 내용이 들어가지 않는다는 전제로 썼어요.
3. **전송 끄기 설정**: 앱에 익명 통계 끄기 설정이 없다는 전제로 "아직 없음"이라고 적었어요. 설정을 넣으면 방침 5항(거부 방법)을 고쳐 주세요.
4. **TelemetryDeck 서버 위치**: 회사는 독일(Augsburg)이고 "독일과 유럽 전역에서 호스팅"한다고 밝히지만 데이터센터는 명시하지 않아요. 방침에는 "독일(유럽연합)"으로 적었어요.
5. **robots.txt**: 검색엔진은 호스트 루트(`bada815.github.io/robots.txt`)의 robots.txt만 읽어요. `/near-site/robots.txt`는 무시될 수 있으니, 사이트맵은 네이버 서치어드바이저와 구글 서치콘솔에 직접 제출해 주세요. 나중에 자체 도메인을 쓰면 정상 동작해요.
6. 앱 안에서 저장한 구절을 하나씩 지울 수 있는지에 따라 지원 페이지 "데이터 지우기" 답을 보완하면 좋아요(지금은 앱 삭제만 안내).
