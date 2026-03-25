
document.addEventListener('DOMContentLoaded', async () => {



    // --- Auth Check & User Data Fetching ---
    let currentUser = null;

    async function checkAuthAndLoadProfile() {
        // 1. Check Supabase Auth
        if (window.supabaseClient) {
            const { data: { user } } = await window.supabaseClient.auth.getUser();
            if (user) {
                currentUser = user;
                // Fetch additional profile data
                await loadUserProfile(user.id);
                await fetchNotifications(user.id);
                return;
            }
        }

        // 2. Fallback to LocalStorage (Legacy/Demo support)
        try {
            const storedUser = JSON.parse(localStorage.getItem('tripzaa_current_user'));
            if (storedUser && storedUser.id) {
                currentUser = storedUser;
                // Since this is local storage, we might not have a DB profile link,
                // but we can try to fetch by ID if possible, or just use stored data.
                // For simplified flow, we'll try to fetch from DB using this ID.
                await loadUserProfile(storedUser.id);
                return;
            }
        } catch (e) {
            console.log("No local user found");
        }

        // 3. Not Logged In
        window.location.href = 'login.html';
    }

    function calculateAge(dobVal) {
        if (!dobVal) return 0;
        const dob = new Date(dobVal);
        const today = new Date();
        let age = today.getFullYear() - dob.getFullYear();
        const m = today.getMonth() - dob.getMonth();
        if (m < 0 || (m === 0 && today.getDate() < dob.getDate())) {
            age--;
        }
        return age > 0 ? age : 0;
    }

    // --- Load User Profile from DB tables ---
    let dbColumns = []; // Store columns found in the DB to avoid errors during update
    let originalData = {}; // Store original values to detect changes

    async function loadUserProfile(userId) {
        if (!userId) return;

        try {
            const { data: userData, error: userError } = await window.supabaseClient
                .from('user')
                .select('*')
                .eq('u_id', userId)
                .maybeSingle();

            if (userData) {
                // Track columns and original data for smart saving
                dbColumns = Object.keys(userData);
                originalData = JSON.parse(JSON.stringify(userData)); // Deep clone

                // Helper to get value regardless of case (to handle fullName vs fullname etc.)
                const getDbVal = (key) => {
                    const match = dbColumns.find(c => c.toLowerCase() === key.toLowerCase());
                    return match ? userData[match] : null;
                };

                // Update Sidebar & Header
                const fullName = getDbVal('fullName') || getDbVal('fullname');
                const email = getDbVal('email');

                const nameEl = document.getElementById('displayFullName');
                if (nameEl) nameEl.innerText = fullName || 'User';

                const emailEl = document.getElementById('sidebarEmail');
                if (emailEl) emailEl.innerText = email || '';

                const avatarEl = document.getElementById('sidebarAvatar');
                if (avatarEl) avatarEl.innerText = (fullName || 'U').charAt(0).toUpperCase();

                // Populate Personal Info Form
                setVal('p-fullname', fullName);
                setVal('p-email', email);
                setVal('p-mobile', getDbVal('phoneNo') || getDbVal('phoneno') || getDbVal('phone_no'));
                setVal('p-gender', getDbVal('gender'));

                const dob = getDbVal('dob');
                setVal('p-dob', dob);
                setVal('p-age', calculateAge(dob));

                setVal('p-whatsapp', getDbVal('phoneNo') || getDbVal('phoneno') || getDbVal('phone_no'));

                // Address
                setVal('p-perm-addr', getDbVal('address'));
                setVal('p-city', getDbVal('city'));
                setVal('p-state', getDbVal('state'));

                // Identity
                setVal('p-aadhar', getDbVal('aadhaar_number') || getDbVal('aadhar'));
                setVal('p-pan', getDbVal('pan_number') || getDbVal('pan'));
                setVal('p-passport', getDbVal('passport_number') || getDbVal('passport'));
                setVal('p-pass-expiry', getDbVal('passport_expiry'));

                // Populate Security Info
                populateSecurityInfo(userData);
            }

        } catch (err) {
            window.handleSupabaseError(err, 'Load Profile');
        }
    }

    // --- Security Functions ---
    async function populateSecurityInfo(userData) {
        const lastLoginEl = document.getElementById('lastLoginTime');
        const sessionEl = document.getElementById('activeSessionInfo');

        if (lastLoginEl) {
            const date = userData.created_at || userData.add_time ? new Date(userData.created_at || userData.add_time) : new Date();
            lastLoginEl.textContent = date.toLocaleString('en-IN', { dateStyle: 'medium', timeStyle: 'short' });
        }

        if (sessionEl) {
            const ua = navigator.userAgent;
            let browser = "Unknown Browser";
            if (ua.includes("Chrome")) browser = "Chrome";
            else if (ua.includes("Firefox")) browser = "Firefox";
            else if (ua.includes("Safari") && !ua.includes("Chrome")) browser = "Safari";
            else if (ua.includes("Edge")) browser = "Edge";

            let platform = "Unknown OS";
            if (ua.includes("Win")) platform = "Windows PC";
            else if (ua.includes("Mac")) platform = "Mac OS";
            else if (ua.includes("Linux")) platform = "Linux";
            else if (ua.includes("Android")) platform = "Android";
            else if (ua.includes("iPhone")) platform = "iPhone";

            sessionEl.textContent = `${platform} (${browser})`;
        }
    }

    window.changePassword = async function () {
        const currentPwd = document.getElementById('currentPwd').value;
        const newPwd = document.getElementById('newPwd').value;
        const confirmNewPwd = document.getElementById('confirmNewPwd').value;

        if (!currentPwd || !newPwd || !confirmNewPwd) {
            alert("Please fill all password fields.");
            return;
        }

        if (newPwd !== confirmNewPwd) {
            alert("New passwords do not match.");
            return;
        }

        try {
            const userId = currentUser.u_id || currentUser.id;
            const { data: userData, error: fetchErr } = await window.supabaseClient
                .from('user')
                .select('password, password_hash')
                .eq('u_id', userId)
                .single();

            if (fetchErr || !userData) throw new Error("Failed to verify current password.");

            const dbPwd = userData.password || userData.password_hash;
            const hashedInput = await Auth.hashPassword(currentPwd);

            if (dbPwd !== hashedInput) {
                alert("Incorrect current password.");
                return;
            }

            const newHashed = await Auth.hashPassword(newPwd);
            const { error: updateErr } = await window.supabaseClient
                .from('user')
                .update({ password: newHashed })
                .eq('u_id', userId);

            if (updateErr) throw updateErr;

            alert("Password updated successfully!");
            bootstrap.Modal.getInstance(document.getElementById('changePasswordModal')).hide();
            document.getElementById('currentPwd').value = '';
            document.getElementById('newPwd').value = '';
            document.getElementById('confirmNewPwd').value = '';

        } catch (err) {
            window.handleSupabaseError(err, 'Change Password');
            alert("Failed to update password: " + err.message);
        }
    }

    window.updateMobileNumber = async function () {
        const newMobile = document.getElementById('newMobile').value;
        if (!newMobile) {
            alert("Please enter a new mobile number.");
            return;
        }

        try {
            const userId = currentUser.u_id || currentUser.id;
            // Check which field exists
            const field = dbColumns.find(c => c.toLowerCase() === 'phoneno' || c.toLowerCase() === 'phone_no') || 'phone_no';

            const { error: updateErr } = await window.supabaseClient
                .from('user')
                .update({ [field]: newMobile })
                .eq('u_id', userId);

            if (updateErr) throw updateErr;

            alert("Mobile number updated successfully!");
            bootstrap.Modal.getInstance(document.getElementById('changeMobileModal')).hide();
            loadUserProfile(userId);

        } catch (err) {
            window.handleSupabaseError(err, 'Update Mobile');
            alert("Failed to update mobile number: " + err.message);
        }
    }

    function setVal(id, val) {
        const el = document.getElementById(id);
        if (el && val !== undefined && val !== null) {
            if (el.tagName === 'INPUT' || el.tagName === 'SELECT' || el.tagName === 'TEXTAREA') {
                el.value = val;
            } else {
                el.innerText = val;
            }
        }
    }

    // --- Notifications Logic ---
    async function fetchNotifications(userId) {
        const list = document.getElementById('notificationsList');
        if (!list) return;

        const mockNotifs = [
            { title: "Booking Confirmed", desc: "Your trip to Manali is confirmed for Feb 15.", time: "2 hours ago", icon: "fa-check-circle", color: "text-success" },
            { title: "Profile Updated", desc: "Your security settings were recently updated.", time: "1 day ago", icon: "fa-user-shield", color: "text-primary" },
            { title: "Payment Successful", desc: "Invoice #INV-9022 has been generated.", time: "Yesterday", icon: "fa-file-invoice-dollar", color: "text-info" }
        ];

        let html = '';
        mockNotifs.forEach(n => {
            html += `
                <div class="d-flex gap-3 p-3 border-bottom animate-fade-in hover-bg-light rounded-3 mb-2">
                    <div class="${n.color} fs-4"><i class="fas ${n.icon}"></i></div>
                    <div class="flex-grow-1">
                        <div class="d-flex justify-content-between">
                            <h6 class="mb-1 fw-bold">${n.title}</h6>
                            <small class="text-muted">${n.time}</small>
                        </div>
                        <p class="mb-0 small text-muted">${n.desc}</p>
                    </div>
                </div>
            `;
        });
        if (list) list.innerHTML = html;
    }

    // --- Document Handlers ---
    window.viewDocument = function (fileName) {
        alert("Opening document: " + fileName + "\n(This is a preview function)");
        console.log("Viewing:", fileName);
    }

    window.triggerUpload = function () {
        document.getElementById('docUploadInput').click();
    }

    window.handleFileUpload = function (input) {
        if (input.files && input.files[0]) {
            const file = input.files[0];
            const reader = new FileReader();
            const uploadBtn = input.closest('.document-card');
            if (!uploadBtn) return;
            const originalHTML = uploadBtn.innerHTML;

            uploadBtn.innerHTML = `
                <div class="spinner-border spinner-border-sm text-primary mb-2" role="status"></div><br>
                <small class="text-primary">Uploading...</small>
            `;

            setTimeout(() => {
                alert("File '" + file.name + "' uploaded successfully!");
                uploadBtn.innerHTML = originalHTML;
            }, 1500);
        }
    }

    // --- Save Logic ---
    window.saveProfileChanges = async function () {
        if (!currentUser) {
            alert("Please login to save changes.");
            return;
        }

        const saveBtn = document.querySelector('button[onclick="saveProfileChanges()"]');
        const originalText = saveBtn ? saveBtn.innerHTML : "Save Changes";
        if (saveBtn) {
            saveBtn.disabled = true;
            saveBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i> Saving...';
        }

        try {
            const getV = (id) => {
                const el = document.getElementById(id);
                return el ? el.value : '';
            };

            const userId = currentUser.u_id || currentUser.id;

            // Mapping target updates (keys are lowercase variants commonly found in DB)
            const draftUpdates = {
                fullname: getV('p-fullname'),
                full_name: getV('p-fullname'), // Explicitly map full_name
                fullName: getV('p-fullname'), // Fallback for camelCase
                email: getV('p-email'), // REQUIRED for not-null constraint
                phoneno: getV('p-mobile'),
                phoneNo: getV('p-mobile'),
                phone_no: getV('p-mobile'),
                gender: getV('p-gender'),
                dob: getV('p-dob'),
                date_of_birth: getV('p-dob'), // Standard snake_case
                address: getV('p-perm-addr'),
                permanent_address: getV('p-perm-addr'), // Alternate
                city: getV('p-city'),
                state: getV('p-state'),
                aadhaar_number: getV('p-aadhar'),
                aadhaar: getV('p-aadhar'), // Alternate
                aadhar: getV('p-aadhar'),
                pan_number: getV('p-pan'),
                pan_card: getV('p-pan'), // Alternate
                pan: getV('p-pan'),
                passport_number: getV('p-passport'),
                passport: getV('p-passport'),
                passport_expiry: getV('p-pass-expiry') || null,
                passport_expiry_date: getV('p-pass-expiry') || null, // Alternate
                age: getV('p-age'), // Save calculated age
            };

            // Smart Filter: Only include columns that actually exist in the DB AND have changed
            const finalUpdates = { u_id: userId };
            let hasChanges = false;

            // If dbColumns is empty, we'll try to fetch them once
            if (dbColumns.length === 0) {
                const { data: colsRes } = await window.supabaseClient.from('user').select('*').limit(1).maybeSingle();
                if (colsRes) dbColumns = Object.keys(colsRes);
            }

            if (dbColumns.length > 0) {
                dbColumns.forEach(childCol => {
                    const colLower = childCol.toLowerCase();
                    // Check if we have a value for this column (case-insensitive check)
                    const key = Object.keys(draftUpdates).find(k => k.toLowerCase() === colLower);

                    const newVal = key ? draftUpdates[key] : undefined;
                    const oldVal = originalData[childCol];

                    // ALWAYS include NOT NULL required fields to satisfy constraints
                    const isRequiredField = ['email', 'full_name', 'fullname', 'password', 'role', 'usertype'].includes(colLower);

                    if (isRequiredField) {
                        // For required fields:
                        // 1. Use new value if provided in form
                        // 2. Use old value if available in originalData
                        // 3. SPECIAL HANDLE: Password if missing (e.g., from local storage)
                        let valToUse = newVal || oldVal;

                        if (!valToUse) {
                            if (colLower === 'password') {
                                const local = JSON.parse(localStorage.getItem('tripzaa_current_user') || '{}');
                                valToUse = local.password || 'Tripzaa@123';
                            } else if (colLower === 'role' || colLower === 'usertype') {
                                valToUse = 'user';
                            } else {
                                valToUse = '';
                            }
                        }

                        finalUpdates[childCol] = valToUse;
                        return;
                    }

                    // For non-required fields, only add to finalUpdates if it's different
                    if (key) {
                        // Handle null/undefined vs empty string consistency
                        const normalizedNew = (newVal === null || newVal === undefined) ? '' : String(newVal).trim();
                        const normalizedOld = (oldVal === null || oldVal === undefined) ? '' : String(oldVal).trim();

                        if (normalizedNew !== normalizedOld) {
                            finalUpdates[childCol] = newVal;
                            hasChanges = true;
                        }
                    }
                });
            } else {
                // Fallback: If we still can't get columns, try basic ones if they changed
                // Always include full_name and email to satisfy NOT NULL constraints
                finalUpdates.full_name = draftUpdates.fullName || originalData.fullName || originalData.full_name || '';
                finalUpdates.email = draftUpdates.email || originalData.email || '';

                // CRITICAL: Include Password & UserType for new profile creation (INSERT)
                const local = JSON.parse(localStorage.getItem('tripzaa_current_user') || '{}');
                finalUpdates.password = local.password || 'Tripzaa@123';
                finalUpdates.usertype = 'user';

                if (String(draftUpdates.fullName).trim() !== String(originalData.fullName || originalData.full_name || '').trim()) {
                    hasChanges = true;
                }
                if (String(draftUpdates.phoneNo).trim() !== String(originalData.phoneNo || '').trim()) {
                    finalUpdates.phoneNo = draftUpdates.phoneNo;
                    hasChanges = true;
                }
            }

            if (!hasChanges) {
                alert("No changes detected.");
                return;
            }

            console.log("Saving changes detected:", finalUpdates);

            const { error } = await window.supabaseClient
                .from('user')
                .upsert([finalUpdates], { onConflict: 'u_id' });

            if (error) throw error;

            alert("Profile Updated Successfully!");
            // Update originalData so further changes can be detected
            Object.assign(originalData, finalUpdates);
            loadUserProfile(userId);

        } catch (err) {
            window.handleSupabaseError(err, 'Save Profile');
            alert("Failed to save changes: " + (err.message || "Unknown error"));
        } finally {
            if (saveBtn) {
                saveBtn.disabled = false;
                saveBtn.innerHTML = originalText;
            }
        }
    }

    // --- Initialization & Event Listeners ---
    function initProfileListeners() {
        const dobInput = document.getElementById('p-dob');
        const ageInput = document.getElementById('p-age');

        if (dobInput && ageInput) {
            dobInput.addEventListener('change', () => {
                const dobVal = dobInput.value;
                if (dobVal) {
                    ageInput.value = calculateAge(dobVal);
                }
            });
        }
    }

    // Init
    initProfileListeners();
    checkAuthAndLoadProfile();
});


