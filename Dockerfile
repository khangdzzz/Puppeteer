FROM node:16.19.0-alpine

WORKDIR /usr/src/app

# Installing packages & dependencies
RUN corepack enable && corepack prepare yarn@3.4.1 --activate
COPY yarn.lock .yarn .yarnrc.yml package.json ./
COPY .yarn/plugins ./.yarn/plugins
RUN YARN_ENABLE_IMMUTABLE_INSTALLS=false yarn install

# Install Chrome and dependencies for PDF generation
RUN apk update && apk add --no-cache \
    chromium \
    nss \
    freetype \
    freetype-dev \
    harfbuzz \
    ca-certificates \
    ttf-freefont \
    udev \
    dumb-init \
    bash \
    gcompat \
    libc6-compat \
    curl \
    tzdata

# Set environment variables for Puppeteer
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium-browser
ENV CHROME_BIN=/usr/bin/chromium-browser
ENV CHROME_PATH=/usr/bin/chromium-browser

# Setting the image timezone
RUN cp /usr/share/zoneinfo/Asia/Tokyo /etc/localtime && echo "Asia/Tokyo" > /etc/timezone


COPY . .

CMD ["node", "index.js"]
 