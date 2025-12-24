FROM python:3.12-slim

# 工作目录
WORKDIR /app

# 复制核心文件
COPY requirements.txt .

# 运行安装命令，构建时执行命令
RUN pip install --no-cache-dir -r requirements.txt -U

# 复制文件（可以docker run的是否挂载 -v 挂载点:/app）
COPY . .

# 声明暴露端口(真正映射靠 docker run -p 宿主port:容器port)
EXPOSE 8000

# 默认执行命令（可以在docker run 启动时指定）
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
