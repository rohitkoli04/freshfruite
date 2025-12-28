// ... existing code ...
// RESTORE: Original api-service.js for frontend-backend integration with all API methods and robust error handling.
// ... existing code ... 

class ApiService {
  constructor() {
    this.baseURL = 'http://localhost:8080/api';
    this.timeout = 10000;
  }

  getToken() {
    return localStorage.getItem('token') ||
      (JSON.parse(localStorage.getItem('loggedInUser') || '{}').token);
  }

  async makeRequest(endpoint, options = {}) {
    const url = `${this.baseURL}${endpoint}`;
    const token = this.getToken();
    const defaultHeaders = {
      'Content-Type': 'application/json',
      ...(token && { 'Authorization': 'Bearer ' + token })
    };
    const requestOptions = {
      headers: { ...defaultHeaders, ...options.headers },
      ...options
    };
    try {
      const controller = new AbortController();
      const timeoutId = setTimeout(() => controller.abort(), this.timeout);
      const response = await fetch(url, { ...requestOptions, signal: controller.signal });
      clearTimeout(timeoutId);
      if (!response.ok) {
        if (response.status === 401) {
          localStorage.removeItem('token');
          localStorage.removeItem('loggedInUser');
          window.location.href = 'login.html';
          throw new Error('Authentication required');
        }
        throw new Error(`HTTP error! status: ${response.status}`);
      }
      return await response.json();
    } catch (error) {
      console.error('API Request failed:', error);
      throw error;
    }
  }

  // Auth
  async login(email, password) {
    const response = await this.makeRequest('/users/login', {
      method: 'POST',
      body: JSON.stringify({ email, password })
    });
    
    if (response.success && response.token) {
      localStorage.setItem('token', response.token);
      localStorage.setItem('userId', response.user.id);
    }
    
    return response;
  }
  
  async signup(username, email, password) {
    const response = await this.makeRequest('/users/register', {
      method: 'POST',
      body: JSON.stringify({ username, email, password })
    });
    
    if (response.success && response.token) {
      localStorage.setItem('token', response.token);
      localStorage.setItem('userId', response.user.id);
    }
    
    return response;
  }
  
  async logout() {
    localStorage.removeItem('token');
    localStorage.removeItem('userId');
    localStorage.removeItem('loggedInUser');
  }

  // Products
  async getProducts() {
    return this.makeRequest('/products');
  }
  async getProductById(id) {
    return this.makeRequest(`/products/${id}`);
  }

  // Cart - Updated for Spring Boot backend
  async getCart(userId) {
    return this.makeRequest(`/cart/user/${userId}`);
  }
  async addToCart(cartItem) {
    return this.makeRequest('/cart', {
      method: 'POST',
      body: JSON.stringify(cartItem)
    });
  }
  async removeFromCart(cartItemId) {
    return this.makeRequest(`/cart/${cartItemId}`, { method: 'DELETE' });
  }
  async updateCart(cartItemId, quantity) {
    return this.makeRequest(`/cart/${cartItemId}?quantity=${quantity}`, { 
      method: 'PUT' 
    });
  }

  // Orders
  async createOrder(orderData) {
    return this.makeRequest('/orders', {
      method: 'POST',
      body: JSON.stringify(orderData)
    });
  }
  async getOrders(userId) {
    return this.makeRequest(`/orders/user/${userId}`);
  }

  // Liked Products
  async getLikedProducts(userId) {
    return this.makeRequest(`/likes/user/${userId}`);
  }
  async likeProduct(likedProduct) {
    return this.makeRequest('/likes', {
      method: 'POST',
      body: JSON.stringify(likedProduct)
    });
  }
  async unlikeProduct(likeId) {
    return this.makeRequest(`/likes/${likeId}`, { method: 'DELETE' });
  }
}

// Only one instance:
const apiService = new ApiService();
window.apiService = apiService; 