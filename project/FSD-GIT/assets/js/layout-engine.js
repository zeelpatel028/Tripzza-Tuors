/**
 * Tripzza Layout Engine - Professional Component Loader
 * Handles dynamic HTML injection, path resolution, and caching.
 */

class ComponentLoader {
    constructor() {
        this.cache = new Map();
        this.loading = new Set();
        this.basePath = this._calculateBasePath();
    }

    /**
     * Calculate relative path prefix to reach project root.
     * e.g., if in /pages/admin/dashboard.html, returns '../../'
     */
    _calculateBasePath() {
        const path = window.location.pathname;
        const depth = (path.match(/\//g) || []).length;

        // This logic assumes the project root is at a specific depth or based on project structure.
        // For local development on Windows (e.g., /D:/Path/To/Project/index.html)
        // We'll detect the 'pages' directory to determine depth relative to root.

        if (path.includes('/pages/admin/')) return '../../';
        if (path.includes('/pages/')) return '../';
        return '';
    }

    /**
     * Load a component into a container
     * @param {string} containerId - ID of the target element
     * @param {string} componentPath - Path to the component relative to root (e.g., 'components/navbar.html')
     * @param {function} callback - Function to run after successful injection
     */
    async load(containerId, componentPath, callback = null) {
        const container = document.getElementById(containerId);
        if (!container) return;

        // Prevent duplicate concurrent loads for the same container
        if (this.loading.has(containerId)) return;
        this.loading.add(containerId);

        try {
            const absolutePath = this.basePath + componentPath;
            let html = this.cache.get(componentPath);

            if (!html) {
                const response = await fetch(absolutePath);
                if (!response.ok) throw new Error(`HTTP ${response.status}: Failed to load ${componentPath}`);
                html = await response.text();
                this.cache.set(componentPath, html);
            }

            // Process paths before injection
            const processedHtml = this._fixPaths(html);

            // Inject content
            container.innerHTML = processedHtml;

            // Execute scripts found in the component
            this._executeScripts(container);

            if (callback) callback();

        } catch (error) {
            console.error(`[ComponentLoader] Error loading ${componentPath}:`, error);
            container.innerHTML = `<div class="alert alert-danger p-2 small">Error loading component: ${componentPath}</div>`;
        } finally {
            this.loading.delete(containerId);
        }
    }

    /**
     * Fix relative paths inside the component based on current page depth.
     */
    _fixPaths(html) {
        if (!html) return '';

        const prefix = this.basePath;

        // 1. Fix src and href that start with assets/, pages/, components/, or index.html
        // Regex handles: href="index.html", href="pages/home.html", href="index.html#services" etc.
        const pathRegex = /(src|href)="(?!(http|https|\/\/|\/|\.\.\/))([^"]+)"/g;

        return html.replace(pathRegex, (match, attr, protocol, path) => {
            // Check if the path targets a project directory or the root index.html
            const targets = ['assets/', 'pages/', 'components/', 'index.html'];

            if (targets.some(t => path.startsWith(t))) {
                // Return cleaned path
                return `${attr}="${prefix}${path}"`;
            }
            return match;
        });
    }

    /**
     * Find and execute scripts in the injected HTML
     */
    _executeScripts(container) {
        const scripts = container.querySelectorAll('script');
        scripts.forEach(oldScript => {
            const newScript = document.createElement('script');
            Array.from(oldScript.attributes).forEach(attr => {
                newScript.setAttribute(attr.name, attr.value);
            });

            if (oldScript.innerHTML) {
                newScript.innerHTML = oldScript.innerHTML;
            }

            oldScript.parentNode.replaceChild(newScript, oldScript);
        });
    }
}

// Initialize Global Instance
window.layoutEngine = new ComponentLoader();
