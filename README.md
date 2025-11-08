# Portfolio Website Deployment with Docker Compose

This project allows you to run your portfolio HTML page locally using Docker and Docker Compose.

---

## 1. Download Website Source

To download the source code of the website, use the following command:

```bash
curl -L -o page.html 'https://abdhesh-kumar-devops-ofnyqg3.gamma.site/'
```

This command fetches the HTML content of the page and saves it as `page.html` in your current directory.

---

## 2. Folder Structure

Your project folder should look like this:

```
test1/
 ├─ page.html
 ├─ Dockerfile
 └─ docker-compose.yml
```

---

## 3. Dockerfile

Create a `Dockerfile` with the following content:

```dockerfile
# Use a lightweight Nginx image
FROM nginx:alpine

# Remove default Nginx index
RUN rm /usr/share/nginx/html/*

# Copy your HTML page to Nginx folder
COPY page.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80
```

> ⚠️ If your page includes CSS, JS, or images, copy the entire folder:
>
> ```dockerfile
> COPY . /usr/share/nginx/html/
> ```

---

## 4. Docker Compose File

Create a `docker-compose.yml` file with the following content:

```yaml
version: '3.9'

services:
  web:
    build: .
    ports:
      - "8080:80"
    container_name: portfolio_page
    restart: unless-stopped
```

---

## 5. Deployment Steps

1. **Build and run the container:**

```bash
docker-compose up --build -d
```

2. **Check running containers:**

```bash
docker ps
```

You should see a container named `portfolio_page` running.

3. **Open your browser**:

```
http://localhost:8080
```

Your portfolio page should be visible.

4. **Stop the container:**

```bash
docker-compose down
```

---

## 6. Practice Steps

* Edit `page.html` locally and rebuild:

```bash
docker-compose up --build -d
```

* Add CSS or JS files in the same folder and update Dockerfile to copy all files.
* Test on different ports by changing `8080:80` in `docker-compose.yml`.
* View logs for debugging:

```bash
docker-compose logs -f
```

---

## 7. Notes

* Make sure Docker and Docker Compose are installed on your laptop.
* Use `docker-compose down -v` to remove volumes if needed.

