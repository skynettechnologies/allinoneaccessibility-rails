import { fileURLToPath } from "node:url"
import react from "@vitejs/plugin-react-swc"
import { defineConfig, type Plugin } from "vite"

/**
 * Serves config.json on `npm run dev`, as AllInOneAccessibility::SettingsController
 * does in a Rails app:
 *   AIOA_WEBSITE=www.example.com AIOA_REGION=eu npm run dev
 * Without AIOA_WEBSITE the page shows its "domain needed" card.
 */
function devConfig(): Plugin {
    const DOMAIN_RE = /^(?=.{3,253}$)(?:[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\.)+[a-z]{2,63}$/
    return {
        name: "aioa-dev-config",
        apply: "serve",
        configureServer(server) {
            server.middlewares.use("/config.json", (_req, res) => {
                const raw = (process.env.AIOA_WEBSITE || "").trim().toLowerCase()
                const website = DOMAIN_RE.test(raw) ? raw : ""
                const region = process.env.AIOA_REGION === "eu" ? "eu" : "global"
                const host = region === "eu" ? "https://eu.skynettechnologies.com" : "https://www.skynettechnologies.com"
                res.setHeader("Content-Type", "application/json")
                res.setHeader("Cache-Control", "no-store")
                res.end(
                    JSON.stringify({
                        platform: "Ruby on Rails",
                        pluginVersion: "dev",
                        website,
                        websiteSource: website ? "website_url" : "",
                        websiteProblem: website ? "" : "missing",
                        siteUrl: "",
                        region,
                        loadStrategy: "idle",
                        delay: 5000,
                        scriptSrc: host + "/accessibility/js/all-in-one-accessibility-js-widget-minify.js?colorcode=#420083&token=&position=bottom_right",
                        widgetEnabled: true,
                        environment: "development",
                        ignoredOptions: [],
                    })
                )
            })
        },
    }
}

export default defineConfig({
    // Relative asset URLs: the page is served wherever the engine is mounted (/aioa/ by default)
    base: "./",
    plugins: [react(), devConfig()],
    build: {
        outDir: fileURLToPath(new URL("../settings", import.meta.url)),
        emptyOutDir: true,
        target: "es2022",
    },
})
