# OSS Audit Project - Git

## Student Details
- Name: Srijan Roy  
- Registration Number: 24BAI10502  

## Project Overview
This project is part of the Open Source Software course.  
It involves analyzing Git as an open-source software and performing a structured audit of its philosophy, license, ecosystem, and Linux footprint.

---

## Chosen Software
Git - A distributed version control system used for tracking changes in source code and enabling collaboration among developers.

---

## Shell Scripts

### Script 1 - System Identity Report
Displays system information such as kernel, user, uptime, and license.

### Script 2 - FOSS Package Inspector
Checks if Git is installed and shows package details.

### Script 3 - Disk and Permission Auditor
Analyzes system directories, permissions, and disk usage.

### Script 4 - Log File Analyzer
Reads a log file and counts occurrences of a keyword.

### Script 5 - Open Source Manifesto Generator
Generates a personalized open source manifesto based on user input.

---

## How to Run Scripts

Make scripts executable:
```bash
chmod +x script1.sh script2.sh script3.sh script4.sh script5.sh
##Run scritps
./script1.sh
./script2.sh
./script3.sh
./script4.sh /var/log/dpkg.log
./script5.sh

##DEPENDENCIES

Linux environment (Cloud Shell / Ubuntu)
Git installed

##CONCLUSION
This project helped in understanding open source philosophy, Linux systems, and practical shell scripting. Git plays a major role in modern software development and collaboration.


---

# 💾 Save and push

```bash
git add README.md
git commit -m "added README"
git push
