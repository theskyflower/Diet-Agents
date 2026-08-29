# Diet Agent

基于 Spring Boot 和 AgentScope 的智能饮食推荐服务。系统通过多 Agent 协作完成用户意图识别、信息澄清、餐食检索、推荐生成和风险控制，并提供个人餐食管理、会话记录、反馈收集及 Agent 调用追踪能力。

## 功能特性

- 多轮饮食推荐对话，支持意图识别和缺失信息追问
- 基于餐饮场景、口味、健康目标等槽位进行餐食匹配
- 支持公共餐食库和个人餐食库
- 支持推荐结果调整，例如“换一批”“清淡一点”“快一点”
- 健康风险识别与保守回复
- 会话、反馈、Agent Trace 和离线评估接口
- 内置简单 Web 页面，可直接通过浏览器访问

## 技术栈

- Java 21
- Spring Boot 3.3.13
- Spring Web
- MyBatis
- MySQL 8+
- AgentScope Spring Boot Starter
- DashScope / 通义千问模型
- Maven

## 环境要求

启动前请安装并配置：

- JDK 21+
- Maven 3.9+
- MySQL 8+
- 可用的 DashScope API Key

## 快速开始

### 1. 初始化数据库

创建数据库并执行初始化脚本：

```bash
mysql -u root -p < src/main/resources/db/diet_db.sql
```

如需导入增量餐食数据，再执行：

```bash
mysql -u root -p diet_db < src/main/resources/db/meal_item_data_increment.sql
```

### 2. 配置数据库和模型

推荐通过环境变量传入配置：

```powershell
$env:SPRING_DATASOURCE_URL = "jdbc:mysql://localhost:3306/diet_db?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true&createDatabaseIfNotExist=true"
$env:SPRING_DATASOURCE_USERNAME = "root"
$env:SPRING_DATASOURCE_PASSWORD = "你的 MySQL 密码"
$env:AGENTSCOPE_DASHSCOPE_API_KEY = "你的 DashScope API Key"
```

项目默认配置位于 `src/main/resources/application.yml`，也可以通过 Spring Boot 配置覆盖数据库地址、端口和模型名称：

```powershell
$env:DIET_LLM_MAIN_MODEL = "qwen-max"
$env:DIET_LLM_LIGHT_MODEL = "qwen-turbo"
```

> 不要将 API Key、数据库密码或其他密钥提交到 GitHub。建议将 `application.yml` 中的敏感值改为 `${AGENTSCOPE_DASHSCOPE_API_KEY:}` 等环境变量占位符，并立即轮换已经暴露过的 Key。

### 3. 启动服务

```bash
mvn spring-boot:run
```

服务默认运行在 `http://localhost:8080`，前端页面地址为：

```text
http://localhost:8080/index.html
```

### 4. 打包运行

```bash
mvn clean package
java -jar target/diet-agent-1.0-SNAPSHOT.jar
```

## 核心接口

所有需要用户身份的接口均支持请求头 `X-User-Id`，未提供时默认使用用户 ID `1`，仅适合本地调试。

### 创建会话

```bash
curl -X POST http://localhost:8080/api/v1/diet/sessions \
  -H "X-User-Id: 1"
```

### 饮食推荐对话

```bash
curl -X POST http://localhost:8080/api/v1/diet/chat \
  -H "Content-Type: application/json" \
  -H "X-User-Id: 1" \
  -d '{
    "sessionId": "会话 ID",
    "message": "今天晚餐想吃清淡一点",
    "sourceMode": "PUBLIC",
    "context": {}
  }'
```

### 查询槽位选项

```text
GET /api/v1/diet/slot-options
```

### 餐食管理

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/api/v1/diet/meals/public` | 查询公共餐食 |
| GET | `/api/v1/diet/meals/personal` | 查询个人餐食 |
| POST | `/api/v1/diet/meals/personal` | 创建个人餐食 |
| PUT | `/api/v1/diet/meals/personal/{mealId}` | 修改个人餐食 |
| DELETE | `/api/v1/diet/meals/personal/{mealId}` | 删除个人餐食 |

### 反馈和评估

```text
POST /api/v1/diet/feedback
POST /api/v1/diet/evaluations
```

Agent 调用追踪接口位于：

```text
/api/v1/diet/debug
```

## 项目结构

```text
src/main/java/com/diet/
├── agent/          Agent 构建器和工厂
├── config/         AgentScope 和应用配置
├── controller/     HTTP 接口
├── model/          请求、响应和数据模型
├── service/        对话编排、推荐、会话、反馈等业务逻辑
├── mapper/         MyBatis Mapper
└── util/           JSON 和 Prompt 工具

src/main/resources/
├── application.yml 应用配置
├── db/              数据库脚本和餐食数据
├── diet/prompts/    各 Agent 的 Prompt
├── mapper/          MyBatis XML 映射
└── static/          内置前端页面
```

## 测试

执行单元测试和构建检查：

```bash
mvn test
```

## 免责声明

本项目提供的是一般饮食推荐，不构成医疗诊断、治疗建议或个性化营养处方。涉及疾病、药物、过敏或特殊膳食需求时，请咨询专业医生或注册营养师。
