/**
 * All in One Accessibility - settings page entry (Rails plugin)
 *
 * Loads config.json (served next to the page by the gem's Rails engine) and
 * shows the settings page for the site's domain.
 */

import React from "react"
import ReactDOM from "react-dom/client"
import { type AioaConfig, loadConfig } from "./settings/appConfig"
import { SettingsPage } from "./settings/SettingsPage"
import "./settings/settings.css"

const container = document.getElementById("root")
if (!container) throw new Error("Root element not found")
const root = ReactDOM.createRoot(container)

function render(config: AioaConfig) {
    root.render(
        <React.StrictMode>
            <SettingsPage config={config} />
        </React.StrictMode>
    )
}

/** config.json is missing: the page was not opened from the Rails engine */
function ConfigError({ message }: { message: string }) {
    const dark = window.matchMedia?.("(prefers-color-scheme: dark)").matches
    return (
        <div id="aioa-settings" data-theme={dark ? "dark" : "light"}>
            <div className="aioa-page">
                <main>
                    <section className="aioa-card aioa-error-card">
                        <h2>The site&rsquo;s configuration could not be loaded</h2>
                        <p>
                            Open this page from your Rails app, at the path where <code>AllInOneAccessibility::Engine</code> is mounted in{" "}
                            <code>config/routes.rb</code> (for example <code>/aioa/</code>).
                        </p>
                        <p>{message}</p>
                    </section>
                </main>
            </div>
        </div>
    )
}

loadConfig()
    .then(render)
    .catch((err: unknown) => {
        console.error("All in One Accessibility:", err)
        root.render(<ConfigError message={err instanceof Error ? err.message : String(err)} />)
    })
