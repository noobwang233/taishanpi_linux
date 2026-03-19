# TaishanPi Linux Projects

此仓库用于存储与项目相关的源代码以及与泰山派Linux软件开发工具包（SDK）环境相关的配置文件。

## 1. 源码下载

下载地址：[https://pan.baidu.com/s/5m1jN3xFWAu_8qbUbidNeMw](https://pan.baidu.com/s/5m1jN3xFWAu_8qbUbidNeMw)

```
第05章.【立创·泰山派】系统SDK->【SDK】Linux
                  -> tspi_linux_sdk_repo_20240131_md5sum.txt
                        说明：该txt文件中存放的是tspi_linux_sdk_repo_20240131.tar.gz的md5sum校验码。
                  -> tspi_linux_sdk_repo_20240131.tar.gz
                        说明：该文件是repo版本的linuxSDK包。
                  -> tspi_linux_sdk_20230916.tar.gz
                        说明：该文件是非repo版本的Linux SDK包。
                  -> Tspi_Linux_config.cfg
                        说明：该文件是镜像烧录软件的配置文件，可以导入软件，自动设定目标烧录地址。
                  -> buildroot_dl_4c7c9df616fb_md5sum.txt
                        说明：该txt文件是buildroot_dl_4c7c9df616fb.tar.gz的md5sum校验码。
                  -> buildroot_dl_4c7c9df616fb.tar.gz
                        说明：该文件是编译buildroot系统时用于dl库替换。
```

下载完之后如下：

```
-rwxrwxr-x 1 wt wt          67 Mar 13 13:35 buildroot_dl_4c7c9df616fb_md5sum.txt*
-rwxrwxr-x 1 wt wt   472576874 Mar 13 14:09 buildroot_dl_4c7c9df616fb.tar.gz*
-rwxrwxr-x 1 wt wt        6129 Mar 13 13:35 Tspi_Linux_config.cfg*
-rwxrwxr-x 1 wt wt 14373950740 Mar 13 14:14 tspi_linux_sdk_20230916.tar.gz*
-rwxrwxr-x 1 wt wt          70 Mar 13 14:11 tspi_linux_sdk_repo_20240131_md5sum.txt*
-rwxrwxr-x 1 wt wt 16435497971 Mar 13 14:29 tspi_linux_sdk_repo_20240131.tar.gz*
-rwxrwxr-x 1 wt wt        1082 Mar 13 14:11 下载前必读.txt*
```

下载完成后可以看看校验是否正常：

```
md5sum tspi_linux_sdk_repo_20240131.tar.gz
```

看一下这个值是否和tspi_linux_sdk_repo_20240131_md5sum.txt内容一致

解压到此工程的同级目录下：

```
tar -zxvf md5sum tspi_linux_sdk_repo_20240131.tar.gz
mv tspi_linux_sdk_repo_20240131.tar.gz <projects>的同级目录
```

## 搭建 docker 环境

.....

## 编译 Linux
