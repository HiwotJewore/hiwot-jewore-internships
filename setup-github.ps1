# GitHub Repository Setup for Internship Portfolio
# Run this script to initialize and sync with GitHub

Write-Host "🚀 Setting up Internship Portfolio GitHub Repository..." -ForegroundColor Green

# Initialize Git repository
Write-Host "📁 Initializing Git repository..." -ForegroundColor Yellow
git init

# Create .gitignore file
Write-Host "📝 Creating .gitignore..." -ForegroundColor Yellow
@"
# Windows
Thumbs.db
ehthumbs.db
Desktop.ini
$RECYCLE.BIN/

# Temporary files
*.tmp
*.temp
~$*

# Logs
*.log

# Personal information (customize as needed)
**/personal-info.txt
**/credentials.txt

# Large files
*.iso
*.dmg
*.zip
*.rar

# IDE files
.vscode/
.idea/
*.swp
*.swo

# OS generated files
.DS_Store
.DS_Store?
._*
.Spotlight-V100
.Trashes
"@ | Out-File -FilePath ".gitignore" -Encoding UTF8

# Add all files
Write-Host "📦 Adding files to Git..." -ForegroundColor Yellow
git add .

# Initial commit
Write-Host "💾 Creating initial commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Hiwot Jewore Internship Portfolio

- Added Oasis Infobyte Cybersecurity Internship materials
- Task 4: Network Security Threats Research Report (Complete)
- Task 1: Nmap Network Scanning Guide (In Progress)
- Professional documentation and templates
- Organized folder structure for multiple internships"

Write-Host "✅ Local Git repository initialized!" -ForegroundColor Green
Write-Host ""
Write-Host "🔗 Next Steps:" -ForegroundColor Cyan
Write-Host "1. Create a new repository on GitHub named 'internship-portfolio'"
Write-Host "2. Run these commands to connect to GitHub:"
Write-Host ""
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/internship-portfolio.git" -ForegroundColor White
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor White
Write-Host ""
Write-Host "📚 Repository URL will be: https://github.com/YOUR_USERNAME/internship-portfolio"