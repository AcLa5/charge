---
# ===== 文章信息栏（两条 --- 之间，格式必须是英文半角） =====

# 文章标题（必填）；标题里有冒号、# 等符号时要用英文双引号包起来，如 "你好：世界"
title: 无编程基础的AI辅助+Hugo+Cloudflare个人博客网站建立

# 摘要（建议填），显示在首页文章卡片和搜索结果里
description: 无任何编程基础的我，创建个人博客的经历。仅供参考，算不上教程。

# 发布日期（必填），格式 2026-12-20 或 2026-12-20 10:30；决定排序和归到哪一年
date: 2026-12-21

# 封面图（可选）：图片放同一文件夹后写文件名；没有封面图就不要写这行
# image: cover.jpg

# 分类（可选）：会出现在右侧栏“分类”里
categories:
  - 计算机

# 标签（可选）：会出现在右侧栏“标签云”里
tags:
  - 计算机
  - AI
  - 经历

# 草稿开关（可选）：true = 不发布，写完改 false 或删掉这行
draft: false

# 自定义网址最后一段（可选）：不写就用文件夹名 test
# slug: hugo-cloudflare-blog
---

<!-- 以下为正文 -->

Hugo是一个基于Go语言开发的静态网站生成器，专注于快速生成高效的静态网站，非常适合用于博客、文档网站等场景。

在AI时代，虽然几句话就能让AI帮你干好创建个人博客的事，但是本人没有编程基础，看不懂AI的“暗箱操作”，所以我选择GitHub上开源的模板。以下是我创建这个博客的经历。

## 创建GitHub账号
首先前往[GitHub](https://github.com/)创建一个账号。网络问题无法访问GitHub时，可以用一些免费的加速器。

GitHub是全球最大、最主流的开源代码托管平台。这个[博客的代码](https://github.com/AcLa5/charge)就托管在GitHub上，博客的新建或修改就源于里面代码的新增或修改。

## 使用公开模板创建博客仓库
GitHub上一个项目对应一个仓库，可以新建或复制其他开源公开模板来创建属于自己的仓库，但需要遵守该项目的开源协议，不能冒充为原创。

我复制了[hugo-theme-stack-starter](https://github.com/CaiJimmy/Hugo-theme-stack-starter)这个公开模板创建一个仓库，作为这个博客的代码仓库。使用该公开模板作为博客需要署名，就是本博客尾端的“*使用 Hugo 构建、主题 Stack 由 Jimmy 设计* ”。

在不修改仓库初始代码的情况下，部署出来的博客是[这样的](https://starter.stack.cai.im/)

## Cloudflare Pages静态网站托管预处理
Cloudflare Pages是一个免费易用的静态网站托管服务，它可以把GitHub里的源码自动构建成网页并发布到网上。每次在GitHub上更新代码，它都会自动更新（会有略微延迟）。

- 禁用模板的“部署到 GitHub Pages”的工作流。这里用Cloudflare 后它就用不上了，每次提交还会跑一次并报错。打开博客仓库的Actions，禁用自带的Build and deploy工作流即可。

- 给仓库加一个构建脚本 build.sh。因为Cloudflare 默认自带的 Hugo 版本比较旧，而 Stack 这个主题要求新版本。在仓库根目录新建build.sh文件，代码如下：

```
#!/usr/bin/env bash
set -euo pipefail

DART_SASS_VERSION=1.108.2
GO_VERSION=1.25.5
HUGO_VERSION=0.171.2
export TZ=Asia/Shanghai

mkdir -p "${HOME}/.local"

curl -fsSLJO "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz"
tar -C "${HOME}/.local" -xf "dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz"
export PATH="${HOME}/.local/dart-sass:${PATH}"

curl -fsSLJO "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz"
tar -C "${HOME}/.local" -xf "go${GO_VERSION}.linux-amd64.tar.gz"
export PATH="${HOME}/.local/go/bin:${PATH}"

curl -fsSLJO "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-amd64.tar.gz"
mkdir -p "${HOME}/.local/hugo"
tar -C "${HOME}/.local/hugo" -xf "hugo_${HUGO_VERSION}_linux-amd64.tar.gz"
export PATH="${HOME}/.local/hugo:${PATH}"

echo "Dart Sass: $(sass --version)"
echo "Go: $(go version)"
echo "Hugo: $(hugo version)"

git config core.quotepath false
if [ "$(git rev-parse --is-shallow-repository)" = "true" ]; then git fetch --unshallow; fi

hugo --gc --minify
```

## 创建 Pages 项目并连接 GitHub
前往[Cloudflare](https://dash.cloudflare.com/sign-up)注册免费账号后，在Workers 和 Pages一栏创建来自GitHub的项目。Cloudflare现在会优先引导新用户使用 Workers，要坚定地选择Pages。

![Cloudflare创建Pages页面1](Pages1.png)
![Cloudflare创建Pages页面2](Pages2.png)
此后即可授权博客仓库至Pages项目，生产分支选master，构建命令填bash build.sh。成功后页面会给出一个 https://xxxx.pages.dev 的网址，点开就是部署的博客了。

以上博客就创建好了。如果就用 https://xxxx.pages.dev 当域名，全程是无需付费的。

## 其他
由于我并没有代码基础，所以我让AI查看这个博客的仓库，让它在每一条可修改的点上加上“#中文备注”。这样我就能直接看懂了，不需要编程基础。

我去某平台购买了.top域名（本博客唯一花钱的地方，平台基础价格34元一年），随后在Cloudflare更换域名。只需要买域名和完成实名认证，不需要服务器和解析（网页由 Cloudflare Pages 托管，解析也由 Cloudflare 自动完成）。原域名<https://charge-3r3.pages.dev/> 依然可以访问本站。

每篇博客的代码是以.md（Markdown）格式保存的，后续可以使用Markdown编辑器写博客文章，可以实时渲染格式，写作体验更好。

整个过程AI可能参考了很多人的教程然后才教的我，可惜我也不清楚AI到底参考了谁的教程，所以在此一并感谢写过教程的博主。
