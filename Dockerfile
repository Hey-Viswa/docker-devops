FROM node:18-alpine

# Step 2: Set the working directory inside the container
WORKDIR /app

# Step 3: Copy package files first (why? explained below)
COPY package*.json ./

# Step 4: Install dependencies inside the container
RUN npm install

# Step 5: Copy the rest of your code
COPY . .

# Step 6: Tell Docker your app runs on port 3000
EXPOSE 3000

# Step 7: Command to start the app
CMD ["node", "index.js"]
