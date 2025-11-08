# 📧 Email Notification Setup Guide for BookNest

This guide will help you set up email notifications for your BookNest website.

## 📋 Overview

The email system has been integrated into the following features:
- ✅ **Contact Form** - Sends contact inquiries to admin
- ✅ **User Registration** - Sends welcome email to new users
- ✅ **Order Confirmation** - Sends order details to customers
- ✅ **Order Status Updates** - Notifies customers of order changes (ready to implement)
- ✅ **Password Reset** - Sends password reset links (ready to implement)

## 🔧 Configuration Options

### Option 1: Using Gmail (Recommended for Testing)

#### Step 1: Enable XAMPP's Mail Function

1. Open `C:\xampp\php\php.ini`
2. Find and uncomment these lines (remove the `;`):
```ini
extension=openssl
```

3. Configure SMTP settings in `php.ini`:
```ini
[mail function]
SMTP = smtp.gmail.com
smtp_port = 587
sendmail_from = your-email@gmail.com
sendmail_path = "\"C:\xampp\sendmail\sendmail.exe\" -t"
```

#### Step 2: Configure Sendmail

1. Open `C:\xampp\sendmail\sendmail.ini`
2. Update these settings:
```ini
[sendmail]
smtp_server=smtp.gmail.com
smtp_port=587
error_logfile=error.log
debug_logfile=debug.log
auth_username=your-email@gmail.com
auth_password=your-app-password
force_sender=your-email@gmail.com
```

#### Step 3: Get Gmail App Password

⚠️ **Important:** Do NOT use your regular Gmail password!

1. Go to your Google Account: https://myaccount.google.com/
2. Go to **Security** → **2-Step Verification** (enable if not already)
3. Scroll down to **App passwords**
4. Select **Mail** and **Windows Computer**
5. Click **Generate**
6. Copy the 16-character password (remove spaces)
7. Use this password in `sendmail.ini` and `config/mail.php`

#### Step 4: Update BookNest Mail Configuration

Open `config/mail.php` and update:
```php
define('MAIL_HOST', 'smtp.gmail.com');
define('MAIL_PORT', 587);
define('MAIL_USERNAME', 'your-email@gmail.com');
define('MAIL_PASSWORD', 'your-16-char-app-password'); // No spaces
define('MAIL_ENCRYPTION', 'tls');
define('MAIL_FROM_ADDRESS', 'noreply@booknest.com');
define('MAIL_FROM_NAME', 'BookNest');
```

#### Step 5: Restart XAMPP

1. Stop Apache in XAMPP Control Panel
2. Start Apache again
3. Check if everything is running properly

---

### Option 2: Using Outlook/Hotmail

Update `config/mail.php`:
```php
define('MAIL_HOST', 'smtp-mail.outlook.com');
define('MAIL_PORT', 587);
define('MAIL_USERNAME', 'your-email@outlook.com');
define('MAIL_PASSWORD', 'your-password');
define('MAIL_ENCRYPTION', 'tls');
```

Update `sendmail.ini`:
```ini
smtp_server=smtp-mail.outlook.com
smtp_port=587
auth_username=your-email@outlook.com
auth_password=your-password
```

---

### Option 3: Using PHPMailer (Recommended for Production)

For a more robust solution, install PHPMailer:

#### Step 1: Install PHPMailer

Open PowerShell in your project directory:
```powershell
cd C:\xampp\htdocs\bookshop
composer require phpmailer/phpmailer
```

#### Step 2: Create PHPMailer Configuration

Create `config/phpmailer_config.php`:
```php
<?php
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require '../vendor/autoload.php';

function sendEmailWithPHPMailer($to, $subject, $body) {
    $mail = new PHPMailer(true);
    
    try {
        //Server settings
        $mail->isSMTP();
        $mail->Host       = 'smtp.gmail.com';
        $mail->SMTPAuth   = true;
        $mail->Username   = 'your-email@gmail.com';
        $mail->Password   = 'your-app-password';
        $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
        $mail->Port       = 587;

        //Recipients
        $mail->setFrom('noreply@booknest.com', 'BookNest');
        $mail->addAddress($to);

        //Content
        $mail->isHTML(true);
        $mail->Subject = $subject;
        $mail->Body    = $body;

        $mail->send();
        return true;
    } catch (Exception $e) {
        error_log("Email Error: {$mail->ErrorInfo}");
        return false;
    }
}
?>
```

---

## 🧪 Testing Email Setup

### Test Script

Create `test_email.php` in your project root:
```php
<?php
include 'config/mail.php';

// Test sending email
$testData = [
    'name' => 'Test User',
    'email' => 'test@example.com',
    'subject' => 'Test Email',
    'message' => 'This is a test message from BookNest.'
];

if (sendContactFormEmail($testData)) {
    echo "✅ Email sent successfully! Check your inbox.";
} else {
    echo "❌ Email failed to send. Check your configuration.";
}
?>
```

Access: `http://localhost/bookshop/test_email.php`

---

## 📝 Email Templates Available

All email templates are in `config/mail.php`:

1. **Order Confirmation Email** - `getOrderConfirmationTemplate()`
2. **Order Status Update Email** - `getOrderStatusTemplate()`
3. **Contact Form Email** - `getContactFormTemplate()`
4. **Welcome Email** - `getWelcomeEmailTemplate()`
5. **Password Reset Email** - `getPasswordResetTemplate()`

### Customizing Templates

Open `config/mail.php` and modify the HTML templates. Each template includes:
- Professional header with BookNest branding
- Purple & Teal gradient theme matching your website
- Responsive design for mobile devices
- Professional footer with contact information

---

## 🔍 Troubleshooting

### Issue: Emails not sending

**Solutions:**
1. Check XAMPP Apache is running
2. Verify Gmail App Password is correct (no spaces)
3. Check `C:\xampp\sendmail\error.log` for errors
4. Make sure 2-Step Verification is enabled on Gmail
5. Check spam folder in recipient email

### Issue: "Could not authenticate" error

**Solutions:**
1. Verify you're using App Password, not regular password
2. Double-check username/email is correct
3. Ensure Gmail account has 2-Step Verification enabled

### Issue: Connection timeout

**Solutions:**
1. Check firewall isn't blocking port 587
2. Try using port 465 with SSL instead of TLS
3. Verify internet connection is working

### Issue: Emails go to spam

**Solutions:**
1. Add a proper "From" address
2. Include unsubscribe link in footer
3. Avoid spam trigger words in subject/body
4. For production, use a proper domain email (not Gmail)

---

## 🚀 Production Deployment

For production websites:

1. **Use a Professional Email Service:**
   - SendGrid (12,000 free emails/month)
   - Mailgun (5,000 free emails/month)
   - Amazon SES (very affordable)
   - Mailchimp Transactional (formerly Mandrill)

2. **Get a Domain Email:**
   - Use your-business@yourdomain.com
   - Looks more professional
   - Less likely to be marked as spam

3. **Implement Email Queue:**
   - Don't send emails synchronously
   - Use background jobs for large volumes

4. **Add Email Logging:**
   - Track all sent emails in database
   - Monitor delivery rates
   - Debug issues easily

---

## 📊 Email Tracking (Optional Enhancement)

Create a table to log emails:

```sql
CREATE TABLE email_logs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    recipient_email VARCHAR(255),
    email_type VARCHAR(50),
    subject VARCHAR(255),
    status ENUM('sent', 'failed'),
    error_message TEXT,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

Update `config/mail.php` `sendEmail()` function to log emails.

---

## 📧 Where Emails Are Sent

### Current Implementation:

1. **Contact Form** (`pages/contact_us.php`)
   - Sends to: Admin email (MAIL_FROM_ADDRESS)
   - Triggered: When user submits contact form

2. **User Registration** (`pages/register.php`)
   - Sends to: New user's email
   - Triggered: After successful registration

3. **Order Placement** (`pages/place_order.php`)
   - Sends to: Customer's email
   - Triggered: After order is successfully placed

### Ready to Implement:

4. **Order Status Update**
   - Would be in admin panel when updating order status
   - Use: `sendOrderStatusEmail($orderData, $newStatus)`

5. **Password Reset**
   - Would be in a password reset form
   - Use: `sendPasswordResetEmail($email, $resetToken)`

---

## ✅ Quick Start Checklist

- [ ] Get Gmail App Password
- [ ] Update `C:\xampp\sendmail\sendmail.ini`
- [ ] Update `C:\xampp\php\php.ini`
- [ ] Update `config/mail.php` with your credentials
- [ ] Restart Apache in XAMPP
- [ ] Test with `test_email.php`
- [ ] Try registering a new user
- [ ] Submit contact form
- [ ] Place a test order
- [ ] Check email inbox (and spam folder!)

---

## 📚 Resources

- [PHPMailer GitHub](https://github.com/PHPMailer/PHPMailer)
- [Gmail SMTP Settings](https://support.google.com/mail/answer/7126229)
- [SendGrid Documentation](https://docs.sendgrid.com/)
- [XAMPP Email Setup Guide](https://blog.teamtreehouse.com/how-to-send-emails-from-localhost)

---

## 🆘 Need Help?

If you encounter issues:
1. Check the error logs in `C:\xampp\sendmail\error.log`
2. Enable debug mode in `sendmail.ini` (debug_logfile=debug.log)
3. Check PHP error log in XAMPP Control Panel
4. Verify all credentials are correct
5. Test with a simple PHP mail() function first

---

**Last Updated:** November 2025
**Version:** 1.0
