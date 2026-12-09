# 奶蛙跳树 · MochiTree 改造版

在一棵挂满玻璃彩球和钻石的圣诞树前，**奶蛙一只一只自己跳上树、挂到枝上，挂满后再集体旋转并咯咯笑**。可以把奶蛙换成朋友的照片。

素材与渲染全部来自原作者 [xjsbx8/mochi-tree](https://github.com/xjsbx8/mochi-tree)（MIT），本版只改了"奶蛙什么时候出现、怎么出现、转不转、笑不笑"，没有新增任何角色。

## 打开方式

- 双击 `index.html`，或拖进 Chrome / Edge；
- 在线版：https://4mp6tru4sgw0a.doubao.link/app/app_17kh522wva0
- **点一下画面**才会解锁声音（浏览器策略），否则只有动画没有笑声。

## 演出顺序

| 时间 | 画面 |
| --- | --- |
| 0 – 1.8s | 一棵完整的树，树上没有奶蛙，只有彩球、钻石、礼物盒、彩带和树顶星 |
| 1.8s 起 | 奶蛙**从树裙外的地面一只一只蹦起来**，沿螺旋弧线飞向自己的枝头，每只间隔约 0.115s，到达时挤压回弹、挂上线扣和吊线 |
| 约 10s | 64 只全部挂满，左上角计数从 0 数到 64 |
| 再停 1.1s | 从下往上**波浪式旋转**：每只原地转一圈（正脸→侧脸→后脑→转回来），边转边发出"咯咯咯"的笑声；转完归位继续轻晃 |
| 之后 | 每隔一两秒随机一只再转一圈 + 笑一声，树一直是活的 |

## 换成朋友的照片

三种方式，都是把 64 只奶蛙的脸一起换掉：

1. 面板点「换成朋友的照片」，选一张图（建议正脸、正方形裁切，光线均匀）；
2. 直接把图片文件**拖进页面**；
3. 地址栏加 `#photo=<图片地址>`（仅支持 http/https/data URL）。

换完要还原，点「还原奶蛙」。

照片是画成圆形头像贴到奶蛙脸上（带暖金描边），奶蛙转背对你的时候头像会自动收起来。

## 换笑声

- 「换笑声」按钮第一次点是上传自己的音频（mp3 / wav / m4a），再次点是用回内置的合成笑声；
- 内置笑声是 Web Audio 现场合成的"奶蛙咯咯笑"：短促鼻音爆破 + 换气气声 + 收尾上扬的"啊"，每只音高随机，所以是一片此起彼伏的合唱，不是同一段音频叠着放。

## 录制并下载

点「录制并下载视频」，会从 0 秒重新演一遍，把 canvas 画面和声音一起录成 `奶蛙跳树旋转.webm`（约 30–38 秒，Chrome / Edge 可用）。
想要 mp4 可以用剪映或 ffmpeg 转一下：

```
ffmpeg -i 奶蛙跳树旋转.webm -c:v libx264 -crf 20 -c:a aac 奶蛙跳树旋转.mp4
```

## 调试参数

在地址后面加：

- `#t=8.5&freeze` —— 定格在第 8.5 秒那一帧（方便截图）；
- `#photo=<url>` —— 预置一张照片。

## 部署到 GitHub Pages

本机没有装 git，仓库需要你用账号建。两种都行：

**A. 让我直接用 API 推（推荐）**
在 GitHub → Settings → Developer settings → Personal access tokens 建一个 classic token，勾 `repo` 权限，把令牌发我，我直接建仓、上传、开 Pages，把 `https://<你的用户名>.github.io/mochi-tree/` 给你。

**B. 自己上传（3 步，全程点鼠标）**

1. 打开 https://github.com/new ，仓库名填 `mochi-tree`，Public，Create；
2. 在仓库页点 `Add file → Upload files`，把本目录里的 `index.html`、`README.md`、`.nojekyll` 一起拖进去，Commit；
3. 进 `Settings → Pages`，Source 选 `Deploy from a branch`，Branch 选 `main` + `/ (root)`，Save；等 1 分钟，页面就是 `https://<用户名>.github.io/mochi-tree/`。

`.nojekyll` 是一个空文件，作用是让 Pages 别用 Jekyll 处理页面（省掉一堆 404）。

也可以用本目录的 `publish-github.ps1`：

```powershell
.\publish-github.ps1 -Token "ghp_xxx" -Repo "mochi-tree"
```

它会用 API 建仓、上传 `index.html`、开启 Pages 并打印站点地址。

## 许可

原项目 MIT，见 `LICENSE`。改造部分同样 MIT，可商用，保留原作者署名即可。
