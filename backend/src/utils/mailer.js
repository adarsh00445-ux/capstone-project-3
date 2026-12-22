import nodemailer from 'nodemailer';
export async function sendOtp(email,code){if(process.env.SMTP_HOST&&process.env.SMTP_USER){const t=nodemailer.createTransport({host:process.env.SMTP_HOST,port:Number(process.env.SMTP_PORT||587),secure:Number(process.env.SMTP_PORT)===465,auth:{user:process.env.SMTP_USER,pass:process.env.SMTP_PASS}});await t.sendMail({from:process.env.SMTP_FROM,to:email,subject:'Vehicle Assistance verification code',text:`Your verification code is ${code}. It expires in 10 minutes.`});}else console.log(`[LOCAL DEVELOPMENT ONLY] OTP for ${email}: ${code}`)}


export async function sendCompletionCode(email, code, booking) {
  if (!process.env.SMTP_HOST || !process.env.SMTP_USER || !process.env.SMTP_PASS) {
    throw new Error('SMTP is not configured. Cannot email the service completion code.');
  }
  const transporter = nodemailer.createTransport({
    host: process.env.SMTP_HOST,
    port: Number(process.env.SMTP_PORT || 587),
    secure: Number(process.env.SMTP_PORT) === 465,
    auth: { user: process.env.SMTP_USER, pass: process.env.SMTP_PASS }
  });
  await transporter.sendMail({
    from: process.env.SMTP_FROM || process.env.SMTP_USER,
    to: email,
    subject: 'Vehicle Assistance service completion code',
    text: `Your service completion code for ${booking.problemType} at ${booking.address} is ${code}. It expires in 10 minutes. Share it with your mechanic only after the service is complete. If you did not request this code, ignore this email.`
  });
}
