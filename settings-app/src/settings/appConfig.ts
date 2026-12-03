/**
 * ---------------------------------------------------------------------------
 * All in One Accessibility - site config (Rails plugin)
 * ---------------------------------------------------------------------------
 * What the gem's Rails engine (AllInOneAccessibility::SettingsController) tells the
 * settings page about the Rails app, served next to the page as config.json: the
 * live site's domain and where it came from, and the gem's options.
 */

import type { DataRegion } from "./api"
import { isObject, toStr } from "./util"

export interface IgnoredOption {
    name: string
    value: string
    reason: string
}

/**
 * Where the live site's domain came from, checked in this order:
 *   website_url          config.website_url in the gem's initializer
 *   default_url_options  Rails.application.routes.default_url_options[:host]
 *   action_mailer        config.action_mailer.default_url_options[:host]
 *   request              the host this page was opened on (a public domain only)
 */
export type WebsiteSource = "" | "website_url" | "default_url_options" | "action_mailer" | "request"

export interface AioaConfig {
    platform: string
    pluginVersion: string
    /** Live site's domain, "" when none could be found */
    website: string
    /** Where the domain came from */
    websiteSource: WebsiteSource
    /** Why there is no domain: none configured, or not a public domain */
    websiteProblem: "" | "missing" | "not-public"
    /** The configured host as written, when it is not a public domain */
    siteUrl: string
    region: DataRegion
    loadStrategy: "idle" | "delay" | "head"
    delay: number
    scriptSrc: string
    /** config.enabled: whether the layout helper adds the widget in this environment */
    widgetEnabled: boolean
    /** Rails.env of the app serving this page */
    environment: string
    ignoredOptions: IgnoredOption[]
}

const SOURCES = ["", "website_url", "default_url_options", "action_mailer", "request"] as const
const PROBLEMS = ["", "missing", "not-public"] as const
const STRATEGIES = ["idle", "delay", "head"] as const

function oneOf<T extends string>(value: unknown, allowed: readonly T[], fallback: T): T {
    return allowed.includes(value as T) ? (value as T) : fallback
}

/** Load config.json; rejects when it is missing or is not the gem's config */
export async function loadConfig(): Promise<AioaConfig> {
    const response = await fetch("./config.json", {
        cache: "no-store",
        credentials: "same-origin",
        headers: { Accept: "application/json" },
    })
    if (!response.ok) {
        throw new Error("config.json answered " + response.status)
    }
    const raw: unknown = await response.json()
    if (!isObject(raw)) {
        throw new Error("config.json is not an object")
    }
    return {
        platform: toStr(raw.platform) || "Ruby on Rails",
        pluginVersion: toStr(raw.pluginVersion),
        website: toStr(raw.website),
        websiteSource: oneOf(raw.websiteSource, SOURCES, ""),
        websiteProblem: oneOf(raw.websiteProblem, PROBLEMS, ""),
        siteUrl: toStr(raw.siteUrl),
        region: raw.region === "eu" ? "eu" : "global",
        loadStrategy: oneOf(raw.loadStrategy, STRATEGIES, "idle"),
        delay: Number(raw.delay) || 0,
        scriptSrc: toStr(raw.scriptSrc),
        widgetEnabled: raw.widgetEnabled !== false,
        environment: toStr(raw.environment),
        ignoredOptions: Array.isArray(raw.ignoredOptions)
            ? raw.ignoredOptions.filter(isObject).map(o => ({ name: toStr(o.name), value: toStr(o.value), reason: toStr(o.reason) }))
            : [],
    }
}
