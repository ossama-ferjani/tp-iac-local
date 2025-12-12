FROM alpine:latest
RUN apk update && apk add --no-cache nginx && rm -rf /var/cache/apk/*
RUN echo "<h1 style='text-align:center;margin-top:100px;color:#2c3e50;'>Application Deployed via Terraform IaC !</h1>" > /var/lib/nginx/html/index.html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
