# Deploy the AdGenius Website

This is a fully static website (HTML + CSS + JavaScript). It does not require a backend server or database.

---

## Option 1: Run locally (fastest — no internet required)

### macOS
Double-click **`start.command`** in this folder. It will automatically start a local server and open the site in your browser.

### Linux / Windows (WSL / Git Bash)
Open a terminal in this folder and run:

```bash
./start.sh
```

### Any OS with Ruby
If you have Ruby installed, you can also run:

```bash
ruby server.rb
```

Then open [http://localhost:8080](http://localhost:8080) in your browser.

---

## Option 2: Share with a public link (Netlify Drop — easiest)

1. Go to **[https://app.netlify.com/drop](https://app.netlify.com/drop)**.
2. Drag and drop this entire `Website` folder onto the page.
3. Netlify will instantly give you a public URL (e.g., `https://abc123.netlify.app`).
4. Share that link with anyone.

> **Tip:** If you create a free Netlify account, the site will stay live permanently and you can assign a custom domain later.

---

## Option 3: GitHub Pages (free & automatic updates)

If you push this folder to a GitHub repository, GitHub Pages can host it for free.

### Quick setup
1. Create a new repository on GitHub.
2. Push the contents of this folder to the repository (including the `.github/workflows/` folder).
3. In the repository, go to **Settings → Pages → Build and deployment**.
4. Select **GitHub Actions** as the source.
5. The included `.github/workflows/deploy.yml` file will automatically deploy the site on every push.
6. Your site will be available at `https://yourusername.github.io/reponame`.

### Why this is the best option
- **Permanent link** that works 24/7.
- **Auto-deploy:** every time you update files on GitHub, the website updates automatically within ~1 minute.
- **Free forever** on a public repository.

---

## Option 4: Cloudflare Pages or Vercel

Both offer free static hosting:

- **Cloudflare Pages:** [https://pages.cloudflare.com](https://pages.cloudflare.com) — drag-and-drop or connect a Git repo.
- **Vercel:** [https://vercel.com](https://vercel.com) — import a Git repo or use the CLI.

---

## What makes this site "sharable"

- **Open Graph meta tags** are included in `index.html`, so when you share the link on Slack, iMessage, LinkedIn, or Twitter, it shows a rich preview with title and description.
- A **Share button** in the top navigation lets visitors copy the site URL to their clipboard instantly.
- All links use relative paths, so the site works correctly whether it is hosted at the root of a domain or in a sub-folder.

---

## Troubleshooting

### "Port 8080 is already in use"
If another app is using port 8080, you can start the server on a different port:

```bash
PORT=3000 ruby server.rb
```

### Xcode license prompt on macOS
If you see an Xcode license message when trying to run scripts, open Terminal and run:

```bash
sudo xcodebuild -license accept
```

This is a one-time system requirement for some built-in developer tools on macOS.

### "This site works on my machine but looks broken for others"
Make sure you deploy the **entire folder**, including the `scenarios/` sub-folder and all HTML files inside it.
