# FarmSense Admin Dashboard

A modern, beautiful admin dashboard for managing the FarmSense platform.

## Features

- 📊 **Dashboard** - Overview with statistics and charts
- 📝 **Reports Management** - View and manage crop disease reports
- 👥 **User Management** - Manage platform users
- 🌾 **Crops & Diseases** - Manage crop types and disease information
- 🎨 **Modern UI** - Built with React, Tailwind CSS, and Recharts
- 📱 **Responsive Design** - Works on desktop, tablet, and mobile

## Getting Started

### Prerequisites

- Node.js 18+ and npm
- Django backend running on `http://127.0.0.1:8000`

### Installation

1. Install dependencies:
```bash
npm install
```

2. Start the development server:
```bash
npm run dev
```

3. Open your browser to `http://localhost:5173`

## Project Structure

```
frontend/
├── src/
│   ├── components/     # Reusable components
│   │   └── Layout.jsx  # Main layout with sidebar
│   ├── pages/          # Page components
│   │   ├── Dashboard.jsx
│   │   ├── Reports.jsx
│   │   ├── Users.jsx
│   │   └── Crops.jsx
│   ├── services/       # API services
│   │   └── api.js
│   ├── App.jsx         # Main app component
│   ├── main.jsx        # Entry point
│   └── index.css       # Global styles
├── package.json
└── README.md
```

## API Integration

The frontend is configured to connect to the Django backend at `http://127.0.0.1:8000/api`. Update the API base URL in `src/services/api.js` if needed.

## Building for Production

```bash
npm run build
```

The built files will be in the `dist/` directory.

## Technologies Used

- **React** - UI library
- **Vite** - Build tool
- **Tailwind CSS** - Styling
- **React Router** - Routing
- **Axios** - HTTP client
- **Recharts** - Charts and graphs
- **Lucide React** - Icons
