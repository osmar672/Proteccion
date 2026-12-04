FROM node:24-alpine AS build
WORKDIR /workspace
COPY .deploy /tmp/source
RUN cat /tmp/source/source-*.b64 | base64 -d | tar -xz -C /workspace \
    && rm -rf /tmp/source \
    && npm install --prefix /workspace/frontend --include=dev \
    && npm run build --prefix /workspace/frontend \
    && npm install --prefix /workspace/backend --include=dev

FROM node:24-alpine AS runtime
ENV NODE_ENV=production
WORKDIR /app
COPY --from=build /workspace/backend ./backend
COPY --from=build /workspace/frontend/dist ./frontend/dist
WORKDIR /app/backend
EXPOSE 3000
CMD ["sh", "-c", "npm run migrate && npm start"]
