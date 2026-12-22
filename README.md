# Vehicle Assistance — MERN application

A single React application with role-based Customer, Mechanic and Admin dashboards; one Express API; MongoDB/Mongoose persistence. This is a new MERN implementation based on the uploaded Flask source workflows, not an overwrite of the original application.

## Implemented in this starter
- Customer registration with email OTP verification, login, booking creation, booking history and cancellation.
- Mechanic login, pending job list, accept/release job, completion-code verification and basic statistics.
- Admin login, overview metrics, booking list and mechanic account creation.
- JWT authentication, role authorization, password hashing, input checks and unique email/phone indexes.

## Requirements
Node.js 20+ and MongoDB local or Atlas.

## Run on Windows PowerShell
1. Extract this folder. Open PowerShell in `Vehicle-Assistance-MERN`.
2. Copy env file: `Copy-Item backend/.env.example backend/.env` and edit `backend/.env`. Set a strong unique JWT_SECRET and ADMIN_PASSWORD.
3. Install dependencies: `npm run install:all`
4. Create the first admin: `node backend/src/scripts/seedAdmin.js`
5. Start both apps: `npm run dev`
6. Open `http://localhost:5173`. API health: `http://localhost:5000/api/health`.

### OTP in local mode
If SMTP variables are blank, registration OTP is printed in the backend terminal. This is for local development only. Configure SMTP before deploying.

### Roles
- Customer: register through the public form.
- Mechanic: created by an admin from the Admin dashboard.
- Admin: seeded from backend environment variables.

## Important gaps before production
This is a functional foundation, not a production-certified service. Add rate limiting, stricter validation, audit logging, password reset, email delivery/retry, OTP attempt limits, location/geocoding integration, automated tests, and security review. The source project also has AI chatbot, exports and staff OTP-registration workflows; those are not yet ported. Do not claim those features are implemented.
