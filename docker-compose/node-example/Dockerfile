FROM node:24.23.0-alpine
LABEL Eakkabin Jaikeawma <eakkabin@drivesoft.co.th>

RUN mkdir -p /usr/src/app
WORKDIR /usr/src/app

COPY ./app /usr/src/app/
RUN npm install --production

# run as the unprivileged user that ships with the node image
USER node

EXPOSE 8000

CMD [ "npm", "start" ]