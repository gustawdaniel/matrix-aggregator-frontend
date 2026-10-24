FROM node:26-alpine

WORKDIR /opt/app

# Enable pnpm via npm
RUN npm install -g pnpm

COPY ./package.json ./pnpm-lock.yaml ./

# Install dependencies using pnpm
RUN pnpm install --frozen-lockfile

COPY ./ .

# Build the project
RUN pnpm build