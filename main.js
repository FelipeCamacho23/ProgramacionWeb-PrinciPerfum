document.addEventListener('DOMContentLoaded', () => {

  const PRODUCTOS_DB = [
    { id: 1, nombre: 'Inspiración Nº 18 - Good Girl', precio: 75000, categoria: 'femenino', imagen: 'img/perfume1.jpg', alt: 'Perfume Good Girl' },
    { id: 2, nombre: 'Inspiración Nº 22 - La Vie Est Belle', precio: 90000, categoria: 'femenino', imagen: 'img/perfume2.jpg', alt: 'Perfume La Vie Est Belle' },
    { id: 3, nombre: 'Inspiración Nº 05 - Sauvage', precio: 85000, categoria: 'masculino', imagen: 'img/perfume3.jpg', alt: 'Perfume Sauvage' },
    { id: 4, nombre: 'Inspiración Nº 77 - CK One', precio: 80000, categoria: 'unisex', imagen: 'img/perfume4.jpg', alt: 'Perfume CK One' }
  ];

  const renderizarProductos = (lista, gridId) => {
    const grid = document.getElementById(gridId);
    if (!grid) return; 

    if (lista.length === 0) {
      grid.innerHTML = '<p class="loading-message">No hay productos disponibles.</p>';
      return;
    }

    const formatter = new Intl.NumberFormat('es-CO', { style: 'currency', currency: 'COP', minimumFractionDigits: 0 });

    grid.innerHTML = lista.map(p => `
      <article class="product-card" data-category="${p.categoria}">
          <div class="img-container"><img src="${p.imagen}" alt="${p.alt}"></div>
          <h3>${p.nombre}</h3>
          <p class="price">${formatter.format(p.precio)}</p>
      </article>
    `).join('');
  };

  const fetchProductos = (categoria, gridId) => {
    const grid = document.getElementById(gridId);
    if (!grid) return;

    grid.innerHTML = '<p class="loading-message">Cargando productos...</p>';

    setTimeout(() => {
      const filtrados = categoria === 'todos' 
        ? PRODUCTOS_DB 
        : PRODUCTOS_DB.filter(p => p.categoria === categoria);
      
      renderizarProductos(filtrados, gridId);
    }, 500); 
  };

  const initTabs = (tabsId, gridId, catInicial) => {
    const container = document.getElementById(tabsId);
    if (!container) return;

    const buttons = container.querySelectorAll('button');
    buttons.forEach(btn => {
      btn.addEventListener('click', () => {
        buttons.forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        fetchProductos(btn.dataset.category, gridId);
      });
    });

    fetchProductos(catInicial, gridId);
  };

  const initMobileMenu = () => {
    const btn = document.getElementById('mobile-menu-button');
    if (btn) btn.addEventListener('click', () => document.body.classList.toggle('menu-open'));
  };

  initMobileMenu();
  initTabs('featured-tabs', 'featured-grid', 'femenino');
  initTabs('catalog-tabs', 'catalog-grid', 'todos');

});