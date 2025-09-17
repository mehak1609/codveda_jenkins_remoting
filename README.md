Jenkins Remoting Project
1️⃣ Project Overview

This project demonstrates a Jenkins Remoting setup with one master node and three remote agents.
Each node runs its own pipeline, executing build, test, and deploy steps independently.

Nodes:

agent → remote-node (Windows)

agent2 → linux-node (Linux)

agent3 → remote-node2 (Windows)

2️⃣ Folder Structure
jenkins-remoting-project/
│
├── agent/                 → remote-node Windows agent folder
├── agent2/                → linux-node folder
├── agent3/                → remote-node2 Windows agent folder
│
├── scripts/               → contains 3 .bat files
│   └── scripts-code-reference/  → contains 3 .txt files (bat files code reference)
│
├── jenkinsfile/           → 3 Jenkinsfiles (one per node)
│
├── agent.jar              → Jenkins agent jar file
├── .git/                  → Git repository



---

## 3️⃣ Setup Instructions

1. **Clone the repository**
```bash
git clone https://github.com/mehak1609/codveda_jenkins_remoting.git
cd codveda_jenkins_remoting

2. **Create Jenkins Jobs**
   - Job type → **Pipeline**  
   - In the Pipeline section, select **“Pipeline script”**  
   - Manually **copy-paste the corresponding Jenkinsfile content**:  
     - `Jenkinsfile-linux-node` → linux-node job  
     - `Jenkinsfile-remote-node` → remote-node job  
     - `Jenkinsfile-remote-node2` → remote-node2 job  

3. **Run Pipelines**  
   - Check workspace → `build.txt` or logs to confirm successful execution  

---

## 4️⃣ Notes
- `.bat` files use `JENKINS_URL=http://HP:8080/` → hostname is used  
  → This allows the agent to connect automatically even if Wi-Fi/network changes.  
- `.txt` files → scripts code reference for documentation purposes  
- `agent.jar` is optional for GitHub; Jenkins automatically downloads it if needed  

---

## 5️⃣ Future Improvements
- Consolidate pipelines into a single multi-node Jenkinsfile  
- Implement automated notifications (email/Slack)  
- Integrate Dockerized agents for testing  

---

## 6️⃣ GitHub Info
- Repository: [codveda_jenkins_remoting](https://github.com/mehak1609/codveda_jenkins_remoting.git)  
- GitHub Username: [mehak1609](https://github.com/mehak1609)


