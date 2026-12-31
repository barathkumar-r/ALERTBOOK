const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const USERNAME_REGEX = /^[a-zA-Z0-9_]{3,24}$/;

export function validateAuthForm(mode, { username, email, displayName, password }) {
  const errors = {};

  if (mode === 'register') {
    if (!username || !USERNAME_REGEX.test(username.trim())) {
      errors.username = '3-24 characters (letters, numbers, underscores).';
    }
    if (!displayName || displayName.trim().length < 2) {
      errors.displayName = 'Display name must be at least 2 characters.';
    }
  }

  if (!email || !EMAIL_REGEX.test(email.trim())) {
    errors.email = 'Enter a valid email address.';
  }

  if (!password || password.length < 8) {
    errors.password = 'Password must be at least 8 characters.';
  }

  return errors;
}
