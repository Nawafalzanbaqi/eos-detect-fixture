# Marker file. Discovery detects the PRESENCE of a Dockerfile, never its contents.
# Kept minimal on purpose — see README.md.
FROM node:20-alpine
WORKDIR /app
CMD ["node", "-e", "console.log('detect fixture')"]
