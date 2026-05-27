FROM node:24

WORKDIR /app

COPY . .

RUN npm install -g pnpm@10.33.2
RUN pnpm install --frozen-lockfile
RUN pnpm --filter @open-design/daemon rebuild better-sqlite3 --pending

EXPOSE 7860

CMD ["pnpm", "tools-dev", "run", "web", "--host", "0.0.0.0", "--port", "7860"]