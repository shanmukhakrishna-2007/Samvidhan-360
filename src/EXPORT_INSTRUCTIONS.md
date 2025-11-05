# Samvidhan 360 - Export Instructions for VS Code

## Prerequisites

Before you begin, make sure you have the following installed on your Mac:

1. **Node.js** (v18 or higher) - Download from https://nodejs.org/
2. **VS Code** - Download from https://code.visualstudio.com/
3. **Git** (optional but recommended)

## Setup Instructions

### Step 1: Create Project Directory

Open Terminal on your Mac and run:

```bash
mkdir samvidhan-360
cd samvidhan-360
```

### Step 2: Copy All Files

Copy all the files from this Figma Make project to your `samvidhan-360` folder. The structure should look like this:

```
samvidhan-360/
├── public/
├── src/
│   ├── App.tsx
│   ├── main.tsx
│   ├── components/
│   ├── contexts/
│   ├── utils/
│   └── styles/
├── index.html
├── package.json
├── vite.config.ts
├── tsconfig.json
├── tsconfig.node.json
├── tailwind.config.js
├── postcss.config.js
└── .env.example
```

### Step 3: Install Dependencies

In Terminal, while in the `samvidhan-360` folder, run:

```bash
npm install
```

This will install all required packages (may take 2-5 minutes).

### Step 4: Setup Supabase

1. **Create a Supabase Project:**
   - Go to https://supabase.com
   - Sign up / Sign in
   - Create a new project
   - Wait for the project to finish setting up

2. **Get Your Supabase Credentials:**
   - In your Supabase project dashboard, go to **Settings** → **API**
   - Copy the **Project URL** (looks like: `https://xxxxx.supabase.co`)
   - Copy the **anon/public key**

3. **Configure Environment Variables:**
   - Copy `.env.example` to `.env.local`:
     ```bash
     cp .env.example .env.local
     ```
   - Open `.env.local` and add your Supabase credentials:
     ```
     VITE_SUPABASE_URL=https://your-project-id.supabase.co
     VITE_SUPABASE_ANON_KEY=your-anon-key-here
     VITE_SUPABASE_PROJECT_ID=your-project-id
     ```

4. **Setup Database Tables:**
   - In Supabase Dashboard, go to **SQL Editor**
   - Copy and run the SQL from `database-setup.sql` (provided separately)

5. **Deploy Edge Functions:**
   - Install Supabase CLI: `npm install -g supabase`
   - Login: `supabase login`
   - Link project: `supabase link --project-ref your-project-id`
   - Deploy functions: `supabase functions deploy make-server-9ea2f3eb`

### Step 5: Run the Development Server

```bash
npm run dev
```

The app will open at `http://localhost:5173`

### Step 6: Build for Production

When you're ready to deploy:

```bash
npm run build
```

This creates an optimized production build in the `dist/` folder.

## Deployment Options

### Option 1: Vercel (Recommended)
1. Install Vercel CLI: `npm install -g vercel`
2. Run: `vercel`
3. Follow the prompts
4. Add environment variables in Vercel dashboard

### Option 2: Netlify
1. Install Netlify CLI: `npm install -g netlify-cli`
2. Run: `netlify deploy`
3. Follow the prompts

### Option 3: Other Platforms
You can deploy to any static hosting service (GitHub Pages, Cloudflare Pages, etc.)

## Troubleshooting

### Issue: Module not found errors
**Solution:** Make sure all dependencies are installed:
```bash
rm -rf node_modules package-lock.json
npm install
```

### Issue: Supabase connection errors
**Solution:** 
- Double-check your `.env.local` file has the correct credentials
- Ensure the database tables are created
- Check that Edge Functions are deployed

### Issue: Build errors
**Solution:**
- Check Node.js version: `node --version` (should be v18+)
- Clear cache: `rm -rf node_modules/.vite`
- Rebuild: `npm run build`

### Issue: TypeScript errors
**Solution:** Update imports to use proper paths:
- Change `'./components/...'` to `'@/components/...'` if using path aliases
- Ensure all files have proper `.tsx` extension

## Important Notes

1. **Never commit `.env.local`** - It contains sensitive credentials
2. **The Edge Functions** need to be deployed to Supabase separately
3. **Database migrations** should be run before first use
4. **CORS settings** in Supabase should allow your domain
5. **RLS Policies** need to be configured for security

## Next Steps

After successful setup:

1. Test authentication (sign up/sign in)
2. Verify all tabs work correctly
3. Test quiz functionality
4. Check discussion forum
5. Test chat bot
6. Verify admin dashboard (for admin users)

## Getting Help

If you encounter issues:
- Check the browser console for errors
- Check Supabase logs in the dashboard
- Ensure all environment variables are set correctly
- Verify database tables exist

## File Structure Explanation

- **`src/App.tsx`**: Main application component
- **`src/components/`**: All React components
- **`src/contexts/`**: React Context providers (Auth, etc.)
- **`src/utils/`**: Utility functions and Supabase client
- **`src/styles/`**: Global CSS and Tailwind config
- **`public/`**: Static assets
- **Configuration files**: Build and tooling setup

---

**Project:** Samvidhan 360  
**Framework:** React + Vite + TypeScript  
**Styling:** Tailwind CSS v4  
**Backend:** Supabase  
**UI Components:** shadcn/ui + Radix UI  
