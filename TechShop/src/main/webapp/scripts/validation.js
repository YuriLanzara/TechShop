// ============================================
// VALIDAZIONE FORM - TechShop
// ============================================

// Utility: mostra errore nel DOM
function showError(inputId, message) {
    var input = document.getElementById(inputId);
    var errorSpan = document.getElementById(inputId + '-error');
    
    if (!errorSpan) {
        errorSpan = document.createElement('span');
        errorSpan.id = inputId + '-error';
        errorSpan.style.color = 'red';
        errorSpan.style.fontSize = '0.9rem';
        errorSpan.style.display = 'block';
        errorSpan.style.marginTop = '0.2rem';
        input.parentNode.appendChild(errorSpan);
    }
    
    errorSpan.textContent = message;
    input.style.borderColor = 'red';
}

// Utility: rimuove errore
function clearError(inputId) {
    var input = document.getElementById(inputId);
    var errorSpan = document.getElementById(inputId + '-error');
    
    if (errorSpan) {
        errorSpan.textContent = '';
        errorSpan.style.display = 'none';
    }
    input.style.borderColor = '#ccc';
}

// ============================================
// VALIDAZIONE REGISTRAZIONE
// ============================================

function validateRegisterForm() {
    var name = document.getElementById('name');
    var surname = document.getElementById('surname');
    var email = document.getElementById('email');
    var password = document.getElementById('password');
    
    var isValid = true;
    
    // Nome (solo lettere e spazi, min 2 caratteri)
    var nameRegex = /^[A-Za-zÀ-ÖØ-öø-ÿ\s]{2,50}$/;
    if (!nameRegex.test(name.value)) {
        showError('name', 'Inserisci un nome valido (solo lettere, min 2 caratteri).');
        isValid = false;
    } else {
        clearError('name');
    }
    
    // Cognome (solo lettere e spazi, min 2 caratteri)
    if (!nameRegex.test(surname.value)) {
        showError('surname', 'Inserisci un cognome valido (solo lettere, min 2 caratteri).');
        isValid = false;
    } else {
        clearError('surname');
    }
    
    // Email (formato standard)
    var emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
    if (!emailRegex.test(email.value)) {
        showError('email', 'Inserisci un indirizzo email valido (es. nome@dominio.com).');
        isValid = false;
    } else {
        clearError('email');
    }
    
    // Password (min 6 caratteri, almeno 1 numero e 1 lettera)
    var passwordRegex = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,}$/;
    if (!passwordRegex.test(password.value)) {
        showError('password', 'La password deve contenere almeno 6 caratteri, con almeno 1 lettera e 1 numero.');
        isValid = false;
    } else {
        clearError('password');
    }
    
    return isValid;
}

// ============================================
// VALIDAZIONE LOGIN
// ============================================

function validateLoginForm() {
    var email = document.getElementById('email');
    var password = document.getElementById('password');
    
    var isValid = true;
    
    // Email (formato standard)
    var emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
    if (!emailRegex.test(email.value)) {
        showError('email', 'Inserisci un indirizzo email valido.');
        isValid = false;
    } else {
        clearError('email');
    }
    
    // Password (non vuota)
    if (password.value.trim() === '') {
        showError('password', 'Inserisci la password.');
        isValid = false;
    } else {
        clearError('password');
    }
    
    return isValid;
}

// ============================================
// VALIDAZIONE CHECKOUT
// ============================================

function validateCheckoutForm() {
    var shippingAddress = document.getElementById('shippingAddress');
    var paymentMethod = document.getElementById('paymentMethod');
    
    var isValid = true;
    
    // Indirizzo (min 10 caratteri)
    if (shippingAddress.value.trim().length < 10) {
        showError('shippingAddress', 'Inserisci un indirizzo completo (almeno 10 caratteri).');
        isValid = false;
    } else {
        clearError('shippingAddress');
    }
    
    // Metodo di pagamento
    if (paymentMethod.value === '') {
        showError('paymentMethod', 'Seleziona un metodo di pagamento.');
        isValid = false;
    } else {
        clearError('paymentMethod');
    }
    
    return isValid;
}

// ============================================
// VALIDAZIONE ADMIN - PRODOTTI
// ============================================

function validateProductForm() {
    var name = document.getElementById('name');
    var price = document.getElementById('price');
    var stock = document.getElementById('stock');
    
    var isValid = true;
    
    // Nome (min 3 caratteri)
    if (name.value.trim().length < 3) {
        showError('name', 'Il nome del prodotto deve avere almeno 3 caratteri.');
        isValid = false;
    } else {
        clearError('name');
    }
    
    // Prezzo (numero positivo)
    if (isNaN(price.value) || parseFloat(price.value) <= 0) {
        showError('price', 'Inserisci un prezzo valido (maggiore di 0).');
        isValid = false;
    } else {
        clearError('price');
    }
    
    // Stock (numero intero >= 0)
    if (!Number.isInteger(parseFloat(stock.value)) || parseInt(stock.value) < 0) {
        showError('stock', 'Inserisci una quantità valida (numero intero >= 0).');
        isValid = false;
    } else {
        clearError('stock');
    }
    
    return isValid;
}

// ============================================
// VALIDAZIONE CAMPI SINGOLI (onchange/oninput)
// ============================================

// Per la registrazione
function validateName() {
    var name = document.getElementById('name');
    var regex = /^[A-Za-zÀ-ÖØ-öø-ÿ\s]{2,50}$/;
    if (!regex.test(name.value)) {
        showError('name', 'Nome non valido (solo lettere, min 2 caratteri).');
    } else {
        clearError('name');
    }
}

function validateSurname() {
    var surname = document.getElementById('surname');
    var regex = /^[A-Za-zÀ-ÖØ-öø-ÿ\s]{2,50}$/;
    if (!regex.test(surname.value)) {
        showError('surname', 'Cognome non valido (solo lettere, min 2 caratteri).');
    } else {
        clearError('surname');
    }
}

function validateEmail() {
    var email = document.getElementById('email');
    var regex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
    if (!regex.test(email.value)) {
        showError('email', 'Inserisci un indirizzo email valido.');
    } else {
        clearError('email');
    }
}

function validatePassword() {
    var password = document.getElementById('password');
    var regex = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,}$/;
    if (!regex.test(password.value)) {
        showError('password', 'La password deve contenere almeno 6 caratteri, con almeno 1 lettera e 1 numero.');
    } else {
        clearError('password');
    }
}

// Per il checkout
function validateShippingAddress() {
    var address = document.getElementById('shippingAddress');
    if (address.value.trim().length < 10) {
        showError('shippingAddress', 'Inserisci un indirizzo completo (almeno 10 caratteri).');
    } else {
        clearError('shippingAddress');
    }
}

// Per l'admin (prodotti)
function validateProductName() {
    var name = document.getElementById('name');
    if (name.value.trim().length < 3) {
        showError('name', 'Il nome deve avere almeno 3 caratteri.');
    } else {
        clearError('name');
    }
}

function validateProductPrice() {
    var price = document.getElementById('price');
    if (isNaN(price.value) || parseFloat(price.value) <= 0) {
        showError('price', 'Inserisci un prezzo valido (> 0).');
    } else {
        clearError('price');
    }
}

function validateProductStock() {
    var stock = document.getElementById('stock');
    if (!Number.isInteger(parseFloat(stock.value)) || parseInt(stock.value) < 0) {
        showError('stock', 'Inserisci una quantità valida (intero >= 0).');
    } else {
        clearError('stock');
    }
}