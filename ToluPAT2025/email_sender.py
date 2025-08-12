import smtplib
from email.message import EmailMessage

import os
#print("Current working directory:", os.getcwd())

#==============================================================================================================================
#Getting all the data we want to include in the email
#==============================================================================================================================
def load_email_data(File):
    data = {}#Dictionary for storying email data
    body_lines = []#Array storying lines of the email body

    script_directory = os.path.dirname(os.path.abspath(__file__))
    file_path = os.path.join(script_directory, File)

    #open and read text file
    with open(file_path, "r", encoding="utf-8") as file:
        for line in file:
            line = line.rstrip("\n")
            
            #get the body of the email
            if line.startswith("body="):
                body_lines.append(line[5:])
                break
            key, value = line.split("=", 1)
            data[key.strip()] = value.strip()

        #reading the email body and add it to the array
        for line in file:
            body_lines.append(line.rstrip("\n"))

    #adds the body to the data dictionary under the key "body"
    data["body"] = "\n".join(body_lines)
    return data


#==============================================================================================================================
#Sending the email
#==============================================================================================================================
def send_email():
    data = load_email_data("Email.txt")

    msg = EmailMessage()
    msg.set_content(data["body"])
    msg["Subject"] = data["subject"]
    msg["From"] = data["sender_email"]
    msg["To"] = data["recipient_email"]

    #SMTP details
    with smtplib.SMTP("smtp.gmail.com", 587) as smtp:
        smtp.starttls()
        smtp.login(data["sender_email"], data["sender_password"])
        smtp.send_message(msg)

    print("Email sent successfully.")


if __name__ == "__main__":
    send_email()





'''
import os

def load_email_data(File):
    script_directory = os.path.dirname(os.path.abspath(__file__))
    file_path = os.path.join(script_directory, File)

    with open(file_path, "r", encoding="utf-8") as file:
        data = file.read()
    return data

data = load_email_data("Email.txt")
print(data)
'''