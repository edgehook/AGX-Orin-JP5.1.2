1. 串口问题
	1）COM1 RS232测试loopback 12小时丢包
	2）COM1 RS232模式在开机阶段会向外吐出很多空格、乱码和开机信息
	以上两个问题已经修复，修改了开机启动时UEFI文件，将串口disabled掉。
2. DIO Function is not ready
	目前系统能够检测到硬件信息
	
