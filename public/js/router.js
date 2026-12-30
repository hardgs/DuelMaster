// ============================================
   // Router - Client-side Hash Routing
   // ============================================

console.log('router.js module executing...');

class Router {
  constructor() {
    this.routes = new Map();
    this.notFoundHandler = null;
    this.currentRoute = null;
    this.currentParams = null;
    
    // Listen for hash changes
    window.addEventListener('hashchange', () => this.handleHashChange());
  }
  
  addRoute(pattern, handler) {
    // Convert pattern to regex
    const regexPattern = pattern
      .replace(/\//g, '\\/')
      .replace(/:([^/]+)/g, '(?<$1>[^/]+)');
    
    const regex = new RegExp(`^${regexPattern}$`);
    this.routes.set(regex, { pattern, handler, regex });
  }
  
  setNotFoundHandler(handler) {
    this.notFoundHandler = handler;
  }
  
  navigate(hash) {
    // Ensure hash starts with #
    if (!hash.startsWith('#')) hash = '#' + hash;
    
    // Update URL without triggering hashchange
    history.pushState(null, '', hash);
    this.handleHashChange();
  }
  
  replace(hash) {
    if (!hash.startsWith('#')) hash = '#' + hash;
    history.replaceState(null, '', hash);
    this.handleHashChange();
  }
  
  handleHashChange() {
    const hash = window.location.hash || '#';
    this.matchRoute(hash);
  }
  
  matchRoute(hash) {
    for (const [regex, route] of this.routes) {
      const match = hash.match(regex);
      if (match) {
        this.currentRoute = route.pattern;
        this.currentParams = match.groups || {};
        route.handler(this.currentParams);
        return;
      }
    }
    
    // No match - 404
    if (this.notFoundHandler) {
      this.notFoundHandler();
    }
  }
  
  getCurrentRoute() {
    return this.currentRoute;
  }
  
  getCurrentParams() {
    return this.currentParams;
  }
  
  // Generate URL for a route with params
  generateUrl(pattern, params = {}) {
    let url = pattern;
    for (const [key, value] of Object.entries(params)) {
      url = url.replace(`:${key}`, encodeURIComponent(value));
    }
    return url;
  }
  
  // Go back in history
  back() {
    history.back();
  }
  
  // Get query parameters from current hash
  getQueryParams() {
    const hash = window.location.hash;
    const queryIndex = hash.indexOf('?');
    if (queryIndex === -1) return {};
    
    const queryString = hash.slice(queryIndex + 1);
    const params = new URLSearchParams(queryString);
    const result = {};
    for (const [key, value] of params) {
      result[key] = value;
    }
    return result;
  }
}

// Expose to window
window.Router = Router;