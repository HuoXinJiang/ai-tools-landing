"""
AI Tools Landing Page - Affiliate Link Configurator
Automatically updates affiliate links in the landing page.
"""

import re
from pathlib import Path

# Affiliate links configuration
# Replace these with your actual affiliate links
AFFILIATE_LINKS = {
    "[AFFILIATE_LINK_JASPER]": "https://jasper.ai/?ref=YOUR_LINK",
    "[AFFILIATE_LINK_COPY]": "https://www.copy.ai/?ref=YOUR_LINK",
    "[AFFILIATE_LINK_MIDJOURNEY]": "https://www.midjourney.com",
    "[AFFILIATE_LINK_LEONARDO]": "https://leonardo.ai",
    "[AFFILIATE_LINK_NOTION]": "https://www.notion.so/product/ai",
    "[AFFILIATE_LINK_GAMMA]": "https://www.gamma.app",
    "[AFFILIATE_LINK_COPILOT]": "https://github.com/features/copilot",
    "[AFFILIATE_LINK_CURSOR]": "https://www.cursor.com",
    "[AFFILIATE_LINK_OTTER]": "https://otter.ai",
    "[AFFILIATE_LINK_ELEVEN]": "https://elevenlabs.io",
}

def update_affiliate_links(file_path: Path) -> None:
    """Replace placeholder affiliate links with actual links."""
    
    with open(file_path, "r", encoding="utf-8") as f:
        content = f.read()
    
    replacements_made = 0
    for placeholder, link in AFFILIATE_LINKS.items():
        if placeholder in content:
            content = content.replace(placeholder, link)
            replacements_made += 1
            print(f"✓ Replaced: {placeholder}")
    
    with open(file_path, "w", encoding="utf-8") as f:
        f.write(content)
    
    print(f"\n📝 Total replacements: {replacements_made}")

def validate_links(file_path: Path) -> list:
    """Check for any remaining placeholders."""
    
    with open(file_path, "r", encoding="utf-8") as f:
        content = f.read()
    
    # Find all placeholder patterns
    pattern = r'\[AFFILIATE_LINK_\w+\]'
    remaining = re.findall(pattern, content)
    
    return remaining

def main():
    landing_page = Path("/Users/algea/workspace/ai-tools-landing/index.html")
    
    print("🔧 Configuring affiliate links...")
    print(f"📄 File: {landing_page}")
    print()
    
    # Update affiliate links
    update_affiliate_links(landing_page)
    
    # Validate
    print("\n🔍 Validating...")
    remaining = validate_links(landing_page)
    
    if remaining:
        print(f"⚠️  Remaining placeholders: {remaining}")
    else:
        print("✅ All affiliate links configured!")
    
    print("\n💡 Next steps:")
    print("1. Add your REAL affiliate links to AFFILIATE_LINKS dict")
    print("2. Run this script again")
    print("3. Deploy to GitHub Pages")

if __name__ == "__main__":
    main()
