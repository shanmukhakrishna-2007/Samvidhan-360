# 📦 File Export Guide for VS Code

## Complete File Checklist

Below is the complete list of files you need to copy from this Figma Make project to your Mac. Follow this checklist to ensure you don't miss anything.

## 📋 Configuration Files (Root Directory)

Copy these files to the root of your `samvidhan-360` folder:

- [ ] `package.json` - Project dependencies and scripts
- [ ] `vite.config.ts` - Vite bundler configuration
- [ ] `tsconfig.json` - TypeScript configuration
- [ ] `tsconfig.node.json` - TypeScript config for Node
- [ ] `tailwind.config.js` - Tailwind CSS configuration
- [ ] `postcss.config.js` - PostCSS configuration
- [ ] `index.html` - HTML entry point
- [ ] `.env.example` - Environment variable template
- [ ] `.gitignore` - Git ignore rules
- [ ] `README.md` - Project documentation
- [ ] `database-setup.sql` - Database schema SQL
- [ ] `EXPORT_INSTRUCTIONS.md` - Setup instructions
- [ ] `FILE-EXPORT-GUIDE.md` - This file

## 📂 Source Files (`src/` directory)

### Main Files
- [ ] `src/main.tsx` - Application entry point (use the file named `src-main.tsx`)
- [ ] `src/App.tsx` - Main application component

### Components (`src/components/`)
- [ ] `src/components/AdminDashboard.tsx`
- [ ] `src/components/AuthModal.tsx`
- [ ] `src/components/CitizensDuties.tsx`
- [ ] `src/components/ConstitutionFramework.tsx`
- [ ] `src/components/ConstitutionLibrary.tsx`
- [ ] `src/components/DiscussionForum.tsx`
- [ ] `src/components/FundamentalRights.tsx`
- [ ] `src/components/InteractiveQuiz.tsx`
- [ ] `src/components/Logo.tsx`
- [ ] `src/components/NitiChatBot.tsx`
- [ ] `src/components/UserRoles.tsx`

### UI Components (`src/components/ui/`)
Copy ALL files from the `components/ui/` directory:
- [ ] `src/components/ui/accordion.tsx`
- [ ] `src/components/ui/alert-dialog.tsx`
- [ ] `src/components/ui/alert.tsx`
- [ ] `src/components/ui/aspect-ratio.tsx`
- [ ] `src/components/ui/avatar.tsx`
- [ ] `src/components/ui/badge.tsx`
- [ ] `src/components/ui/breadcrumb.tsx`
- [ ] `src/components/ui/button.tsx`
- [ ] `src/components/ui/calendar.tsx`
- [ ] `src/components/ui/card.tsx`
- [ ] `src/components/ui/carousel.tsx`
- [ ] `src/components/ui/chart.tsx`
- [ ] `src/components/ui/checkbox.tsx`
- [ ] `src/components/ui/collapsible.tsx`
- [ ] `src/components/ui/command.tsx`
- [ ] `src/components/ui/context-menu.tsx`
- [ ] `src/components/ui/dialog.tsx`
- [ ] `src/components/ui/drawer.tsx`
- [ ] `src/components/ui/dropdown-menu.tsx`
- [ ] `src/components/ui/form.tsx`
- [ ] `src/components/ui/hover-card.tsx`
- [ ] `src/components/ui/input-otp.tsx`
- [ ] `src/components/ui/input.tsx`
- [ ] `src/components/ui/label.tsx`
- [ ] `src/components/ui/menubar.tsx`
- [ ] `src/components/ui/navigation-menu.tsx`
- [ ] `src/components/ui/pagination.tsx`
- [ ] `src/components/ui/popover.tsx`
- [ ] `src/components/ui/progress.tsx`
- [ ] `src/components/ui/radio-group.tsx`
- [ ] `src/components/ui/resizable.tsx`
- [ ] `src/components/ui/scroll-area.tsx`
- [ ] `src/components/ui/select.tsx`
- [ ] `src/components/ui/separator.tsx`
- [ ] `src/components/ui/sheet.tsx`
- [ ] `src/components/ui/sidebar.tsx`
- [ ] `src/components/ui/skeleton.tsx`
- [ ] `src/components/ui/slider.tsx`
- [ ] `src/components/ui/sonner.tsx`
- [ ] `src/components/ui/switch.tsx`
- [ ] `src/components/ui/table.tsx`
- [ ] `src/components/ui/tabs.tsx`
- [ ] `src/components/ui/textarea.tsx`
- [ ] `src/components/ui/toggle-group.tsx`
- [ ] `src/components/ui/toggle.tsx`
- [ ] `src/components/ui/tooltip.tsx`
- [ ] `src/components/ui/use-mobile.ts`
- [ ] `src/components/ui/utils.ts`

### Contexts (`src/contexts/`)
- [ ] `src/contexts/AuthContext.tsx`

### Utilities (`src/utils/`)
- [ ] `src/utils/supabase/client.ts` - **IMPORTANT:** Replace with `src-utils-supabase-client-vscode.ts`
- [ ] Create `src/utils/supabase/info.tsx` - See note below

### Styles (`src/styles/`)
- [ ] `src/styles/globals.css`

## 🔧 Special File Instructions

### 1. Main Entry Point
The file `src-main.tsx` should be renamed to `src/main.tsx` when you copy it.

### 2. Supabase Client
The file `src-utils-supabase-client-vscode.ts` should be renamed to `src/utils/supabase/client.ts`. This version uses environment variables instead of hardcoded values.

### 3. Supabase Info File
You need to create `src/utils/supabase/info.tsx` with the following content:

```typescript
// This file is for backward compatibility
// The actual values are now in environment variables
export const projectId = import.meta.env.VITE_SUPABASE_PROJECT_ID || ''
export const publicAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY || ''
```

## 📝 Step-by-Step Copy Process

### For Mac Users:

1. **Create the project folder:**
   ```bash
   mkdir ~/Desktop/samvidhan-360
   cd ~/Desktop/samvidhan-360
   ```

2. **Create directory structure:**
   ```bash
   mkdir -p src/components/ui
   mkdir -p src/contexts
   mkdir -p src/utils/supabase
   mkdir -p src/styles
   mkdir -p public
   ```

3. **Copy files from Figma Make:**
   - Download each file from this checklist
   - Place them in the corresponding directory
   - Pay attention to the special files noted above

4. **Verify structure:**
   ```bash
   ls -R
   ```
   Should match the structure shown in README.md

## ✅ Verification Checklist

After copying all files, verify:

- [ ] All configuration files are in the root directory
- [ ] `src/main.tsx` exists (renamed from `src-main.tsx`)
- [ ] All components are in `src/components/`
- [ ] All UI components are in `src/components/ui/`
- [ ] Contexts are in `src/contexts/`
- [ ] Supabase client uses environment variables
- [ ] `src/utils/supabase/info.tsx` is created
- [ ] `src/styles/globals.css` exists
- [ ] `.env.example` is copied (don't copy `.env.local` if it exists)

## 🚀 After Copying Files

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Setup environment:**
   ```bash
   cp .env.example .env.local
   # Edit .env.local with your Supabase credentials
   ```

3. **Run development server:**
   ```bash
   npm run dev
   ```

## 📦 Alternative: Automated Export

If you prefer, you can use this script to help organize files:

```bash
#!/bin/bash
# save as: organize-files.sh

echo "Organizing Samvidhan 360 files..."

# Create directories
mkdir -p src/components/ui
mkdir -p src/contexts
mkdir -p src/utils/supabase
mkdir -p src/styles
mkdir -p public

# Rename special files
if [ -f "src-main.tsx" ]; then
  mv src-main.tsx src/main.tsx
  echo "✓ Renamed src-main.tsx to src/main.tsx"
fi

if [ -f "src-utils-supabase-client-vscode.ts" ]; then
  mv src-utils-supabase-client-vscode.ts src/utils/supabase/client.ts
  echo "✓ Created src/utils/supabase/client.ts"
fi

echo "✓ Directory structure created"
echo "Now copy all files according to the checklist above"
```

## 🆘 Need Help?

If you encounter issues:

1. **Check the file structure** matches exactly
2. **Verify all imports** use correct paths
3. **Ensure environment variables** are set
4. **Check for typos** in file names
5. **Review console errors** in VS Code terminal

## 📞 Common Issues

### Import errors
- Make sure file extensions are `.tsx` not `.ts` for React components
- Verify the `@/` path alias is configured in `vite.config.ts`

### Module not found
- Run `npm install` again
- Check `package.json` is copied correctly

### Supabase connection errors
- Verify `.env.local` exists and has correct values
- Check `src/utils/supabase/client.ts` uses environment variables

---

**Good luck with your setup! 🚀**
