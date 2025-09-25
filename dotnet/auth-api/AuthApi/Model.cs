using System.Security.Cryptography;
using System.Text;

public record LoginRequest(string Email, string Password);
public record LoginResponse(string Username, string Token);

public static class Utils
{
    public static string Sha256(string s)
    {
        var bytes = SHA256.HashData(Encoding.UTF8.GetBytes(s.Trim()));
        return Convert.ToHexString(bytes);
    }

    public static bool IsValidEmail(string email)
    {
        var e = email.Trim();
        var at = e.IndexOf('@');
        if (at <= 0) return false;
        var domain = e[(at + 1)..];
        return domain.Contains('.') && !domain.StartsWith('.') && !domain.EndsWith('.');
    }
}
