FROM node:24.22.3
LABEL Eakkabin Jaikeawma <eakkabin@drivesoft.co.th>

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
# A wildcard is used to ensure both package.json AND package-lock.json are copied
# where available (npm@5+)
COPY package*.json ./

# Dev image: nodemon and express are devDependencies
RUN npm install

# run as the unprivileged user that ships with the node image
USER node

# Bundle app source
COPY . .

EXPOSE 8000

CMD [ "npm", "start" ]