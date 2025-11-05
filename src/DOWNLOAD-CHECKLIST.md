# 📥 Download Checklist - Easy Export Guide

## How to Download Files from Figma Make

Since you're currently in Figma Make, here's how to download each file to your Mac.

## 🎯 Quick Method

The easiest way is to **copy the code** from each file in Figma Make and paste it into new files on your Mac.

## 📂 Step-by-Step Download Process

### 1️⃣ First, Run the Helper Script

1. Copy the content of `export-helper.sh`
2. On your Mac, open Terminal
3. Create the script:
   ```bash
   cd ~/Desktop
   nano export-helper.sh
   # Paste the content
   # Press Ctrl+X, then Y, then Enter to save
   ```
4. Make it executable and run:
   ```bash
   chmod +x export-helper.sh
   ./export-helper.sh
   ```
5. Follow the prompts to create your project directory

### 2️⃣ Download Files One by One

For each file below, **right-click** on it in Figma Make and select "Download" or "Copy Content":

## ✅ Root Configuration Files

Download and save these to your project root (`samvidhan-360/`):

| File Name | Status | Notes |
|-----------|--------|-------|
| `package.json` | ☐ | Copy as-is |
| `vite.config.ts` | ☐ | Copy as-is |
| `tsconfig.json` | ☐ | Copy as-is |
| `tsconfig.node.json` | ☐ | Copy as-is |
| `tailwind.config.js` | ☐ | Copy as-is |
| `postcss.config.js` | ☐ | Copy as-is |
| `index.html` | ☐ | Copy as-is |
| `.env.example` | ☐ | Copy as-is |
| `.gitignore` | ☐ | Copy as-is |
| `README.md` | ☐ | Copy as-is |
| `database-setup.sql` | ☐ | Copy as-is |

## ✅ Documentation Files

| File Name | Status | Notes |
|-----------|--------|-------|
| `EXPORT_INSTRUCTIONS.md` | ☐ | Optional but helpful |
| `FILE-EXPORT-GUIDE.md` | ☐ | Optional but helpful |
| `EDGE-FUNCTIONS-GUIDE.md` | ☐ | Optional but helpful |
| `COMPLETE-EXPORT-PACKAGE.md` | ☐ | Optional but helpful |

## ✅ Source Files - Main

Download to `samvidhan-360/src/`:

| File Name | Status | Notes |
|-----------|--------|-------|
| `main.tsx` | ☐ | Rename from `src-main.tsx` |
| `App.tsx` | ☐ | Copy as-is |

## ✅ Components

Download to `samvidhan-360/src/components/`:

| File Name | Status |
|-----------|--------|
| `AdminDashboard.tsx` | ☐ |
| `AuthModal.tsx` | ☐ |
| `CitizensDuties.tsx` | ☐ |
| `ConstitutionFramework.tsx` | ☐ |
| `ConstitutionLibrary.tsx` | ☐ |
| `DiscussionForum.tsx` | ☐ |
| `FundamentalRights.tsx` | ☐ |
| `InteractiveQuiz.tsx` | ☐ |
| `Logo.tsx` | ☐ |
| `NitiChatBot.tsx` | ☐ |
| `UserRoles.tsx` | ☐ |

## ✅ UI Components

Download ALL files from `components/ui/` to `samvidhan-360/src/components/ui/`:

### Essential UI Components (Must Have)

| File Name | Status | File Name | Status |
|-----------|--------|-----------|--------|
| `button.tsx` | ☐ | `card.tsx` | ☐ |
| `input.tsx` | ☐ | `label.tsx` | ☐ |
| `dialog.tsx` | ☐ | `tabs.tsx` | ☐ |
| `badge.tsx` | ☐ | `avatar.tsx` | ☐ |
| `progress.tsx` | ☐ | `separator.tsx` | ☐ |
| `scroll-area.tsx` | ☐ | `select.tsx` | ☐ |
| `checkbox.tsx` | ☐ | `switch.tsx` | ☐ |
| `textarea.tsx` | ☐ | `form.tsx` | ☐ |

### Additional UI Components

| File Name | Status | File Name | Status |
|-----------|--------|-----------|--------|
| `accordion.tsx` | ☐ | `alert-dialog.tsx` | ☐ |
| `alert.tsx` | ☐ | `aspect-ratio.tsx` | ☐ |
| `breadcrumb.tsx` | ☐ | `calendar.tsx` | ☐ |
| `carousel.tsx` | ☐ | `chart.tsx` | ☐ |
| `collapsible.tsx` | ☐ | `command.tsx` | ☐ |
| `context-menu.tsx` | ☐ | `drawer.tsx` | ☐ |
| `dropdown-menu.tsx` | ☐ | `hover-card.tsx` | ☐ |
| `input-otp.tsx` | ☐ | `menubar.tsx` | ☐ |
| `navigation-menu.tsx` | ☐ | `pagination.tsx` | ☐ |
| `popover.tsx` | ☐ | `radio-group.tsx` | ☐ |
| `resizable.tsx` | ☐ | `sheet.tsx` | ☐ |
| `sidebar.tsx` | ☐ | `skeleton.tsx` | ☐ |
| `slider.tsx` | ☐ | `sonner.tsx` | ☐ |
| `table.tsx` | ☐ | `toggle-group.tsx` | ☐ |
| `toggle.tsx` | ☐ | `tooltip.tsx` | ☐ |
| `use-mobile.ts` | ☐ | `utils.ts` | ☐ |

## ✅ Contexts

Download to `samvidhan-360/src/contexts/`:

| File Name | Status |
|-----------|--------|
| `AuthContext.tsx` | ☐ |

## ✅ Utils

Download to `samvidhan-360/src/utils/supabase/`:

| File Name | Status | Notes |
|-----------|--------|-------|
| `client.ts` | ☐ | Use `src-utils-supabase-client-vscode.ts` |
| `info.tsx` | ☐ | Create manually (see below) |

**Create `info.tsx` manually:**
```typescript
export const projectId = import.meta.env.VITE_SUPABASE_PROJECT_ID || ''
export const publicAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY || ''
```

## ✅ Styles

Download to `samvidhan-360/src/styles/`:

| File Name | Status |
|-----------|--------|
| `globals.css` | ☐ |

## ✅ Edge Functions

Download to `samvidhan-360/supabase/functions/make-server-9ea2f3eb/`:

| File Name | Status | Notes |
|-----------|--------|-------|
| `index.ts` | ☐ | From `supabase/functions/server/index.tsx` |
| `kv_store.tsx` | ☐ | From `supabase/functions/server/kv_store.tsx` |

## 🔧 Alternative: Bulk Copy Method

If you have access to the file system in Figma Make:

### On Mac Terminal:

```bash
# Navigate to your desktop
cd ~/Desktop

# Create the project
mkdir samvidhan-360
cd samvidhan-360

# Create all directories
mkdir -p src/components/ui src/contexts src/utils/supabase src/styles supabase/functions/make-server-9ea2f3eb public
```

Then copy all files according to the checklist above.

## ✅ Verification After Download

Once all files are downloaded, verify:

```bash
cd ~/Desktop/samvidhan-360

# Check structure
ls -R

# Should see:
# - Root config files
# - src/ directory with subdirectories
# - All components in src/components/
# - All UI components in src/components/ui/
# - supabase/functions/ directory
```

## 🚀 After All Files Are Downloaded

1. **Install dependencies:**
   ```bash
   cd ~/Desktop/samvidhan-360
   npm install
   ```

2. **Setup Supabase:**
   - Create project at https://supabase.com
   - Run `database-setup.sql`
   - Deploy Edge Functions
   - Configure `.env.local`

3. **Start dev server:**
   ```bash
   npm run dev
   ```

## 📝 Pro Tips

### For Faster Copying:

1. **Use VS Code on your Mac:**
   - Open VS Code
   - Create new files with exact names
   - Copy content from Figma Make
   - Paste into VS Code
   - Save

2. **Use Terminal:**
   - For each file: `nano filename.tsx`
   - Paste content
   - Save with Ctrl+X, Y, Enter

3. **Use a text editor:**
   - TextEdit, Sublime Text, or any editor
   - Create files with exact names
   - Save in correct directories

## ⚠️ Common Mistakes to Avoid

- ❌ Wrong file extensions (.ts vs .tsx)
- ❌ Wrong directory structure
- ❌ Forgetting to rename special files
- ❌ Missing the `info.tsx` file
- ❌ Not copying ALL UI components
- ❌ Forgetting Edge Functions

## ✅ Final Checklist

Before running `npm install`:

- [ ] All root config files present
- [ ] `src/main.tsx` exists (renamed)
- [ ] All 11 main components in `src/components/`
- [ ] All 45+ UI components in `src/components/ui/`
- [ ] `AuthContext.tsx` in `src/contexts/`
- [ ] Both Supabase utils files present
- [ ] `globals.css` in `src/styles/`
- [ ] Both Edge Function files present
- [ ] `.env.example` copied (not .env.local)

## 🎉 You're Ready!

Once all files are downloaded and in the right places:

```bash
npm install
cp .env.example .env.local
# Add your Supabase credentials to .env.local
npm run dev
```

---

**Need help?** Check:
- `COMPLETE-EXPORT-PACKAGE.md` for overview
- `FILE-EXPORT-GUIDE.md` for detailed file list
- `EXPORT_INSTRUCTIONS.md` for setup steps
