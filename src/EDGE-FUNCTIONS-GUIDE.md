# 🚀 Edge Functions Deployment Guide

## Overview

Samvidhan 360 uses Supabase Edge Functions for backend functionality. These are Deno-based serverless functions that handle:

- User authentication and registration
- Progress tracking
- Quiz submission and scoring
- Discussion forum operations
- Chat history management
- Admin dashboard statistics

## 📋 Prerequisites

Before deploying Edge Functions, ensure you have:

1. **Supabase Account** - https://supabase.com
2. **Supabase Project** created
3. **Supabase CLI** installed

## 🔧 Installing Supabase CLI

### macOS

```bash
# Using Homebrew
brew install supabase/tap/supabase

# Or using npm
npm install -g supabase
```

### Verify Installation

```bash
supabase --version
```

## 📁 Edge Functions File Structure

Your project should have this structure for Edge Functions:

```
samvidhan-360/
└── supabase/
    └── functions/
        └── make-server-9ea2f3eb/
            ├── index.ts
            └── kv_store.tsx
```

## 🚀 Deployment Steps

### 1. Login to Supabase

```bash
supabase login
```

This will open your browser to authenticate.

### 2. Link Your Project

```bash
# From your project root directory
supabase link --project-ref your-project-id
```

Replace `your-project-id` with your actual Supabase project reference ID (found in your Supabase dashboard URL).

### 3. Deploy the Edge Function

```bash
# Deploy the specific function
supabase functions deploy make-server-9ea2f3eb
```

### 4. Verify Deployment

Check in your Supabase dashboard:
1. Go to **Edge Functions** section
2. You should see `make-server-9ea2f3eb` listed
3. Click on it to see logs and details

## 🔑 Environment Variables

Edge Functions automatically have access to:

- `SUPABASE_URL` - Your project URL
- `SUPABASE_SERVICE_ROLE_KEY` - Service role key (automatically injected)

No additional configuration needed!

## 📝 Edge Function Files

### File 1: `index.ts`

This is the main Edge Function file. Copy the content from:
`/supabase/functions/server/index.tsx`

**Important**: When deploying to Supabase, rename:
- `index.tsx` → `index.ts`

### File 2: `kv_store.tsx`

This file provides the key-value storage functionality. Copy from:
`/supabase/functions/server/kv_store.tsx`

## 🧪 Testing Edge Functions

### Using cURL

Test the health endpoint:

```bash
curl https://your-project-id.supabase.co/functions/v1/make-server-9ea2f3eb/health
```

### Test Signup

```bash
curl -X POST \
  https://your-project-id.supabase.co/functions/v1/make-server-9ea2f3eb/auth/signup \
  -H 'Content-Type: application/json' \
  -H 'Authorization: Bearer YOUR_ANON_KEY' \
  -d '{
    "email": "test@example.com",
    "password": "password123",
    "name": "Test User",
    "role": "citizen"
  }'
```

## 🔍 Viewing Logs

### Real-time logs

```bash
supabase functions logs make-server-9ea2f3eb
```

### In Dashboard

1. Go to your Supabase project
2. Navigate to **Edge Functions**
3. Click on `make-server-9ea2f3eb`
4. View the **Logs** tab

## 📦 Alternative: Manual Deployment via Dashboard

If CLI doesn't work, you can deploy manually:

1. Go to your Supabase Dashboard
2. Navigate to **Edge Functions**
3. Click **Create a new function**
4. Name it: `make-server-9ea2f3eb`
5. Copy and paste the code from `index.tsx`
6. Click **Deploy**

**Note**: The manual method doesn't support the `kv_store.tsx` import. You'll need to inline that code or use the database instead.

## 🔄 Updating Edge Functions

To update after making changes:

```bash
supabase functions deploy make-server-9ea2f3eb
```

## 🛠️ Troubleshooting

### Issue: "Project not linked"

**Solution:**
```bash
supabase link --project-ref your-project-id
```

### Issue: "Permission denied"

**Solution:**
```bash
# Re-login
supabase logout
supabase login
```

### Issue: "Module not found" errors

**Solution:**
- Ensure you're using Deno-style imports (`npm:package-name`)
- Check that all imports use the correct syntax
- Verify file paths are correct

### Issue: Function timing out

**Solution:**
- Check function logs for errors
- Verify database connection
- Ensure KV store operations are completing

### Issue: CORS errors

**Solution:**
The function already includes CORS middleware. If issues persist:
- Check that your frontend URL is allowed
- Verify headers are being sent correctly

## 📊 API Endpoints

Once deployed, your Edge Function provides these endpoints:

### Authentication
- `POST /make-server-9ea2f3eb/auth/signup` - Register new user

### User Progress
- `GET /make-server-9ea2f3eb/user/progress` - Get user progress
- `POST /make-server-9ea2f3eb/user/progress` - Update progress

### Quizzes
- `POST /make-server-9ea2f3eb/quiz/submit` - Submit quiz results
- `GET /make-server-9ea2f3eb/quiz/history` - Get quiz history

### Forum
- `POST /make-server-9ea2f3eb/forum/posts` - Create new post
- `GET /make-server-9ea2f3eb/forum/posts/:category` - Get posts by category
- `POST /make-server-9ea2f3eb/forum/posts/:postId/replies` - Add reply

### Chat
- `GET /make-server-9ea2f3eb/chat/history` - Get chat history
- `POST /make-server-9ea2f3eb/chat/message` - Save chat message

### Admin (requires admin role)
- `GET /make-server-9ea2f3eb/admin/users` - Get all users
- `GET /make-server-9ea2f3eb/admin/stats` - Get platform statistics

### Health
- `GET /make-server-9ea2f3eb/health` - Health check

## 🔐 Security Considerations

1. **Row Level Security (RLS)**: Ensure RLS is enabled on all tables
2. **Authorization**: All endpoints verify user authentication
3. **Role-based Access**: Admin endpoints check for admin role
4. **Input Validation**: Add validation for user inputs
5. **Rate Limiting**: Consider implementing rate limiting

## 💾 Alternative: Using Supabase Database Instead of KV Store

If you prefer to use the database instead of the KV store:

1. All data structures are already defined in `database-setup.sql`
2. Replace KV operations with database queries
3. Update imports to use Supabase client operations

Example conversion:

```typescript
// KV Store (current)
await kv.set(`user_progress_${userId}`, progress)
const progress = await kv.get(`user_progress_${userId}`)

// Database (alternative)
const { data, error } = await supabase
  .from('user_progress')
  .upsert({ user_id: userId, ...progress })

const { data: progress } = await supabase
  .from('user_progress')
  .select('*')
  .eq('user_id', userId)
  .single()
```

## 📚 Additional Resources

- [Supabase Edge Functions Docs](https://supabase.com/docs/guides/functions)
- [Deno Documentation](https://deno.land/manual)
- [Hono Framework](https://hono.dev/)

## ✅ Deployment Checklist

- [ ] Supabase CLI installed
- [ ] Logged into Supabase
- [ ] Project linked
- [ ] Edge function files copied
- [ ] Function deployed successfully
- [ ] Health endpoint returns 200
- [ ] Frontend `.env.local` has correct project ID
- [ ] Tested signup endpoint
- [ ] Tested progress tracking
- [ ] Reviewed function logs

---

**Need Help?** Check the Supabase Dashboard logs or open an issue on GitHub.
