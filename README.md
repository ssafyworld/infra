# infra

SSAFY WORLD 로컬 개발 인프라

## 실행

```sh
cp .env.example .env
docker compose up -d --wait
```

- PostgreSQL과 Redis는 `127.0.0.1`에서만 접속할 수 있다.
- 5432 포트가 이미 쓰이고 있으면 `.env`의 `POSTGRES_PORT`를 바꾼다.
- 6379 포트가 이미 쓰이고 있으면 `.env`의 `REDIS_PORT`를 바꾸고, `realtime/.env`의 `REDIS_URL`도 같은 포트로 맞춘다.
- Redis는 realtime 서버의 확장용(Colyseus presence, 방 목록 캐시)과 서바이벌 판 기록에 쓴다. 디스크에 1초마다 저장한다(AOF). Redis를 재시작하면 realtime 서버도 재시작한다.

## DB 계정·이름 변경

PostgreSQL은 볼륨이 비어 있을 때 한 번만 초기화된다.
첫 실행 뒤에 `.env`의 `POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD`를 바꾸면 반영되지 않는다.
반영하려면 볼륨을 지우고 다시 띄운다. **DB 데이터와 Redis 데이터(서바이벌 판 기록, 채팅 내역)가 모두 삭제된다.**

```sh
docker compose down -v
docker compose up -d --wait
```
