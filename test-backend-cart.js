// test-backend-cart.js

class BackendCartTester {
  constructor() {
    this.baseURL = 'http://localhost:8080/api';
    this.user = JSON.parse(localStorage.getItem('loggedInUser') || 'null');
  }

  async getBackendCart() {
    if (!this.user) {
      console.log('❌ Please login first');
      return;
    }
    try {
      const response = await fetch(`${this.baseURL}/cart`, {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${localStorage.getItem('token') || ''}`
        }
      });
      if (response.ok) {
        const cartData = await response.json();
        console.log('✅ Backend Cart Data:', cartData);
        return cartData;
      } else {
        console.log('❌ Failed to get cart:', response.status, response.statusText);
        return null;
      }
    } catch (error) {
      console.log('❌ Error fetching cart:', error);
      return null;
    }
  }
} 