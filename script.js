// Modal Functions
function openSignupModal() {
    document.getElementById('signupModal').style.display = 'block';
}

function closeSignupModal() {
    document.getElementById('signupModal').style.display = 'none';
    document.getElementById('signupForm').reset();
    hideAllRoleFields();
}

function openLoginModal() {
    document.getElementById('loginModal').style.display = 'block';
}

function closeLoginModal() {
    document.getElementById('loginModal').style.display = 'none';
    document.getElementById('loginForm').reset();
    document.getElementById('loginIDLabel').textContent = 'ID:';
    document.getElementById('loginIDHint').textContent = '';
}

// Update login label based on role
function updateLoginLabel() {
    const role = document.getElementById('loginRole').value;
    const label = document.getElementById('loginIDLabel');
    const hint = document.getElementById('loginIDHint');
    const input = document.getElementById('loginID');
    
    if (role === 'student') {
        label.textContent = 'NSU ID:';
        hint.textContent = 'Enter your NSU ID';
        input.placeholder = 'e.g., 1234567890';
    } else if (role === 'faculty') {
        label.textContent = 'Initial:';
        hint.textContent = 'Enter your faculty initial';
        input.placeholder = 'e.g., ABC';
    } else if (role === 'lab_assistant') {
        label.textContent = 'NID Number:';
        hint.textContent = 'Enter your NID number';
        input.placeholder = 'e.g., 1234567890';
    } else {
        label.textContent = 'ID:';
        hint.textContent = '';
        input.placeholder = '';
    }
}

// Close modal when clicking outside
window.onclick = function(event) {
    const signupModal = document.getElementById('signupModal');
    const loginModal = document.getElementById('loginModal');
    
    if (event.target == signupModal) {
        closeSignupModal();
    }
    if (event.target == loginModal) {
        closeLoginModal();
    }
}

// Role-based field display
function showRoleFields() {
    const role = document.getElementById('role').value;
    
    // Hide all role-specific fields first
    hideAllRoleFields();
    
    // Show appropriate fields based on role
    if (role === 'student') {
        document.getElementById('studentFields').style.display = 'block';
        setRequiredFields('studentFields', true);
    } else if (role === 'faculty') {
        document.getElementById('facultyFields').style.display = 'block';
        setRequiredFields('facultyFields', true);
    } else if (role === 'lab_assistant') {
        document.getElementById('labAssistantFields').style.display = 'block';
        setRequiredFields('labAssistantFields', true);
    }
}

function hideAllRoleFields() {
    const roleFields = document.querySelectorAll('.role-fields');
    roleFields.forEach(field => {
        field.style.display = 'none';
        setRequiredFields(field.id, false);
    });
}

function setRequiredFields(containerId, required) {
    const container = document.getElementById(containerId);
    const inputs = container.querySelectorAll('input, select, textarea');
    inputs.forEach(input => {
        input.required = required;
    });
}

// Form validation
document.getElementById('signupForm').addEventListener('submit', function(e) {
    const role = document.getElementById('role').value;
    
    if (!role) {
        e.preventDefault();
        alert('Please select a role');
        return false;
    }
    
    // Additional validation can be added here
});

// Close modal with Escape key
document.addEventListener('keydown', function(event) {
    if (event.key === 'Escape') {
        closeSignupModal();
        closeLoginModal();
    }
});
