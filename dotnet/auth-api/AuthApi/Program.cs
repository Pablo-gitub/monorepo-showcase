using Microsoft.OpenApi.Models;

var builder = WebApplication.CreateBuilder(args);

// CORS
const string CorsPolicy = "DevCors";
builder.Services.AddCors(options =>
{
    options.AddPolicy(CorsPolicy, p =>
        p.WithOrigins(
            "http://localhost:3000",
            "http://localhost:5173",
            "http://localhost:8080",
            "http://localhost:4200"
        )
        .AllowAnyMethod()
        .AllowAnyHeader());
});

// Swagger
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(c =>
{
    c.SwaggerDoc("v1", new OpenApiInfo { Title = "Auth API", Version = "v1" });
});

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();
app.UseCors(CorsPolicy);

// ----- Demo auth data (in-memory) -----
var users = new Dictionary<string, (string UserId, string Username, string PasswordHash)>(StringComparer.OrdinalIgnoreCase)
{
    ["paolo@example.com"] = ("u1", "paolo", Utils.Sha256("password123")),
    ["alice@example.com"] = ("u2", "alice", Utils.Sha256("verysecret")),
};

// Endpoint: POST /auth/login
app.MapPost("/auth/login", (LoginRequest req) =>
{   
    if (!Utils.IsValidEmail(req.Email)) return Results.BadRequest(new { error = "invalid_email" });
    if (string.IsNullOrWhiteSpace(req.Password) || req.Password.Trim().Length < 6)
        return Results.BadRequest(new { error = "password_too_short" });

    if (!users.TryGetValue(req.Email.Trim(), out var u))
        return Results.Json(new { error = "invalid_credentials" }, statusCode: StatusCodes.Status401Unauthorized);

    if (Utils.Sha256(req.Password) != u.PasswordHash)
        return Results.Json(new { error = "invalid_credentials" }, statusCode: StatusCodes.Status401Unauthorized);
    // In a real app, generate a JWT or similar token
    var token = $"tk_{u.Username}_{Guid.NewGuid():N}";
    return Results.Ok(new LoginResponse(u.Username, token));
})
.WithName("AuthLogin")
.Produces<LoginResponse>(StatusCodes.Status200OK)
.Produces(StatusCodes.Status400BadRequest)
.Produces(StatusCodes.Status401Unauthorized);

// Health
app.MapGet("/healthz", () => Results.Ok(new { status = "ok" }));

app.Run();
