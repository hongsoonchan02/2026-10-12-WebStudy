# HTML 태그 종류

## 1. 시맨틱(Semantic) 레이아웃 태그

| 태그 | 역할 | 사용 기준 |
| --- | --- | --- |
| `<header>` | 문서나 섹션의 머리글 | 로고, 검색창, 상단 제목 등 |
| `<nav>` | 내비게이션 링크 집합 | 메인 메뉴, 목차 |
| `<main>` | 문서의 핵심 콘텐츠 | 페이지당 단 하나만 존재해야 함 |
| `<section>` | 주제별 콘텐츠 그룹 | 제목을 포함하는 논리적 구획 / 본문 내용 |
| `<article>` | 독립적으로 배포 가능한 콘텐츠 | 블로그 글, 뉴스 기사, 상품 카드, 댓글 등 |
| `<aside>` | 본문과 간접적으로 연관된 영역 | 사이드바, 광고, 관련 링크 |
| `<footer>` | 바닥글 | 저작권, 연락처, 이용약관 |
| `<div>` / `<span>` | 의미 없는 컨테이너 | 순수 스타일링이나 JS 제어 목적일 때만 사용(`div`: 블록, `span`: 인라인) |

## 2. 텍스트 및 목록 태그

| 태그 | 역할 | 주의사항 |
| --- | --- | --- |
| `<h1>` ~ `<h6>` | 제목 | 글자 크기 조절용이 아닌 문서 계층 구조 표현용(`<h1>`은 페이지당 1개 권장) |
| `<p>` | 문단 | 단순 줄바꿈을 위해 빈 `<p>` 태그를 남발하면 안 된다 |
| `<br>` | 강제 줄바꿈 | 레이아웃 여백 용도로 사용 X |
| `<a>` | 하이퍼링크 | `href` 필수. 새 탭 열기(`target="_blank"`) 시 보안상 `rel="noopener noreferrer"` 추가 권장 |
| `<ul>` / `<ol>` / `<li>` | 목록 | 순서 없는 목록(`ul`), 순서 있는 목록(`ol`), 각 항목(`li`) |
| `<strong>` / `<em>` | 강조 | 단순 굵게(`<b>`), 기울임(`<i>`)과 달리 의미적 중요성 부여 |

## 3. 폼(Form) 및 입력 태그(백엔드 연동 핵심)

| 태그 | 역할 | 핵심 속성 |
| --- | --- | --- |
| `<form>` | 데이터 전송 컨테이너 | `action`(요청 URL), `method`(`GET`/`POST`), `enctype`(파일 업로드 시 `multipart/form-data`) |
| `<input>` | 단일 입력 필드 | `type`(`text`, `password`, `email`, `checkbox`, `radio`, `file`, `hidden`), `name`, `value`, `required` |
| `<label>` | 입력 필드 설명 | `for` 속성을 `<input>`의 `id`와 일치시켜 클릭 영역 확장 및 접근성 확보 |
| `<textarea>` | 여러 줄 텍스트 입력 | 게시글 본문, 댓글 등 |
| `<select>` / `<option>` | 드롭다운 선택 | `name`은 `<select>`에, 실제 전송값 `value`는 `<option>`에 지정 |
| `<button>` | 버튼 | `<form>` 내부에서 `type` 생략 시 기본값이 `submit`이므로, 단순 JS 동작 버튼은 반드시 `type="button"` 명시 |

## 4. 미디어 및 테이블 태그

| 태그 | 역할 | 핵심 속성 |
| --- | --- | --- |
| `<img>` | 이미지 삽입 | `src`(경로), `alt`(대체 텍스트-이미지 로드 실패 및 SEO/접근성 필수), `loading="lazy"`(지연 로딩) |
| `<table>` | 표 컨테이너 | 레이아웃 잡는 용도로 사용 금지(순수 데이터 표현용) |
| `<thead>` / `<tbody>` | 표 머리글 / 본문 | 구조 분리 및 스타일링·스크롤 제어에 유리 |
| `<tr>` / `<th>` / `<td>` | 행 / 제목 셀 / 데이터 셀 | `<th>`는 기본적으로 굵게 중앙 정렬되며 헤더 의미를 가짐 |

---

# CSS 선택자 정리

## 1. 기본 선택자

| 선택자 | 문법 예시 | 설명 | 실무 포인트 |
| --- | --- | --- | --- |
| **전체 선택자** | `*` | 문서 내 모든 요소 선택 | 주로 CSS Reset(`box-sizing: border-box`)에만 제한적으로 사용 |
| **태그(유형) 선택자** | `p`, `div`, `a` | 지정한 HTML 태그 모두 선택 | 전역 기본 스타일 지정용.|
| **클래스 선택자** | `.btn`, `.card` | `class` 속성값이 일치하는 요소 | 실무 스타일링의 표준. 재사용 가능하며 한 요소에 여러 개 적용 가능 |
| **아이디 선택자** | `#header`, `#login` | `id` 속성값이 일치하는 요소 | 문서 내 고유값(1개).|

## 2. 복합 및 결합 선택자

| 선택자 | 문법 예시 | 선택 대상 | 주의사항 |
| --- | --- | --- | --- |
| **일치 (교집합)** | `div.active` | `div`이면서 `active` 클래스를 가진 요소 | 띄어쓰기 없음. 태그와 클래스를 붙여 씀 |
| **자손 (하위)** | `.box p` | `.box` 내부의 모든 `p` (깊이 무관) | 깊이가 깊어질수록 의도치 않은 하위 요소까지 오염될 수 있음 |
| **자식 (직계)** | `.box > p` | `.box`의 바로 아래(직계) `p`만 선택 | 구조가 명확할 때 자손 선택자보다 안전함 |
| **인접 형제** | `h2 + p` | `h2` 바로 뒤에 오는 `p` 요소 1개 | 두 요소가 같은 부모를 공유해야 함 |
| **일반 형제** | `h2 ~ p` | `h2` 뒤에 오는 모든 `p` 형제 요소 | `h2`보다 앞에 있는 형제는 선택되지 않음 |

## 3. 속성 선택자

| 문법 | 의미 | 예시 |
| --- | --- | --- |
| `[attr]` | 해당 속성이 존재함 | `input[required]`|
| `[attr="val"]` | 속성값이 정확히 일치함 | `input[type="password"]` |
| `[attr^="val"]` | 속성값이 `val`로 시작함 | `a[href^="https"]` |
| `[attr$="val"]` | 속성값이 `val`로 끝남 | `a[href$=".pdf"]` |
| `[attr*="val"]` | 속성값에 `val`이 포함됨 | `div[data-role*="admin"]` |

## 4. 가상 클래스 & 가상 요소

### 가상 클래스 (`:`)

| 선택자 | 설명 |
| --- | --- |
| `:hover` / `:active` / `:focus` | 마우스 오버 / 클릭 중 / 포커스 상태 |
| `:first-child` / `:last-child` | 형제 요소 중 첫 번째 / 마지막 요소 |
| `:nth-child(n)` | 형제 요소 중 `n`번째 요소 (`2n`, `odd`, `even` 등 수식 가능) |
| `:not(선택자)` | 괄호 안의 선택자를 제외한 요소 |

### 가상 요소 (`::`)

| 선택자 | 설명 |
| --- | --- |
| `::before` / `::after` | 요소 내용의 앞/뒤에 가상 콘텐츠 삽입 (`content: ""` 필수) |
| `::placeholder` | `<input>`, `<textarea>`의 안내 문구 스타일링 |

## 5. 선택자 우선순위

| 우선순위 | 선택자 유형 | 명시도 표기 `(ID, Class, Tag)` |
| --- | --- | --- |
| **1 (최우선)** | `!important` | 명시도 체계 무시 (강제 적용) |
| **2** | 인라인 스타일 (`style="..."`) | `(1, 0, 0, 0)` |
| **3** | ID 선택자 (`#id`) | `(1, 0, 0)` |
| **4** | 클래스(`.class`), 속성(`[attr]`), 가상 클래스(`:hover`) | `(0, 1, 0)` |
| **5** | 태그(`div`), 가상 요소(`::after`) | `(0, 0, 1)` |
| **6** | 전체 선택자(`*`), 결합자(`+`, `~` 등) | `(0, 0, 0)` |
-----------
# CSS 속성 정리
## CSS 박스 속성

| 속성 | 역할 | 주요 값 / 문법 예시 | 실무 포인트 |
| --- | --- | --- | --- |
| `width` / `height` | 요소의 너비와 높이 | `100px`, `50%`, `100vw`, `auto` | 인라인(`span`, `a`) 요소에는 적용 불가. 반응형에서는 `max-width` 활용 |
| `margin` | 요소 **바깥쪽** 여백 | `10px`, `10px 20px`, `0 auto` | 블록 요소 가로 중앙 정렬 시 `margin: 0 auto` 사용. 상하 인접 시 **마진 상쇄(Collapse)** 주의 |
| `padding` | 요소 **안쪽** 여백 | `10px`, `10px 20px 15px 5px` | 배경색(`background`)이 적용되는 영역. 음수 값 사용 불가 |
| `border` | 요소의 테두리 | `1px solid #ccc`, `none` | `두께 스타일 색상` 순으로 단축 작성. 모서리 둥글게는 `border-radius` |
| `box-sizing` | 너비/높이 계산 기준 | `content-box`(기본), `border-box` | **실무 필수**: `* { box-sizing: border-box; }`로 설정해야 `padding`·`border`가 크기에 포함되어 레이아웃이 안 깨짐 |
| `overflow` | 내용이 박스를 넘칠 때 처리 | `visible`, `hidden`, `scroll`, `auto` | 필요할 때만 스크롤을 띄우는 `auto`나 영역 밖을 잘라내는 `hidden` 주로 사용 |
| `display` | 박스의 배치 유형 결정 | `block`, `inline`, `inline-block`, `none` | `none`은 렌더링에서 제외(공간 차지 X). 공간은 유지하고 숨기려면 `visibility: hidden` |

## CSS 가시 속성 (Display & Visibility)

### 1. 주요 가시 속성

| 속성 | 역할 | 주요 값 | 실무 포인트 |
| --- | --- | --- | --- |
| `display` | 요소의 렌더링 방식 및 배치 유형 결정 | `none`, `block`, `inline`, `inline-block`, `flex`, `grid` | `block`은 줄바꿈·크기 지정 가능, `inline`은 내용 크기만큼 차지하며 `width`/`height` 적용 불가 |
| `visibility` | 요소의 화면 표시 여부 제어 | `visible`(기본), `hidden`, `collapse` | `hidden`은 화면에서 보이지 않지만 **원래 차지하던 공간은 그대로 유지** |
| `opacity` | 요소 전체의 투명도 조절 | `0`(완전 투명) ~ `1`(완전 불투명) | 자식 요소까지 함께 투명해짐. 배경만 투명하게 하려면 `rgba()` 사용 |

### 2. 요소 숨김 방식 비교 (실무·면접 핵심)

| 속성 | 화면 표시 | 레이아웃 공간 차지 | 클릭 등 이벤트 발생 | 자식 요소에 재표시 가능 여부 |
| --- | --- | --- | --- | --- |
| `display: none` | X | X (렌더 트리에서 제외) | X | 불가 |
| `visibility: hidden` | X | O | X | 가능 (자식에 `visibility: visible` 지정 시) |
| `opacity: 0` | X | O | **O** (투명한 상태로 클릭됨) | 불가 (부모의 투명도를 상속받아 제한됨) |

## CSS 배경 속성 (Background)

### 1. 주요 배경 속성

| 속성 | 역할 | 주요 값 / 문법 예시 | 실무 포인트 |
| --- | --- | --- | --- |
| `background-color` | 요소의 배경색 지정 | `#fff`, `rgba(0, 0, 0, 0.5)`, `transparent`(기본) | `background-image` 뒤(하단 레이어)에 그려짐. 이미지 로드 실패 시 대체 색상 역할 |
| `background-image` | 배경 이미지 또는 그라데이션 삽입 | `url("img.png")`, `linear-gradient(...)`, `none`(기본) | 쉼표(`,`)로 여러 개 겹쳐 지정 가능하며, **먼저 적은 항목이 위쪽**에 표시됨 |
| `background-repeat` | 배경 이미지 반복 방식 설정 | `repeat`(기본), `no-repeat`, `repeat-x`, `repeat-y`, `space`, `round` | 단일 배너·아이콘 배치 시 `no-repeat` 지정 필수 |
| `background-position` | 배경 이미지 시작 위치 지정 | `center`, `top left`, `50% 50%`, `10px 20px` | 단일 값만 쓰면 나머지는 `center`로 취급 (예: `top` = `top center`) |
| `background-size` | 배경 이미지 크기 조절 | `auto`(기본), `cover`, `contain`, `100% 100%`, `200px auto` | 비율이 깨지지 않도록 `100% 100%` 대신 `cover` 또는 `contain` 사용 권장 |
| `background-attachment` | 스크롤 시 배경 고정 여부 | `scroll`(기본), `fixed`, `local` | `fixed`는 뷰포트 기준 고정(패럴랙스 효과). iOS Safari 등 일부 모바일 브라우저에서 오작동·성능 제약이 생길 수 있음 |
| `background-origin` | 배경 이미지의 배치 기준 영역 | `padding-box`(기본), `border-box`, `content-box` | 이미지가 `border` 밑까지 들어갈지, `content` 안쪽부터 시작할지 결정 |
| `background-clip` | 배경(색/이미지)이 칠해지는 영역 | `border-box`(기본), `padding-box`, `content-box` | 점선 `border` 아래로 배경색이 비치는 것을 막을 때 `padding-box` 활용 |
| `background` | 위 속성들의 단축(Shorthand) 표기 | `url("a.jpg") center / cover no-repeat #000` | `size`는 반드시 `position` 바로 뒤에 `/`로 구분해 작성. **생략한 하위 속성은 초기값으로 리셋**되므로 덮어쓰기 주의 |

### 2. `background-size` 선택 기준 (`cover` vs `contain`)

| 값 | 비율 유지 | 영역 채움 / 잘림 여부 | 적합한 상황 (선택 기준) |
| --- | --- | --- | --- |
| `cover` | O | 영역을 빈틈없이 채움 (넘치는 부분 잘림) | 히어로 배너, 카드 썸네일 등 **빈 여백 없이 꽉 차야 하는 배경** |
| `contain` | O | 이미지 전체가 보이도록 맞춤 (빈 여백 발생 가능) | 로고, 제품 사진, 아이콘 등 **일부라도 잘리면 안 되는 이미지** |

### 3. `background-image` vs `<img>` 선택 기준 (면접 빈출)

| 비교 항목 | `background-image` (CSS) | `<img>` (HTML) |
| --- | --- | --- |
| 의미 및 SEO | 단순 장식용 (검색엔진·스크린 리더에 인식되지 않음) | 핵심 콘텐츠 (`alt` 속성으로 SEO 및 웹 접근성 확보) |
| 지연 로딩·최적화 | 기본 미지원 (JS 등 별도 처리 필요) | `loading="lazy"`, `srcset` 등 브라우저 기본 기능 지원 |
| 인쇄·우클릭 저장 | 브라우저 기본 인쇄 시 생략되는 경우가 많음 | 기본 인쇄 및 이미지 저장 지원 |
| 적합한 상황 | 배경 패턴, 장식 그래픽, 텍스트 위 커버 배너 | 상품 사진, 게시글 첨부 이미지, 프로필 사진 등 **데이터성 이미지** |

## CSS 문자 속성 (Font & Text)

### 1. 주요 문자 속성

| 속성 | 역할 | 주요 값 / 문법 예시 | 실무 포인트 |
| --- | --- | --- | --- |
| `font-family` | 글꼴 지정 | `"Pretendard", Arial, sans-serif` | 앞의 폰트가 없으면 다음 폰트로 대체. 마지막에 일반 패밀리(`sans-serif`, `serif`, `monospace`) 지정 권장 |
| `font-size` | 글자 크기 | `16px`, `1rem`, `1.2em` | 유지보수·접근성 측면에서 `px`보다 루트(`html`) 기준 단위인 `rem` 주로 사용 |
| `font-weight` | 글자 굵기 | `400`(`normal`), `700`(`bold`), `100`~`900` | 폰트 파일이 지원하는 굵기만 정확히 렌더링됨(미지원 시 브라우저 근사·합성 처리) |
| `font-style` | 글자 기울임 | `normal`, `italic`, `oblique` | 강조 의미가 필요하면 CSS 대신 HTML `<em>` 태그 사용 |
| `line-height` | 줄 간격(행간) | `1.5`, `150%`, `24px` | 단위 없는 숫자(`1.5`) 권장. `%`·`px`는 계산된 길이가 상속되지만, 단위 없는 값은 **배율** 자체가 상속됨 |
| `letter-spacing` | 글자 간격(자간) | `normal`, `-0.02em`, `1px` | 글자 크기에 비례하도록 `px`보다 `em` 단위가 유리 |
| `color` | 글자 색상 | `#111827`, `rgba(0, 0, 0, 0.8)`, `currentColor` | 하위 요소로 상속됨. `a` 태그는 브라우저 기본 스타일 때문에 별도 지정 필요 |
| `text-align` | 인라인 콘텐츠 가로 정렬 | `left`, `right`, `center`, `justify` | 블록 요소 자체가 아니라 블록 **내부**의 텍스트·인라인 요소를 정렬 |
| `text-decoration` | 텍스트 선 장식 | `none`, `underline`, `line-through` | `a` 태그 기본 밑줄 제거(`none`)에 주로 사용. 밑줄 위치 조정은 `text-underline-offset` 활용 |
| `text-transform` | 영문 대소문자 변환 | `none`, `uppercase`, `lowercase`, `capitalize` | 실제 HTML 텍스트 데이터는 바꾸지 않고 화면 표시만 변환 |
| `vertical-align` | 인라인·표 셀 세로 정렬 | `baseline`(기본), `middle`, `top`, `bottom` | 일반 블록(`div`) 내부 세로 정렬에는 동작하지 않음(인라인, `inline-block`, `table-cell` 전용) |
| `white-space` | 공백·줄바꿈 처리 | `normal`, `nowrap`, `pre`, `pre-wrap`, `pre-line` | `nowrap`은 한 줄 고정(말줄임 필수). DB에서 온 개행(`\n`)을 출력할 때 `pre-line`이나 `pre-wrap` 사용 |
| `word-break` | 단어 줄바꿈 기준 | `normal`, `break-all`, `keep-all` | 한글이 단어 중간에서 끊기는 것을 막으려면 `keep-all` 지정 |
| `overflow-wrap` | 영역 초과 긴 단어 줄바꿈 | `normal`, `break-word`, `anywhere` | 기존 `word-wrap`의 표준 속성명. 긴 URL·영문 연속 문자열의 레이아웃 이탈 방지에 필수 |
| `text-overflow` | 넘친 텍스트 표시 방식 | `clip`(기본), `ellipsis` | 단독 동작 불가. `overflow: hidden` + `white-space: nowrap`과 함께 사용해야 `...` 처리됨 |

### 2. 실무 빈출 문자 처리 조합

| 목적 | 필수 속성 조합 | 비고 |
| --- | --- | --- |
| **한 줄 말줄임(`...`)** | `overflow: hidden; white-space: nowrap; text-overflow: ellipsis;` | 요소에 너비(`width` 또는 `max-width`) 제한이 있어야 동작 |
| **여러 줄 말줄임** | `display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;` | 비표준 접두사 기반이나 주요 브라우저에서 사실상 표준처럼 사용 |
| **게시글 개행(`\n`) 유지** | `white-space: pre-wrap; overflow-wrap: break-word;` | 공백과 줄바꿈을 유지하면서 영역을 넘는 긴 단어도 자동 줄바꿈 |

---

## CSS 위치 속성 (Position & Stacking)

### 1. 주요 위치 속성

| 속성 | 역할 | 주요 값 / 문법 예시 | 실무 포인트 |
| --- | --- | --- | --- |
| `position` | 요소의 배치 기준 결정 | `static`, `relative`, `absolute`, `fixed`, `sticky` | 기본값은 `static`. 아래 선택 기준 표 참고 |
| `top` / `right` / `bottom` / `left` | 기준점으로부터의 이동 거리 | `0`, `10px`, `50%`, `auto` | `position: static`에서는 무시됨. 네 방향 단축 속성 `inset` 사용 가능(예: `inset: 0`) |
| `z-index` | 쌓임 순서(앞/뒤 층위) | `auto`(기본), `0`, `10`, `100`, `-1` | 일반적으로 `position: static`에는 미적용(Flex·Grid 아이템은 예외). **쌓임 맥락(Stacking Context)** 안에 갇히므로 `9999` 남발은 안티패턴 |

### 2. `position` 값 비교 및 선택 기준

| 값 | 문서 흐름(Flow) 유지 | 이동 기준점 | 적합한 상황 (선택 기준) |
| --- | --- | --- | --- |
| `static` (기본) | O | 이동 불가 (`top` 등 무시) | 별도 위치 제어가 필요 없는 일반 배치 |
| `relative` | O (원래 공간 유지) | 자기 자신의 원래 위치 | 미세 위치 이동, **자식 `absolute` 요소의 기준점(부모) 지정** |
| `absolute` | X (공간 제거) | `static`이 아닌 가장 가까운 조상 (없으면 초기 컨테이닝 블록) | 카드 위 배지, 드롭다운 메뉴, 툴팁 등 부모 기준 정밀 겹침 배치 |
| `fixed` | X (공간 제거) | 뷰포트(브라우저 화면) (조상에 `transform`·`filter` 등 있으면 그 조상 기준) | 상단 고정 헤더, 모달 배경(Overlay), 플로팅 Top 버튼 |
| `sticky` | O (임계점 도달 전) | 가장 가까운 스크롤 컨테이너 | 표(`thead`) 헤더 고정, 긴 본문의 섹션 제목·목차 고정 (조상에 `overflow: hidden` 시 미동작 주의) |

---

## CSS 유동 속성 (Float & Clear)

### 1. 주요 유동 속성

| 속성 | 역할 | 주요 값 | 실무 포인트 |
| --- | --- | --- | --- |
| `float` | 요소를 좌/우로 띄워 인라인 요소가 감싸게 함 | `none`(기본), `left`, `right`, `inline-start`, `inline-end` | 문서 일반 흐름에서 벗어나 **부모 높이가 `0`으로 무너지는 현상(Height Collapse)** 발생. 부모에 `display: flow-root` 또는 `::after` Clearfix(`content: ""; display: block; clear: both;`)로 복원 |
| `clear` | 앞선 `float`의 영향을 해제 | `none`(기본), `left`, `right`, `both` | `float` 다음 요소가 옆으로 파고들지 않도록 아래로 내릴 때 `clear: both` 지정 |

## CSS Flexbox (1차원 레이아웃)

### 1. 컨테이너(부모) 속성

| 속성 | 역할 | 주요 값 / 문법 예시 | 실무 포인트 |
| --- | --- | --- | --- |
| `display` | Flex 컨테이너 활성화 | `flex`, `inline-flex` | 직계 자식만 Flex 아이템이 됨 |
| `flex-direction` | 주축(Main Axis) 방향 결정 | `row`(기본), `row-reverse`, `column`, `column-reverse` | 축 방향에 따라 `justify-content`와 `align-items`의 적용 방향이 바뀜 |
| `flex-wrap` | 아이템 줄바꿈 허용 여부 | `nowrap`(기본), `wrap`, `wrap-reverse` | 기본값(`nowrap`)은 공간이 부족해도 한 줄에 구겨 넣으므로, 카드 목록 등은 `wrap` 필수 |
| `flex-flow` | 방향 + 줄바꿈 단축 표기 | `row wrap`, `column nowrap` | `flex-direction`과 `flex-wrap`을 한 번에 지정 |
| `justify-content` | **주축(Main Axis)** 정렬 | `flex-start`, `center`, `flex-end`, `space-between`, `space-around`, `space-evenly` | 내비게이션 양끝 배치는 `space-between`, 균등 간격은 `space-evenly` |
| `align-items` | **교차축(Cross Axis)** 한 줄 정렬 | `stretch`(기본), `flex-start`, `center`, `flex-end`, `baseline` | 정중앙 정렬 조합: `display: flex; justify-content: center; align-items: center;` |
| `align-content` | 교차축 **여러 줄** 정렬 | `stretch`, `flex-start`, `center`, `space-between` | `flex-wrap: wrap`으로 **2줄 이상**이 되었을 때만 동작 |
| `gap` | 아이템 사이 간격 | `16px`, `12px 24px` (행 열) | `margin`과 달리 바깥쪽 여백을 건드리지 않고 **사이 간격만** 깔끔하게 부여 |

### 2. 아이템(자식) 속성

| 속성 | 역할 | 주요 값 / 문법 예시 | 실무 포인트 |
| --- | --- | --- | --- |
| `flex-grow` | 남은 공간 확장 비율 | `0`(기본), `1`, `2` | `0`이면 늘어나지 않음. 남은 공간을 균등 분할할 때 `1` 지정 |
| `flex-shrink` | 공간 부족 시 축소 비율 | `1`(기본), `0` | 아이콘·사이드바 등이 찌그러지지 않게 고정하려면 `flex-shrink: 0` 필수 |
| `flex-basis` | 아이템의 기본 크기 | `auto`(기본), `0`, `200px`, `30%` | `flex-direction`이 `row`면 너비, `column`이면 높이의 초기 기준점 |
| `flex` | `grow` + `shrink` + `basis` 단축 | `flex: 1` (`1 1 0%`), `flex: 0 0 240px` | 실무에서 개별 속성보다 단축 표기 권장. **`flex: 1`**은 남은 영역을 꽉 채울 때 가장 많이 씀 |
| `align-self` | 개별 아이템의 교차축 정렬 덮어쓰기 | `auto`(기본), `flex-start`, `center`, `flex-end` | 부모의 `align-items` 설정을 특정 아이템 하나만 다르게 적용할 때 사용 |
| `order` | 시각적 배치 순서 변경 | `0`(기본), `-1`, `1`, `2` | 화면 순서만 바꾸고 HTML DOM 순서(탭 키 이동·스크린 리더)는 바뀌지 않으므로 남발 금지 |

---

## CSS Grid (2차원 레이아웃)

### 1. 컨테이너(부모) 속성

| 속성 | 역할 | 주요 값 / 문법 예시 | 실무 포인트 |
| --- | --- | --- | --- |
| `display` | Grid 컨테이너 활성화 | `grid`, `inline-grid` | 행(Row)과 열(Column)을 동시에 제어 |
| `grid-template-columns` | 열(가로) 트랙 크기 정의 | `200px 1fr 1fr`, `repeat(3, 1fr)`, `repeat(auto-fit, minmax(250px, 1fr))` | **`fr`**은 남은 공간의 비율 단위. 반응형 카드 그리드는 `auto-fit` + `minmax()` 조합이 표준 |
| `grid-template-rows` | 행(세로) 트랙 크기 정의 | `80px 1fr 60px`, `repeat(2, auto)` | 전체 페이지 골격(`header / main / footer`) 설계 시 활용 |
| `grid-template-areas` | 이름으로 영역 지도 작성 | `"header header" "nav main" "footer footer"` | 직관적인 레이아웃 설계 가능. 자식에서 `grid-area: header`로 매핑 |
| `gap` | 행·열 사이 간격 | `16px`, `20px 12px` (`row-gap` `column-gap`) | 옛 `grid-gap` 대신 표준인 `gap` 사용 |
| `justify-items` / `align-items` | **셀 내부** 아이템 가로 / 세로 정렬 | `stretch`(기본), `start`, `center`, `end` | 단축 속성: `place-items: center;` |
| `justify-content` / `align-content` | **그리드 전체**의 가로 / 세로 정렬 | `start`, `center`, `end`, `space-between` | 트랙 합계 크기가 컨테이너보다 작을 때만 동작 |
| `grid-auto-rows` / `grid-auto-columns` | 명시하지 않은 암묵적 트랙 크기 | `minmax(100px, auto)`, `150px` | 데이터 개수가 가변적일 때 생성되는 새 행의 최소 높이 고정에 유용 |
| `grid-auto-flow` | 자동 배치 방향 및 빈 공간 채움 | `row`(기본), `column`, `dense` | `dense`는 크기가 다른 아이템 사이의 빈 칸을 뒤의 작은 아이템으로 채움 |

### 2. 아이템(자식) 속성

| 속성 | 역할 | 주요 값 / 문법 예시 | 실무 포인트 |
| --- | --- | --- | --- |
| `grid-column` | 아이템이 차지할 **열(가로)** 범위 | `1 / 3`, `1 / -1`, `span 2` | `1 / -1`은 첫 번째 선부터 **마지막 선까지 전체 병합**. `span 2`는 2칸 병합 |
| `grid-row` | 아이템이 차지할 **행(세로)** 범위 | `1 / 3`, `span 2` | 세로로 여러 행을 병합할 때 사용 |
| `grid-area` | 영역 이름 지정 또는 범위 단축 | `header`, `1 / 1 / 3 / 3` | `grid-template-areas`와 연결하거나 `row-start / col-start / row-end / col-end`로 지정 |
| `justify-self` / `align-self` | 개별 아이템의 셀 내 가로 / 세로 정렬 | `auto`(기본), `start`, `center`, `end`, `stretch` | 단축 속성: `place-self: center;` |

### 3. `auto-fit` vs `auto-fill` 비교 (반응형 그리드 핵심)

| 값 | 동작 방식 (아이템 수가 한 줄보다 적을 때) | 적합한 상황 (선택 기준) |
| --- | --- | --- |
| `auto-fit` | 빈 트랙의 너비를 `0`으로 접고, **기존 아이템이 남은 공간을 늘려서 채움** | 카드 개수가 적어도 **화면 가로를 꽉 채워야 할 때** (대부분의 실무 기본값) |
| `auto-fill` | **빈 트랙의 공간을 그대로 유지**하고 기존 아이템의 너비를 고정 | 검색 결과·상품 목록 등에서 아이템이 1~2개뿐일 때 **카드가 지나치게 길어지는 것을 막아야 할 때** |

---

## Flexbox vs Grid 선택 기준

| 상황 / 기준 | 선택할 방식 | 이유 |
| --- | --- | --- |
| **한 방향(가로 또는 세로)** 정렬 | **Flexbox** | 1차원 구조에 최적화되어 코드가 단순하고 유연함 |
| **행과 열을 동시**에 맞추는 격자 구조 | **Grid** | 대시보드, 달력, 갤러리, 헤더/사이드바/본문 전체 골격에 적합 |
| **콘텐츠 크기 기준**으로 자연스럽게 배치 | **Flexbox** | 아이템 자체의 크기가 레이아웃을 결정 (예: 태그 목록, 내비게이션 메뉴) |
| **레이아웃(틀) 기준**으로 콘텐츠를 끼워 맞춤 | **Grid** | 먼저 칸(Track)의 크기를 정의하고 아이템을 배치 (예: 반응형 카드 그리드) |
| **실무 권장 조합** | **Grid + Flexbox 혼용** | 전체 페이지 골격·카드 배치는 **Grid**, 각 카드 내부(제목·가격·버튼) 정렬은 **Flexbox** |
