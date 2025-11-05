#!/bin/bash

# Samvidhan 360 - Export Helper Script for Mac
# This script helps organize your exported files

echo "=================================================="
echo "  Samvidhan 360 - Export Organization Script"
echo "=================================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get project directory
read -p "Enter the full path where you want to create the project (e.g., /Users/yourname/Desktop/samvidhan-360): " PROJECT_DIR

# Create project directory if it doesn't exist
if [ ! -d "$PROJECT_DIR" ]; then
    echo -e "${BLUE}Creating project directory...${NC}"
    mkdir -p "$PROJECT_DIR"
fi

cd "$PROJECT_DIR" || exit

echo -e "${GREEN}✓ Working in: $PROJECT_DIR${NC}"
echo ""

# Create directory structure
echo -e "${BLUE}Creating directory structure...${NC}"
mkdir -p src/components/ui
mkdir -p src/contexts
mkdir -p src/utils/supabase
mkdir -p src/styles
mkdir -p supabase/functions/make-server-9ea2f3eb
mkdir -p public

echo -e "${GREEN}✓ Directory structure created${NC}"
echo ""

# Create info.tsx file
echo -e "${BLUE}Creating src/utils/supabase/info.tsx...${NC}"
cat > src/utils/supabase/info.tsx << 'EOF'
// This file is for backward compatibility
// The actual values are now in environment variables
export const projectId = import.meta.env.VITE_SUPABASE_PROJECT_ID || ''
export const publicAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY || ''
EOF

echo -e "${GREEN}✓ Created info.tsx${NC}"
echo ""

# Display next steps
echo ""
echo "=================================================="
echo -e "${GREEN}Directory structure is ready!${NC}"
echo "=================================================="
echo ""
echo "Next steps:"
echo ""
echo "1. Copy all files according to the FILE-EXPORT-GUIDE.md checklist"
echo "   - Configuration files → Project root"
echo "   - src files → src/"
echo "   - Components → src/components/"
echo "   - UI components → src/components/ui/"
echo "   - Contexts → src/contexts/"
echo "   - Utils → src/utils/"
echo "   - Styles → src/styles/"
echo "   - Edge functions → supabase/functions/make-server-9ea2f3eb/"
echo ""
echo "2. Special files to rename when copying:"
echo "   - src-main.tsx → src/main.tsx"
echo "   - src-utils-supabase-client-vscode.ts → src/utils/supabase/client.ts"
echo ""
echo "3. After copying all files, run:"
echo "   cd $PROJECT_DIR"
echo "   npm install"
echo ""
echo "4. Setup Supabase:"
echo "   - Create a Supabase project at https://supabase.com"
echo "   - Run the SQL from database-setup.sql in SQL Editor"
echo "   - Deploy Edge Functions (see EDGE-FUNCTIONS-GUIDE.md)"
echo "   - Copy .env.example to .env.local and add your credentials"
echo ""
echo "5. Start development:"
echo "   npm run dev"
echo ""
echo "=================================================="
echo -e "${YELLOW}Project directory created at:${NC}"
echo -e "${GREEN}$PROJECT_DIR${NC}"
echo "=================================================="
echo ""
echo "For detailed instructions, see:"
echo "  - COMPLETE-EXPORT-PACKAGE.md (Overview)"
echo "  - FILE-EXPORT-GUIDE.md (File checklist)"
echo "  - EXPORT_INSTRUCTIONS.md (Setup steps)"
echo "  - EDGE-FUNCTIONS-GUIDE.md (Backend deployment)"
echo ""
