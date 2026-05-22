# GitHub Pages에서 앱 실행하기

## 문제: README만 보일 때

저장소 **코드 탭**의 README와 **GitHub Pages 사이트**는 다릅니다.  
Pages 소스가 `main` 브랜치 / **(root)** 로 되어 있으면 `README.md`만 렌더링되고 **앱은 실행되지 않습니다.**

## 해결 (필수 설정)

### 1. GitHub Pages 소스 변경

1. GitHub 저장소 → **Settings** → **Pages**
2. **Build and deployment**
   - Source: **GitHub Actions** (Deploy from a branch 아님)
3. 저장

### 2. Actions 워크플로우 실행

`main` 브랜치에 푸시하면 **Deploy Web to GitHub Pages** 워크플로우가 자동 실행됩니다.

- Actions 탭에서 녹색 체크 확인
- Pages 설정에 표시된 URL 접속  
  예: `https://YOUR_USER.github.io/REPO_NAME/`

### 3. API 서버 연결 (로그인·데이터용)

GitHub Pages는 **프론트엔드만** 호스팅합니다. API는 별도 서버가 필요합니다.

#### Render.com (권장, 무료 티어)

1. [Render](https://render.com) → **New** → **Blueprint**
2. 이 저장소 연결 → `render.yaml` 적용
3. API 서비스 **CORS_ORIGIN** 에 Pages URL 입력  
   예: `https://YOUR_USER.github.io,https://YOUR_USER.github.io/REPO_NAME`
4. API URL 확인  
   예: `https://ocd-api-xxxx.onrender.com`

#### GitHub Variables 설정

저장소 → **Settings** → **Secrets and variables** → **Actions** → **Variables**

| 이름 | 값 예시 |
|------|---------|
| `NEXT_PUBLIC_API_URL` | `https://ocd-api-xxxx.onrender.com/api/v1` |

변수 추가 후 **Actions** → **Deploy Web to GitHub Pages** → **Re-run all jobs**

### 4. 확인

- Pages URL → **로그인 화면** / 홈이 보여야 함 (README 문서가 아님)
- 로그인: 시드 계정 `user@company.com` / `Password1!` (API·DB가 떠 있어야 함)

## 로컬 vs Pages

| 환경 | Web | API |
|------|-----|-----|
| 로컬 | `2-개발서버시작.bat` | localhost:4000 |
| GitHub Pages | Actions 배포 | Render 등 |

## Docker로 전체 실행 (README 문제 없음)

VPS 또는 PC에서:

```bash
docker compose -f docker-compose.prod.yml --env-file .env.production up -d
```

Web `http://서버:3000` · API `http://서버:4000`
