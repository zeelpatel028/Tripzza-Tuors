document.addEventListener('DOMContentLoaded', () => {

    // --- Utility: Validation Functions ---

    /**
     * Show Error Message and Error State
     * @param {HTMLElement} input - The input element
     * @param {String} message - Error message
     */
    function showError(input, message) {
        // Find existing feedback element or create one
        let feedback = input.parentElement.querySelector('.input-feedback');
        if (!feedback) {
            feedback = document.createElement('small');
            feedback.className = 'input-feedback';
            input.parentElement.appendChild(feedback);
        }

        input.classList.add('error');
        input.classList.remove('success');
        feedback.innerText = message;
        feedback.className = 'input-feedback error';

        // Remove shake animation class after it plays to allow re-playing
        // But since we use animation in CSS on .error, simple add/remove might be needed if we want re-shake
    }

    /**
     * Show Success State
     * @param {HTMLElement} input - The input element
     */
    function showSuccess(input) {
        let feedback = input.parentElement.querySelector('.input-feedback');

        input.classList.add('success');
        input.classList.remove('error');
        if (feedback) {
            feedback.innerText = '';
            feedback.className = 'input-feedback success';
        }
    }

    /**
     * Check Email Validity
     * @param {HTMLElement} input
     * @returns {Boolean}
     */
    function checkEmail(input) {
        const re = /^(([^<>()\[\]\\.,;:\s@"]+(\.[^<>()\[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/;
        if (input.value.trim() === '') {
            showError(input, 'Email is required');
            return false;
        } else if (!re.test(input.value.trim())) {
            showError(input, 'Email is not valid');
            return false;
        } else {
            showSuccess(input);
            return true;
        }
    }

    /**
     * Check Required Field
     * @param {HTMLElement} input
     * @returns {Boolean}
     */
    function checkRequired(input) {
        if (input.value.trim() === '') {
            showError(input, `${getFieldName(input)} is required`);
            return false;
        } else {
            showSuccess(input);
            return true;
        }
    }

    /**
     * Check Input Length
     * @param {HTMLElement} input
     * @param {Number} min
     * @param {Number} max
     * @returns {Boolean}
     */
    function checkLength(input, min, max) {
        if (input.value.trim().length < min) {
            showError(input, `${getFieldName(input)} must be at least ${min} characters`);
            return false;
        } else if (input.value.trim().length > max) {
            showError(input, `${getFieldName(input)} must be less than ${max} characters`);
            return false;
        } else {
            showSuccess(input);
            return true;
        }
    }

    /**
     * Get Field Name for messages
     * @param {HTMLElement} input
     */
    function getFieldName(input) {
        // Try to get name from placeholder or id, capitalized
        return input.id.charAt(0).toUpperCase() + input.id.slice(1);
    }



    /**
     * Check Password Strength
     * @param {HTMLElement} input
     * @returns {Boolean}
     */
    function checkStrongPassword(input) {
        // At least 8 chars, 1 uppercase, 1 lowercase, 1 number, 1 special char
        const re = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$/;
        if (input.value.trim() === '') {
            showError(input, 'Password is required');
            return false;
        } else if (!re.test(input.value.trim())) {
            showError(input, 'Password must be 8+ chars with uppercase, lowercase, number & special char.');
            return false;
        } else {
            showSuccess(input);
            return true;
        }
    }

    /**
     * Check Passwords Match
     * @param {HTMLElement} input1
     * @param {HTMLElement} input2
     * @returns {Boolean}
     */
    function checkMatch(input1, input2) {
        if (input2.value.trim() === '') {
            showError(input2, 'Confirm Password is required');
            return false;
        }
        if (input1.value !== input2.value) {
            showError(input2, 'Passwords do not match');
            return false;
        }
        showSuccess(input2);
        return true;
    }


    // --- Login Form Handling ---

    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        const emailInput = document.getElementById('email');
        const passwordInput = document.getElementById('password');
        const btn = loginForm.querySelector('button');

        // Real-time validation listeners
        if (emailInput) {
            emailInput.addEventListener('input', () => checkEmail(emailInput));
            emailInput.addEventListener('blur', () => checkEmail(emailInput));
        }
        if (passwordInput) {
            // Just check required/length for password on input
            passwordInput.addEventListener('input', () => {
                if (passwordInput.value.trim() !== '') checkRequired(passwordInput);
            });
            passwordInput.addEventListener('blur', () => checkRequired(passwordInput));
        }


        loginForm.addEventListener('submit', async (e) => {
            e.preventDefault();

            // Validate all fields
            const isEmailValid = checkEmail(emailInput);
            const isPasswordValid = checkRequired(passwordInput);

            if (!isEmailValid || !isPasswordValid) {
                // Shake validation handles visual cues
                return;
            }

            const email = emailInput.value.trim();
            const password = passwordInput.value.trim();

            // Loading State
            const originalText = btn.innerText;
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Signing In...';
            btn.disabled = true;

            try {
                // Call Auth
                const result = await Auth.login(email, password);

                if (result.success) {
                    // Success visual
                    showSuccess(emailInput);
                    showSuccess(passwordInput);

                    if (result.user.role === 'admin') {
                        window.location.href = '../pages/admin/dashboard.html';
                    } else {
                        window.location.href = '../index.html';
                    }
                } else {
                    // Show error on form or password field?
                    // Typically "Invalid credentials" is global or on password
                    showError(passwordInput, "Invalid credentials or login failed");
                    // alert("Login Failed: " + result.message); 

                    // Reset Button
                    btn.innerText = originalText;
                    btn.disabled = false;
                }
            } catch (err) {
                console.error(err);
                // System error
                showError(passwordInput, "System Error: " + err.message);
                btn.innerText = originalText;
                btn.disabled = false;
            }
        });
    }

    // --- Signup Form Handling ---
    // (Assuming signup might share this file or be in modal)
    const signupForm = document.getElementById('signupFormModal') || document.getElementById('signupForm');
    if (signupForm) {
        const nameInput = document.getElementById('signupName');
        const emailInput = document.getElementById('signupEmail');
        const passwordInput = document.getElementById('signupPassword');
        const confirmPasswordInput = document.getElementById('signupConfirmPassword'); // New field
        const btn = signupForm.querySelector('button');

        // Real-time
        if (nameInput) nameInput.addEventListener('input', () => checkRequired(nameInput));
        if (emailInput) emailInput.addEventListener('input', () => checkEmail(emailInput));
        if (passwordInput) passwordInput.addEventListener('input', () => checkStrongPassword(passwordInput));
        if (confirmPasswordInput) confirmPasswordInput.addEventListener('input', () => checkMatch(passwordInput, confirmPasswordInput));

        signupForm.addEventListener('submit', async (e) => {
            e.preventDefault();

            const isNameValid = checkRequired(nameInput);
            const isEmailValid = checkEmail(emailInput);
            const isPasswordValid = checkStrongPassword(passwordInput);
            const isMatch = checkMatch(passwordInput, confirmPasswordInput);

            if (!isNameValid || !isEmailValid || !isPasswordValid || !isMatch) {
                return;
            }

            const name = nameInput.value;
            const email = emailInput.value;
            const password = passwordInput.value;

            // Split Name
            const parts = name.trim().split(' ');
            const firstName = parts[0];
            const lastName = parts.slice(1).join(' ') || '';

            const userData = {
                firstName,
                lastName,
                email,
                password
            };

            // Loading State
            const originalText = btn.innerText;
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Creating Account...';
            btn.disabled = true;

            try {
                const result = await Auth.signup(userData);

                if (result.success) {
                    alert("Account created successfully! Redirecting...");
                    window.location.href = '../index.html';
                } else {
                    alert(result.message);
                    btn.innerText = originalText;
                    btn.disabled = false;
                }
            } catch (err) {
                console.error(err);
                alert("Signup failed: " + err.message);
                btn.innerText = originalText;
                btn.disabled = false;
            }
        });
    }

    // --- Forgot Password Logic ---
    const forgotEmailInput = document.getElementById('forgotEmail');
    const btnVerifyEmail = document.getElementById('btnVerifyEmail');
    const forgotEmailError = document.getElementById('forgotEmailError');
    const stepEmail = document.getElementById('forgotStepEmail');
    const stepReset = document.getElementById('forgotStepReset');
    const stepSuccess = document.getElementById('forgotStepSuccess');

    const newPasswordInput = document.getElementById('newPassword');
    const confirmNewPasswordInput = document.getElementById('confirmNewPassword');
    const btnResetPassword = document.getElementById('btnResetPassword');
    const resetPassError = document.getElementById('resetPassError');

    let verifiedEmail = '';

    if (btnVerifyEmail) {
        btnVerifyEmail.addEventListener('click', async () => {
            const email = forgotEmailInput.value.trim();
            if (!email) {
                forgotEmailError.innerHTML = '<i class="fas fa-exclamation-circle me-1"></i> Email is required';
                forgotEmailError.classList.remove('d-none');
                return;
            }

            btnVerifyEmail.disabled = true;
            btnVerifyEmail.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Verifying...';
            forgotEmailError.classList.add('d-none');

            try {
                const result = await Auth.verifyEmail(email);
                if (result.exists) {
                    verifiedEmail = email;
                    stepEmail.classList.add('d-none');
                    stepReset.classList.remove('d-none');
                    console.log("Email verified:", verifiedEmail);
                } else {
                    forgotEmailError.innerHTML = '<i class="fas fa-exclamation-circle me-1"></i> Email not found.';
                    forgotEmailError.classList.remove('d-none');
                }
            } catch (err) {
                console.error("Verification Error:", err);
                forgotEmailError.innerHTML = '<i class="fas fa-exclamation-circle me-1"></i> System error. Try again.';
                forgotEmailError.classList.remove('d-none');
            } finally {
                btnVerifyEmail.disabled = false;
                btnVerifyEmail.innerText = 'Verify Email';
            }
        });
    }

    if (btnResetPassword) {
        btnResetPassword.addEventListener('click', async () => {
            const pass = newPasswordInput.value;
            const confirm = confirmNewPasswordInput.value;

            if (pass.length < 6) {
                resetPassError.innerHTML = '<i class="fas fa-exclamation-circle me-1"></i> Min 6 characters required';
                resetPassError.classList.remove('d-none');
                return;
            }

            if (pass !== confirm) {
                resetPassError.innerHTML = '<i class="fas fa-exclamation-circle me-1"></i> Passwords don\'t match.';
                resetPassError.classList.remove('d-none');
                return;
            }

            btnResetPassword.disabled = true;
            btnResetPassword.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Updating...';
            resetPassError.classList.add('d-none');

            try {
                if (!verifiedEmail) throw new Error("Missing verified email context");
                const result = await Auth.resetPassword(verifiedEmail, pass);
                if (result.success) {
                    stepReset.classList.add('d-none');
                    stepSuccess.classList.remove('d-none');
                } else {
                    resetPassError.innerText = "Reset failed: " + (result.error || "Unknown error");
                    resetPassError.classList.remove('d-none');
                }
            } catch (err) {
                console.error("Reset Error:", err);
                resetPassError.innerHTML = '<i class="fas fa-exclamation-circle me-1"></i> Reset failed. Try again.';
                resetPassError.classList.remove('d-none');
            } finally {
                btnResetPassword.disabled = false;
                btnResetPassword.innerText = 'Reset Password';
            }
        });
    }

    // Reset Modal when closed
    const forgotModalEl = document.getElementById('forgotPasswordModal');
    if (forgotModalEl) {
        forgotModalEl.addEventListener('hidden.bs.modal', () => {
            stepEmail.classList.remove('d-none');
            stepReset.classList.add('d-none');
            stepSuccess.classList.add('d-none');
            forgotEmailInput.value = '';
            newPasswordInput.value = '';
            confirmNewPasswordInput.value = '';
            verifiedEmail = '';
        });
    }
});
