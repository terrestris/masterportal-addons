# E2E setup: builds the Masterportal with the addons of this repo (target "portal")
# and the Playwright test runner (target "e2e"). Used via compose.e2e.yml.

# ── build: Masterportal + addons ─────────────────────────────────────────────
FROM node:24-bookworm AS build

# defaults are set in compose.e2e.yml
ARG MASTERPORTAL_REPO
ARG MASTERPORTAL_TAG

RUN git clone --depth 1 --branch "$MASTERPORTAL_TAG" "$MASTERPORTAL_REPO" /mp
WORKDIR /mp
RUN npm ci --ignore-scripts

COPY . /src

# space separated addon list, default: keys of test/e2e/config/addonsConf.json
ARG ADDONS=""
RUN ADDONS="${ADDONS:-$(node -p "Object.keys(require('/src/test/e2e/config/addonsConf.json')).join(' ')")}" \
    && for ADDON in $ADDONS; do \
        echo "Adding addon $ADDON" \
        && cp -r "/src/$ADDON" "addons/$ADDON" \
        && if [ -f "addons/$ADDON/package-lock.json" ]; then (cd "addons/$ADDON" && npm ci); \
           elif [ -f "addons/$ADDON/package.json" ]; then (cd "addons/$ADDON" && npm install); fi \
        || exit 1; \
    done \
    # masterportal >= 3.27 needs at least two portals for the build, "basic" is kept
    && cp -r /src/test/e2e/config portal/e2e \
    && cp /src/test/e2e/config/addonsConf.json addons/addonsConf.json

# the build task asks for the portal folder, empty input = default "portal"
RUN echo "" | NODE_OPTIONS=--max-old-space-size=3072 npm run build \
    && test -f dist/e2e/index.html

# ── portal: static server for the build ──────────────────────────────────────
FROM nginx:1.29-alpine AS portal
COPY --from=build /mp/dist /usr/share/nginx/html

# ── e2e: Playwright test runner ──────────────────────────────────────────────
FROM node:24-bookworm AS e2e

# outside of $HOME, so the tests can run as non-root user
ENV PLAYWRIGHT_BROWSERS_PATH=/ms-playwright
WORKDIR /work
COPY package.json package-lock.json ./
# browser version follows @playwright/test from package-lock.json
RUN npm ci && npx playwright install --with-deps chromium

COPY playwright.config.js ./
COPY helpers ./helpers
COPY test/e2e ./test/e2e

CMD ["npm", "run", "test:e2e:all"]
