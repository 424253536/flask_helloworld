# 使用官方Python基础镜像
FROM python:3.9-slim

# 设置工作目录
WORKDIR /app

# 将 requirements.txt 复制到工作目录
COPY requirements.txt .

# 安装依赖
RUN pip install --no-cache-dir -r requirements.txt

# 将所有应用代码复制到工作目录
COPY . .

# 暴露应用运行的端口
EXPOSE 5000

# 定义容器启动时运行的命令
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]