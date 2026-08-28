# Ex.No 7 – Install Hadoop Single Node Cluster and Run WordCount

## Aim
To find the procedure to set up a one node Hadoop cluster and run simple applications like wordcount.

## About Hadoop
Apache Hadoop is an open-source software framework for storage and large-scale processing of data-sets on clusters of commodity hardware. It is an Apache top-level project, licensed under the Apache License 2.0. The framework is composed of:
- **Hadoop Common** – libraries and utilities needed by other Hadoop modules.
- **Hadoop Distributed File System (HDFS)** – a distributed file-system that stores data on commodity machines, providing very high aggregate bandwidth across the cluster.
- **Hadoop YARN** – a resource-management platform responsible for managing compute resources in clusters and using them for scheduling of users' applications.
- **Hadoop MapReduce** – a programming model for large scale data processing.

## Installation Procedure

**Step 1: Install Java (prerequisite for Hadoop).**
```bash
$ sudo apt-get update
$ sudo apt-get install openjdk-7-jdk
$ sudo apt-get install openjdk-7-jre
$ java -version
java version "1.7.0_79"
OpenJDK Runtime Environment (IcedTea 2.5.6) (7u79-2.5.6-0ubuntu1.14.04.1)
OpenJDK 64-Bit Server VM (build 24.79-b02, mixed mode)
```

**Step 2: Install the SSH server.**
```bash
student@a4cse196:~$ sudo apt-get install openssh-server
```

**Step 3: Generate the SSH key** (so the master can passwordlessly SSH into itself/slaves).
```bash
root@a4cse196:/home/student# ssh-keygen -t rsa -P "" -f ~/.ssh/id_rsa
```

**Step 4: Authorize the key** — if the master also acts as a slave, `ssh localhost` should work without a password.
```bash
root@a4cse196:/home/student# cat $HOME/.ssh/id_rsa.pub >> $HOME/.ssh/authorized_keys
```

**Step 5: Create the hadoop group and user.**
```bash
root@a4cse196:/home/student# sudo addgroup hadoop
root@a4cse196:/home/student# sudo adduser --ingroup hadoop hadoop
```

**Step 6:** Copy the `.tar` file to home (`hadoop-2.7.0.tar.gz`).

**Step 7: Extract the tar file.**
```bash
root@a4cse196:/home/student# sudo tar -xzvf hadoop-2.7.0.tar.gz -C /usr/local/lib/
```

**Step 8: Change ownership.**
```bash
root@a4cse196:/home/student# sudo chown -R hadoop:hadoop /usr/local/lib/hadoop-2.7.0
```

**Step 9: Create HDFS directories.**
```bash
root@a4cse196:/home/student# sudo mkdir -p /var/lib/hadoop/hdfs/namenode
root@a4cse196:/home/student# sudo mkdir -p /var/lib/hadoop/hdfs/datanode
root@a4cse196:/home/student# sudo chown -R hadoop /var/lib/hadoop
```

**Step 10: Check the Java installation path.**
```bash
root@a4cse196:/home/student# readlink -f /usr/bin/java
/usr/lib/jvm/java-7-openjdk-amd64/jre/bin/java
```

**Step 11: Set environment variables** in `~/.bashrc`:
```bash
export JAVA_HOME=/usr/lib/jvm/java-7-openjdk-amd64
export HADOOP_INSTALL=/usr/local/lib/hadoop-2.7.0
export PATH=$PATH:$HADOOP_INSTALL/bin
export PATH=$PATH:$HADOOP_INSTALL/sbin
export HADOOP_MAPRED_HOME=$HADOOP_INSTALL
export HADOOP_COMMON_HOME=$HADOOP_INSTALL
export HADOOP_HDFS_HOME=$HADOOP_INSTALL
export YARN_HOME=$HADOOP_INSTALL
export HADOOP_COMMON_LIB_NATIVE_DIR=$HADOOP_INSTALL/lib/native
export HADOOP_OPTS="-Djava.library.path=$HADOOP_INSTALL/lib/native"
```

**Step 12: Reload the source.**
```bash
root@a4cse196:/home/student# source ~/.bashrc
```

**Step 13: Modify `JAVA_HOME` in `hadoop-env.sh`.**
```bash
root@a4cse196:/home/student# cd /usr/local/lib/hadoop-2.7.0/etc/hadoop
root@a4cse196:/usr/local/lib/hadoop-2.7.0/etc/hadoop# gedit hadoop-env.sh
```
Change `JAVA_HOME=${JAVA_HOME}` to:
```bash
export JAVA_HOME=/usr/lib/jvm/java-7-openjdk-amd64
```

**Step 14: Modify `core-site.xml`.**
```xml
<configuration>
  <property>
    <name>fs.default.name</name>
    <value>hdfs://localhost:9000</value>
  </property>
</configuration>
```

**Step 15: Modify `yarn-site.xml`.**
```xml
<configuration>
  <property>
    <name>yarn.nodemanager.aux-services</name>
    <value>mapreduce_shuffle</value>
  </property>
  <property>
    <name>yarn.nodemanager.aux-services.mapreduce.shuffle.class</name>
    <value>org.apache.hadoop.mapred.ShuffleHandler</value>
  </property>
</configuration>
```

**Step 16: Create `mapred-site.xml` from the template.**
```bash
root@a4cse196:/usr/local/lib/hadoop-2.7.0/etc/hadoop# cp mapred-site.xml.template mapred-site.xml
```

**Step 17: Modify `mapred-site.xml`.**
```xml
<configuration>
  <property>
    <name>mapreduce.framework.name</name>
    <value>yarn</value>
  </property>
</configuration>
```

**Step 18: Modify `hdfs-site.xml`.**
```xml
<configuration>
  <property>
    <name>dfs.replication</name>
    <value>1</value>
  </property>
  <property>
    <name>dfs.namenode.name.dir</name>
    <value>file:/var/lib/hadoop/hdfs/namenode</value>
  </property>
  <property>
    <name>dfs.datanode.data.dir</name>
    <value>file:/var/lib/hadoop/hdfs/datanode</value>
  </property>
</configuration>
```

**Step 19: Update `/etc/profile`.**
```bash
$ gedit /etc/profile
JAVA_HOME=/usr/lib/jvm/java-7-openjdk-amd64
PATH=$PATH:$JAVA_HOME/bin
export JAVA_HOME
export PATH
$ source /etc/profile
```

**Step 20: Format the NameNode.**
```bash
root@a4cse196:/usr/local/lib/hadoop-2.7.0/etc/hadoop# hdfs namenode -format
```

**Step 21: Start the daemons.**
```bash
start-dfs.sh
start-yarn.sh
root@a4cse196:/home/hadoop# jps
6334 SecondaryNameNode
6498 ResourceManager
6927 Jps
6142 DataNode
5990 NameNode
6696 NodeManager
```

**Step 22: Browse the NameNode web interface**, available by default at:
`http://localhost:50070`

![Step 22 - NameNode web UI](images/step01.png)

**Step 23: Create the HDFS working directories.**
```bash
$ bin/hdfs dfs -mkdir /userdata
```

![Step 23 - Browse HDFS directory](images/step02.png)

## Running the WordCount MapReduce Application

MapReduce is a programming model for processing and generating large data sets with a parallel, distributed algorithm on a cluster:
- **Map** step: each worker node applies the `map()` function to local data and writes the output to temporary storage.
- **Shuffle** step: worker nodes redistribute data based on the output keys so that all data belonging to one key is on the same worker node.
- **Reduce** step: worker nodes process each group of output data, per key, in parallel.

Source code: [`code/WordCount.java`](code/WordCount.java)

**1. Set environmental variables:**
```bash
export JAVA_HOME=/usr/java/default
export PATH=${JAVA_HOME}/bin:${PATH}
export HADOOP_CLASSPATH=${JAVA_HOME}/lib/tools.jar
```

**2. Compile the source file to a jar file:**
```bash
$ bin/hadoop com.sun.tools.javac.Main WordCount.java
$ jar cf wc.jar WordCount*.class
```

**3. Run the application:**
```bash
$ bin/hadoop jar wc.jar WordCount /user/joe/wordcount/input /user/joe/wordcount/output
```

**Output:**
```bash
$ bin/hadoop fs -cat /user/joe/wordcount/output/part-r-00000
Bye 1
Goodbye 1
Hadoop 2
Hello 2
World 2
```
(Full output saved in [`output/output.txt`](output/output.txt))

## Result
Thus the one node Hadoop cluster was installed and the word count program to demonstrate the Map and Reduce task was executed successfully.
