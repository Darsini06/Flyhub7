//import nodemailer from 'nodemailer';
//
//let transporter; // 1. Define without initializing
//
//// 2. Function to lazily create the transporter
//const getTransporter = () => {
//  if (!transporter) {
//    // This will only be executed the first time an email is sent,
//    // guaranteeing process.env has been loaded.
//    transporter = nodemailer.createTransport({
//      service: 'gmail',
//      auth: {
//        user: process.env.EMAIL_USER,
//        pass: process.env.EMAIL_PASS,
//      },
//    });
//  }
//  return transporter;
//};
//
//export async function sendSellerStatusMail({ to, productType, productName, status }) {
//  const subject = `Your ${productType} "${productName}" was ${status}`;
//  const text = `Hello,\n\nYour ${productType} "${productName}" has been ${status} by admin. Please check your seller dashboard for more details.\n\nThank you,\nFlyHub Team`;
//
//  try {
//    // 3. Use the getter function
//    await getTransporter().sendMail({
//      from: process.env.EMAIL_USER,
//      to,
//      subject,
//      text,
//    });
//    console.log(`✅ Status email sent to ${to}`);
//  } catch (err) {
//    console.error('Error sending mail:', err);
//    // Re-throw the error if you want the calling function to know about the failure
//    throw new Error('Failed to send status email.');
//  }
//}
import nodemailer from 'nodemailer';

let transporter;

const getTransporter = () => {
  if (!transporter) {
    // --- TEMPORARY DEBUGGING ---
    console.log("===================================");
    console.log("Attempting to create transporter with:");
    console.log("USER:", process.env.EMAIL_USER);
    console.log("PASS:", process.env.EMAIL_PASS ? '********' + process.env.EMAIL_PASS.slice(-4) : 'NOT SET'); // Log only the last 4 chars of the pass for security
    console.log("===================================");
    // ---------------------------

    transporter = nodemailer.createTransport({
      service: 'gmail',
      auth: {
        user: process.env.EMAIL_USER,
        pass: process.env.EMAIL_PASS,
      },
    });
  }
  return transporter;
};

export async function sendSellerStatusMail({ to, productType, productName, status }) {
  const subject = `Your ${productType} "${productName}" was ${status}`;
  const text = `Hello,\n\nYour ${productType} "${productName}" has been ${status} by admin. Please check your seller dashboard for more details.\n\nThank you,\nFlyHub Team`;

  try {
    await getTransporter().sendMail({
      from: process.env.EMAIL_USER,
      to,
      subject,
      text,
    });
    console.log(`✅ Status email sent to ${to}`);
  } catch (err) {
    console.error('Error sending mail:', err);
    throw new Error('Failed to send status email.');
  }
}
