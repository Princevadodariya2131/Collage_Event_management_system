using System;
using System.Security.Cryptography;

namespace Collage_Event_management_system
{
    public static class PasswordHelper
    {
        private const int SaltSize = 16;
        private const int HashSize = 32;
        private const int Iterations = 100000;

        public static string HashPassword(string password)
        {
            byte[] salt = new byte[SaltSize];

            using (RandomNumberGenerator random = RandomNumberGenerator.Create())
            {
                random.GetBytes(salt);
            }

            using (Rfc2898DeriveBytes deriveBytes =
                new Rfc2898DeriveBytes(password, salt, Iterations))
            {
                byte[] hash = deriveBytes.GetBytes(HashSize);
                return "PBKDF2$" + Convert.ToBase64String(salt) + "$" +
                    Convert.ToBase64String(hash);
            }
        }

        public static bool VerifyPassword(string enteredPassword, string savedPassword)
        {
            if (string.IsNullOrEmpty(savedPassword))
                return false;

            // Support old demo accounts that stored plain text passwords.
            if (!savedPassword.StartsWith("PBKDF2$", StringComparison.Ordinal))
                return string.Equals(enteredPassword, savedPassword, StringComparison.Ordinal);

            string[] parts = savedPassword.Split('$');
            if (parts.Length != 3)
                return false;

            try
            {
                byte[] salt = Convert.FromBase64String(parts[1]);
                byte[] savedHash = Convert.FromBase64String(parts[2]);

                using (Rfc2898DeriveBytes deriveBytes =
                    new Rfc2898DeriveBytes(enteredPassword, salt, Iterations))
                {
                    byte[] enteredHash = deriveBytes.GetBytes(savedHash.Length);
                    int difference = 0;

                    for (int i = 0; i < savedHash.Length; i++)
                        difference |= savedHash[i] ^ enteredHash[i];

                    return difference == 0;
                }
            }
            catch
            {
                return false;
            }
        }
    }
}
