# Samvidhan 360 🇮🇳

An interactive educational platform for learning about the Indian Constitution, featuring role-based learning, quizzes, discussion forums, and an AI-powered constitutional chatbot.

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![React](https://img.shields.io/badge/React-18.2.0-blue.svg)
![TypeScript](https://img.shields.io/badge/TypeScript-5.3.3-blue.svg)
![Tailwind CSS](https://img.shields.io/badge/Tailwind-4.0.0-blue.svg)

## ✨ Features

### 🎓 Learning Modules
- **Constitutional Framework**: Deep dive into the structure and principles
- **Fundamental Rights**: Interactive exploration of citizen rights
- **Citizens' Duties**: Understanding responsibilities and obligations
- **Constitution Library**: Comprehensive collection of textbooks and legal documents

### 👥 Role-Based Learning
Personalized content and insights for:
- **Citizens**: Basic constitutional knowledge
- **Educators**: Teaching resources and advanced content
- **Legal Experts**: In-depth legal analysis
- **Admins**: Platform management and analytics

### 📊 Interactive Features
- **Quiz System**: Test knowledge with role-specific questions
- **Progress Tracking**: Monitor learning journey and achievements
- **Badge System**: Earn rewards for milestones
- **Discussion Forum**: Community-driven learning
- **Niti Chat Bot**: AI assistant with knowledge of multiple countries' constitutions

### 🔐 User Management
- Secure authentication with Supabase
- Role-based access control
- Progress persistence across sessions
- Personal dashboard and analytics

## 🛠️ Tech Stack

- **Frontend**: React 18 + TypeScript
- **Styling**: Tailwind CSS v4 + shadcn/ui
- **Backend**: Supabase (PostgreSQL + Edge Functions)
- **Build Tool**: Vite
- **UI Components**: Radix UI
- **Icons**: Lucide React
- **Charts**: Recharts
- **Form Handling**: React Hook Form + Zod

## 📋 Prerequisites

- Node.js 18+ ([Download](https://nodejs.org/))
- npm or yarn
- Supabase account ([Sign up](https://supabase.com))
- Git (optional)

## 🚀 Quick Start

### 1. Clone or Download

```bash
# If using Git
git clone <your-repo-url>
cd samvidhan-360

# Or extract the downloaded ZIP file
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Configure Environment

```bash
# Copy environment template
cp .env.example .env.local

# Edit .env.local with your Supabase credentials
```

Your `.env.local` should look like:
```env
VITE_SUPABASE_URL=https://xxxxx.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGc...
VITE_SUPABASE_PROJECT_ID=xxxxx
```

### 4. Setup Database

1. Go to your Supabase project dashboard
2. Navigate to **SQL Editor**
3. Copy and paste the contents of `database-setup.sql`
4. Run the SQL script

### 5. Deploy Edge Functions

```bash
# Install Supabase CLI
npm install -g supabase

# Login
supabase login

# Link your project
supabase link --project-ref your-project-id

# Deploy functions
supabase functions deploy make-server-9ea2f3eb
```

### 6. Run Development Server

```bash
npm run dev
```

Open [http://localhost:5173](http://localhost:5173) in your browser.

## 📁 Project Structure

```
samvidhan-360/
├── public/              # Static assets
├── src/
│   ├── components/      # React components
│   │   ├── ui/         # shadcn/ui components
│   │   ├── AdminDashboard.tsx
│   │   ├── AuthModal.tsx
│   │   ├── CitizensDuties.tsx
│   │   ├── ConstitutionFramework.tsx
│   │   ├── ConstitutionLibrary.tsx
│   │   ├── DiscussionForum.tsx
│   │   ├── FundamentalRights.tsx
│   │   ├── InteractiveQuiz.tsx
│   │   ├── NitiChatBot.tsx
│   │   └── UserRoles.tsx
│   ├── contexts/        # React contexts
│   │   └── AuthContext.tsx
│   ├── utils/          # Utility functions
│   │   └── supabase/   # Supabase client
│   ├── styles/         # Global styles
│   │   └── globals.css
│   ├── App.tsx         # Main component
│   └── main.tsx        # Entry point
├── supabase/           # Edge functions
│   └── functions/
├── database-setup.sql  # Database schema
├── index.html         # HTML template
├── package.json       # Dependencies
├── vite.config.ts     # Vite configuration
├── tailwind.config.js # Tailwind configuration
└── tsconfig.json      # TypeScript configuration
```

## 🔧 Available Scripts

```bash
# Development
npm run dev          # Start dev server

# Build
npm run build       # Build for production
npm run preview     # Preview production build

# Linting
npm run lint        # Run ESLint
```

## 🌐 Deployment

### Vercel (Recommended)

```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel

# Add environment variables in Vercel dashboard
```

### Netlify

```bash
# Install Netlify CLI
npm install -g netlify-cli

# Deploy
netlify deploy --prod

# Configure environment variables in Netlify dashboard
```

### Other Platforms
- GitHub Pages
- Cloudflare Pages
- AWS Amplify
- Google Cloud Run

**Important**: Always add your environment variables in the hosting platform's settings.

## 🔒 Security

- Never commit `.env.local` to version control
- Enable RLS (Row Level Security) in Supabase
- Configure CORS settings properly
- Use environment variables for sensitive data
- Regularly update dependencies

## 📊 Database Schema

### Tables
- `user_profiles`: User account information
- `user_progress`: Learning progress tracking
- `quiz_results`: Quiz attempt history
- `discussion_posts`: Forum posts
- `discussion_replies`: Forum replies
- `chat_history`: Chat bot conversation history

See `database-setup.sql` for complete schema.

## 🎨 Customization

### Theming
Edit `src/styles/globals.css` to customize colors, fonts, and design tokens.

### Content
Update quiz questions, learning modules, and library content in respective component files.

### Roles
Modify role configurations in `App.tsx` and database schema.

## 🐛 Troubleshooting

### Build Errors
```bash
# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm install
```

### Supabase Connection Issues
- Verify `.env.local` credentials
- Check database table creation
- Ensure Edge Functions are deployed
- Review RLS policies

### TypeScript Errors
- Update imports to use `@/` path alias
- Ensure all files have `.tsx` extension
- Check `tsconfig.json` configuration

## 📝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 🤝 Support

For issues and questions:
- Open an issue on GitHub
- Check existing documentation
- Review Supabase logs
- Consult the browser console

## 🙏 Acknowledgments

- Indian Constitution for inspiration
- Supabase for backend infrastructure
- shadcn/ui for beautiful components
- Vercel for hosting
- Open source community

## 📞 Contact

For more information or support, please open an issue on GitHub.

---

**Built with ❤️ for constitutional education**

**Jai Hind! 🇮🇳**
