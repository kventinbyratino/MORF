
verification/native-priority-v1/profile/baseline/scalar.text.bin:     file format binary


Disassembly of section .data:

0000000000401000 <.data>:
  401000:	f3 0f 1e fa          	endbr64
  401004:	53                   	push   %rbx
  401005:	41 54                	push   %r12
  401007:	41 55                	push   %r13
  401009:	41 56                	push   %r14
  40100b:	41 57                	push   %r15
  40100d:	49 89 fc             	mov    %rdi,%r12
  401010:	4d 8b 2c 24          	mov    (%r12),%r13
  401014:	4d 8b 74 24 08       	mov    0x8(%r12),%r14
  401019:	4d 8b 7c 24 10       	mov    0x10(%r12),%r15
  40101e:	31 db                	xor    %ebx,%ebx
  401020:	4d 85 ff             	test   %r15,%r15
  401023:	0f 84 71 17 00 00    	je     0x40279a
  401029:	49 ff cf             	dec    %r15
  40102c:	48 ff c3             	inc    %rbx
  40102f:	49 8b 86 00 00 00 00 	mov    0x0(%r14),%rax
  401036:	49 89 85 10 00 00 00 	mov    %rax,0x10(%r13)
  40103d:	4d 85 ff             	test   %r15,%r15
  401040:	0f 84 6c 17 00 00    	je     0x4027b2
  401046:	49 ff cf             	dec    %r15
  401049:	48 ff c3             	inc    %rbx
  40104c:	49 8b 85 00 00 00 00 	mov    0x0(%r13),%rax
  401053:	49 89 85 18 00 00 00 	mov    %rax,0x18(%r13)
  40105a:	4d 85 ff             	test   %r15,%r15
  40105d:	0f 84 67 17 00 00    	je     0x4027ca
  401063:	49 ff cf             	dec    %r15
  401066:	48 ff c3             	inc    %rbx
  401069:	49 8b 86 08 00 00 00 	mov    0x8(%r14),%rax
  401070:	49 89 85 48 00 00 00 	mov    %rax,0x48(%r13)
  401077:	4d 85 ff             	test   %r15,%r15
  40107a:	0f 84 62 17 00 00    	je     0x4027e2
  401080:	49 ff cf             	dec    %r15
  401083:	48 ff c3             	inc    %rbx
  401086:	49 8b 86 10 00 00 00 	mov    0x10(%r14),%rax
  40108d:	49 89 85 50 00 00 00 	mov    %rax,0x50(%r13)
  401094:	4d 85 ff             	test   %r15,%r15
  401097:	0f 84 5d 17 00 00    	je     0x4027fa
  40109d:	49 ff cf             	dec    %r15
  4010a0:	48 ff c3             	inc    %rbx
  4010a3:	49 8b 86 18 00 00 00 	mov    0x18(%r14),%rax
  4010aa:	49 89 85 58 00 00 00 	mov    %rax,0x58(%r13)
  4010b1:	4d 85 ff             	test   %r15,%r15
  4010b4:	0f 84 58 17 00 00    	je     0x402812
  4010ba:	49 ff cf             	dec    %r15
  4010bd:	48 ff c3             	inc    %rbx
  4010c0:	49 8b 86 20 00 00 00 	mov    0x20(%r14),%rax
  4010c7:	49 89 85 60 00 00 00 	mov    %rax,0x60(%r13)
  4010ce:	4d 85 ff             	test   %r15,%r15
  4010d1:	0f 84 53 17 00 00    	je     0x40282a
  4010d7:	49 ff cf             	dec    %r15
  4010da:	48 ff c3             	inc    %rbx
  4010dd:	49 8b 86 28 00 00 00 	mov    0x28(%r14),%rax
  4010e4:	49 89 85 d0 00 00 00 	mov    %rax,0xd0(%r13)
  4010eb:	4d 85 ff             	test   %r15,%r15
  4010ee:	0f 84 4e 17 00 00    	je     0x402842
  4010f4:	49 ff cf             	dec    %r15
  4010f7:	48 ff c3             	inc    %rbx
  4010fa:	49 8b 86 30 00 00 00 	mov    0x30(%r14),%rax
  401101:	49 89 85 d8 00 00 00 	mov    %rax,0xd8(%r13)
  401108:	4d 85 ff             	test   %r15,%r15
  40110b:	0f 84 49 17 00 00    	je     0x40285a
  401111:	49 ff cf             	dec    %r15
  401114:	48 ff c3             	inc    %rbx
  401117:	49 8b 86 38 00 00 00 	mov    0x38(%r14),%rax
  40111e:	49 89 85 e0 00 00 00 	mov    %rax,0xe0(%r13)
  401125:	4d 85 ff             	test   %r15,%r15
  401128:	0f 84 44 17 00 00    	je     0x402872
  40112e:	49 ff cf             	dec    %r15
  401131:	48 ff c3             	inc    %rbx
  401134:	49 8b 86 40 00 00 00 	mov    0x40(%r14),%rax
  40113b:	49 89 85 e8 00 00 00 	mov    %rax,0xe8(%r13)
  401142:	4d 85 ff             	test   %r15,%r15
  401145:	0f 84 3f 17 00 00    	je     0x40288a
  40114b:	49 ff cf             	dec    %r15
  40114e:	48 ff c3             	inc    %rbx
  401151:	49 8b 86 48 00 00 00 	mov    0x48(%r14),%rax
  401158:	49 89 85 f0 00 00 00 	mov    %rax,0xf0(%r13)
  40115f:	4d 85 ff             	test   %r15,%r15
  401162:	0f 84 3a 17 00 00    	je     0x4028a2
  401168:	49 ff cf             	dec    %r15
  40116b:	48 ff c3             	inc    %rbx
  40116e:	49 8b 86 50 00 00 00 	mov    0x50(%r14),%rax
  401175:	49 89 85 f8 00 00 00 	mov    %rax,0xf8(%r13)
  40117c:	4d 85 ff             	test   %r15,%r15
  40117f:	0f 84 35 17 00 00    	je     0x4028ba
  401185:	49 ff cf             	dec    %r15
  401188:	48 ff c3             	inc    %rbx
  40118b:	49 8b 86 58 00 00 00 	mov    0x58(%r14),%rax
  401192:	49 89 85 00 01 00 00 	mov    %rax,0x100(%r13)
  401199:	4d 85 ff             	test   %r15,%r15
  40119c:	0f 84 30 17 00 00    	je     0x4028d2
  4011a2:	49 ff cf             	dec    %r15
  4011a5:	48 ff c3             	inc    %rbx
  4011a8:	49 8b 86 60 00 00 00 	mov    0x60(%r14),%rax
  4011af:	49 89 85 08 01 00 00 	mov    %rax,0x108(%r13)
  4011b6:	4d 85 ff             	test   %r15,%r15
  4011b9:	0f 84 2b 17 00 00    	je     0x4028ea
  4011bf:	49 ff cf             	dec    %r15
  4011c2:	48 ff c3             	inc    %rbx
  4011c5:	49 8b 86 68 00 00 00 	mov    0x68(%r14),%rax
  4011cc:	49 89 85 20 01 00 00 	mov    %rax,0x120(%r13)
  4011d3:	4d 85 ff             	test   %r15,%r15
  4011d6:	0f 84 26 17 00 00    	je     0x402902
  4011dc:	49 ff cf             	dec    %r15
  4011df:	48 ff c3             	inc    %rbx
  4011e2:	49 8b 86 70 00 00 00 	mov    0x70(%r14),%rax
  4011e9:	49 89 85 28 01 00 00 	mov    %rax,0x128(%r13)
  4011f0:	4d 85 ff             	test   %r15,%r15
  4011f3:	0f 84 21 17 00 00    	je     0x40291a
  4011f9:	49 ff cf             	dec    %r15
  4011fc:	48 ff c3             	inc    %rbx
  4011ff:	49 8b 86 78 00 00 00 	mov    0x78(%r14),%rax
  401206:	49 89 85 30 01 00 00 	mov    %rax,0x130(%r13)
  40120d:	4d 85 ff             	test   %r15,%r15
  401210:	0f 84 1c 17 00 00    	je     0x402932
  401216:	49 ff cf             	dec    %r15
  401219:	48 ff c3             	inc    %rbx
  40121c:	49 8b 86 80 00 00 00 	mov    0x80(%r14),%rax
  401223:	49 89 85 38 01 00 00 	mov    %rax,0x138(%r13)
  40122a:	4d 85 ff             	test   %r15,%r15
  40122d:	0f 84 17 17 00 00    	je     0x40294a
  401233:	49 ff cf             	dec    %r15
  401236:	48 ff c3             	inc    %rbx
  401239:	49 8b 86 88 00 00 00 	mov    0x88(%r14),%rax
  401240:	49 89 85 40 01 00 00 	mov    %rax,0x140(%r13)
  401247:	4d 85 ff             	test   %r15,%r15
  40124a:	0f 84 12 17 00 00    	je     0x402962
  401250:	49 ff cf             	dec    %r15
  401253:	48 ff c3             	inc    %rbx
  401256:	49 8b 86 90 00 00 00 	mov    0x90(%r14),%rax
  40125d:	49 89 85 90 00 00 00 	mov    %rax,0x90(%r13)
  401264:	4d 85 ff             	test   %r15,%r15
  401267:	0f 84 0d 17 00 00    	je     0x40297a
  40126d:	49 ff cf             	dec    %r15
  401270:	48 ff c3             	inc    %rbx
  401273:	49 8b 86 98 00 00 00 	mov    0x98(%r14),%rax
  40127a:	49 89 85 98 00 00 00 	mov    %rax,0x98(%r13)
  401281:	4d 85 ff             	test   %r15,%r15
  401284:	0f 84 08 17 00 00    	je     0x402992
  40128a:	49 ff cf             	dec    %r15
  40128d:	48 ff c3             	inc    %rbx
  401290:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  401297:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  40129e:	49 89 02             	mov    %rax,(%r10)
  4012a1:	4d 85 ff             	test   %r15,%r15
  4012a4:	0f 84 30 17 00 00    	je     0x4029da
  4012aa:	49 ff cf             	dec    %r15
  4012ad:	48 ff c3             	inc    %rbx
  4012b0:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4012b7:	49 03 85 28 01 00 00 	add    0x128(%r13),%rax
  4012be:	0f 80 2e 17 00 00    	jo     0x4029f2
  4012c4:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4012cb:	4d 85 ff             	test   %r15,%r15
  4012ce:	0f 84 36 17 00 00    	je     0x402a0a
  4012d4:	49 ff cf             	dec    %r15
  4012d7:	48 ff c3             	inc    %rbx
  4012da:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  4012e1:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  4012e8:	49 89 02             	mov    %rax,(%r10)
  4012eb:	4d 85 ff             	test   %r15,%r15
  4012ee:	0f 84 5e 17 00 00    	je     0x402a52
  4012f4:	49 ff cf             	dec    %r15
  4012f7:	48 ff c3             	inc    %rbx
  4012fa:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401301:	49 03 85 30 01 00 00 	add    0x130(%r13),%rax
  401308:	0f 80 5c 17 00 00    	jo     0x402a6a
  40130e:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401315:	4d 85 ff             	test   %r15,%r15
  401318:	0f 84 64 17 00 00    	je     0x402a82
  40131e:	49 ff cf             	dec    %r15
  401321:	48 ff c3             	inc    %rbx
  401324:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40132b:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401332:	49 89 02             	mov    %rax,(%r10)
  401335:	4d 85 ff             	test   %r15,%r15
  401338:	0f 84 8c 17 00 00    	je     0x402aca
  40133e:	49 ff cf             	dec    %r15
  401341:	48 ff c3             	inc    %rbx
  401344:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  40134b:	49 03 85 38 01 00 00 	add    0x138(%r13),%rax
  401352:	0f 80 8a 17 00 00    	jo     0x402ae2
  401358:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  40135f:	4d 85 ff             	test   %r15,%r15
  401362:	0f 84 92 17 00 00    	je     0x402afa
  401368:	49 ff cf             	dec    %r15
  40136b:	48 ff c3             	inc    %rbx
  40136e:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401375:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  40137c:	49 89 02             	mov    %rax,(%r10)
  40137f:	4d 85 ff             	test   %r15,%r15
  401382:	0f 84 ba 17 00 00    	je     0x402b42
  401388:	49 ff cf             	dec    %r15
  40138b:	48 ff c3             	inc    %rbx
  40138e:	49 8b 85 48 00 00 00 	mov    0x48(%r13),%rax
  401395:	49 89 85 38 00 00 00 	mov    %rax,0x38(%r13)
  40139c:	4d 85 ff             	test   %r15,%r15
  40139f:	0f 84 b5 17 00 00    	je     0x402b5a
  4013a5:	49 ff cf             	dec    %r15
  4013a8:	48 ff c3             	inc    %rbx
  4013ab:	49 8b 85 e0 00 00 00 	mov    0xe0(%r13),%rax
  4013b2:	49 89 85 40 00 00 00 	mov    %rax,0x40(%r13)
  4013b9:	4d 85 ff             	test   %r15,%r15
  4013bc:	0f 84 b0 17 00 00    	je     0x402b72
  4013c2:	49 ff cf             	dec    %r15
  4013c5:	48 ff c3             	inc    %rbx
  4013c8:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  4013cf:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  4013d6:	4d 85 ff             	test   %r15,%r15
  4013d9:	0f 84 ab 17 00 00    	je     0x402b8a
  4013df:	49 ff cf             	dec    %r15
  4013e2:	48 ff c3             	inc    %rbx
  4013e5:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  4013ec:	49 03 85 d8 00 00 00 	add    0xd8(%r13),%rax
  4013f3:	0f 80 a9 17 00 00    	jo     0x402ba2
  4013f9:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  401400:	4d 85 ff             	test   %r15,%r15
  401403:	0f 84 b1 17 00 00    	je     0x402bba
  401409:	49 ff cf             	dec    %r15
  40140c:	48 ff c3             	inc    %rbx
  40140f:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  401416:	49 3b 85 20 01 00 00 	cmp    0x120(%r13),%rax
  40141d:	0f 9e c0             	setle  %al
  401420:	48 0f b6 c0          	movzbq %al,%rax
  401424:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  40142b:	4d 85 ff             	test   %r15,%r15
  40142e:	0f 84 9e 17 00 00    	je     0x402bd2
  401434:	49 ff cf             	dec    %r15
  401437:	48 ff c3             	inc    %rbx
  40143a:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401441:	00 
  401442:	0f 85 05 00 00 00    	jne    0x40144d
  401448:	e9 e7 11 00 00       	jmp    0x402634
  40144d:	4d 85 ff             	test   %r15,%r15
  401450:	0f 84 94 17 00 00    	je     0x402bea
  401456:	49 ff cf             	dec    %r15
  401459:	48 ff c3             	inc    %rbx
  40145c:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401463:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  40146a:	0f 80 92 17 00 00    	jo     0x402c02
  401470:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401477:	4d 85 ff             	test   %r15,%r15
  40147a:	0f 84 9a 17 00 00    	je     0x402c1a
  401480:	49 ff cf             	dec    %r15
  401483:	48 ff c3             	inc    %rbx
  401486:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40148d:	49 8b 85 38 00 00 00 	mov    0x38(%r13),%rax
  401494:	49 89 02             	mov    %rax,(%r10)
  401497:	4d 85 ff             	test   %r15,%r15
  40149a:	0f 84 c2 17 00 00    	je     0x402c62
  4014a0:	49 ff cf             	dec    %r15
  4014a3:	48 ff c3             	inc    %rbx
  4014a6:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4014ad:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  4014b4:	0f 80 c0 17 00 00    	jo     0x402c7a
  4014ba:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4014c1:	4d 85 ff             	test   %r15,%r15
  4014c4:	0f 84 c8 17 00 00    	je     0x402c92
  4014ca:	49 ff cf             	dec    %r15
  4014cd:	48 ff c3             	inc    %rbx
  4014d0:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  4014d7:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  4014de:	49 89 02             	mov    %rax,(%r10)
  4014e1:	4d 85 ff             	test   %r15,%r15
  4014e4:	0f 84 f0 17 00 00    	je     0x402cda
  4014ea:	49 ff cf             	dec    %r15
  4014ed:	48 ff c3             	inc    %rbx
  4014f0:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  4014f7:	00 
  4014f8:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  4014ff:	ba 06 00 00 00       	mov    $0x6,%edx
  401504:	48 39 d0             	cmp    %rdx,%rax
  401507:	0f 85 e5 17 00 00    	jne    0x402cf2
  40150d:	4d 8b 9b 00 00 00 00 	mov    0x0(%r11),%r11
  401514:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  40151b:	49 8b bb 00 00 00 00 	mov    0x0(%r11),%rdi
  401522:	49 8b b3 08 00 00 00 	mov    0x8(%r11),%rsi
  401529:	49 8b 93 10 00 00 00 	mov    0x10(%r11),%rdx
  401530:	4d 8b 93 18 00 00 00 	mov    0x18(%r11),%r10
  401537:	4d 8b 83 20 00 00 00 	mov    0x20(%r11),%r8
  40153e:	4d 8b 8b 28 00 00 00 	mov    0x28(%r11),%r9
  401545:	0f 05                	syscall
  401547:	49 89 85 30 00 00 00 	mov    %rax,0x30(%r13)
  40154e:	4d 85 ff             	test   %r15,%r15
  401551:	0f 84 cb 17 00 00    	je     0x402d22
  401557:	49 ff cf             	dec    %r15
  40155a:	48 ff c3             	inc    %rbx
  40155d:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  401564:	49 3b 85 f8 00 00 00 	cmp    0xf8(%r13),%rax
  40156b:	0f 94 c0             	sete   %al
  40156e:	48 0f b6 c0          	movzbq %al,%rax
  401572:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401579:	4d 85 ff             	test   %r15,%r15
  40157c:	0f 84 b8 17 00 00    	je     0x402d3a
  401582:	49 ff cf             	dec    %r15
  401585:	48 ff c3             	inc    %rbx
  401588:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  40158f:	00 
  401590:	0f 85 40 fe ff ff    	jne    0x4013d6
  401596:	e9 00 00 00 00       	jmp    0x40159b
  40159b:	4d 85 ff             	test   %r15,%r15
  40159e:	0f 84 ae 17 00 00    	je     0x402d52
  4015a4:	49 ff cf             	dec    %r15
  4015a7:	48 ff c3             	inc    %rbx
  4015aa:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4015b1:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  4015b8:	0f 9f c0             	setg   %al
  4015bb:	48 0f b6 c0          	movzbq %al,%rax
  4015bf:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4015c6:	4d 85 ff             	test   %r15,%r15
  4015c9:	0f 84 9b 17 00 00    	je     0x402d6a
  4015cf:	49 ff cf             	dec    %r15
  4015d2:	48 ff c3             	inc    %rbx
  4015d5:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4015dc:	00 
  4015dd:	0f 85 05 00 00 00    	jne    0x4015e8
  4015e3:	e9 4c 10 00 00       	jmp    0x402634
  4015e8:	4d 85 ff             	test   %r15,%r15
  4015eb:	0f 84 91 17 00 00    	je     0x402d82
  4015f1:	49 ff cf             	dec    %r15
  4015f4:	48 ff c3             	inc    %rbx
  4015f7:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4015fe:	49 3b 85 40 00 00 00 	cmp    0x40(%r13),%rax
  401605:	0f 9e c0             	setle  %al
  401608:	48 0f b6 c0          	movzbq %al,%rax
  40160c:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401613:	4d 85 ff             	test   %r15,%r15
  401616:	0f 84 7e 17 00 00    	je     0x402d9a
  40161c:	49 ff cf             	dec    %r15
  40161f:	48 ff c3             	inc    %rbx
  401622:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401629:	00 
  40162a:	0f 85 05 00 00 00    	jne    0x401635
  401630:	e9 ff 0f 00 00       	jmp    0x402634
  401635:	4d 85 ff             	test   %r15,%r15
  401638:	0f 84 74 17 00 00    	je     0x402db2
  40163e:	49 ff cf             	dec    %r15
  401641:	48 ff c3             	inc    %rbx
  401644:	49 8b 85 38 00 00 00 	mov    0x38(%r13),%rax
  40164b:	49 03 85 30 00 00 00 	add    0x30(%r13),%rax
  401652:	0f 80 72 17 00 00    	jo     0x402dca
  401658:	49 89 85 38 00 00 00 	mov    %rax,0x38(%r13)
  40165f:	4d 85 ff             	test   %r15,%r15
  401662:	0f 84 7a 17 00 00    	je     0x402de2
  401668:	49 ff cf             	dec    %r15
  40166b:	48 ff c3             	inc    %rbx
  40166e:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  401675:	49 2b 85 30 00 00 00 	sub    0x30(%r13),%rax
  40167c:	0f 80 78 17 00 00    	jo     0x402dfa
  401682:	49 89 85 40 00 00 00 	mov    %rax,0x40(%r13)
  401689:	4d 85 ff             	test   %r15,%r15
  40168c:	0f 84 80 17 00 00    	je     0x402e12
  401692:	49 ff cf             	dec    %r15
  401695:	48 ff c3             	inc    %rbx
  401698:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  40169f:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  4016a6:	0f 9f c0             	setg   %al
  4016a9:	48 0f b6 c0          	movzbq %al,%rax
  4016ad:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4016b4:	4d 85 ff             	test   %r15,%r15
  4016b7:	0f 84 6d 17 00 00    	je     0x402e2a
  4016bd:	49 ff cf             	dec    %r15
  4016c0:	48 ff c3             	inc    %rbx
  4016c3:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4016ca:	00 
  4016cb:	0f 85 05 fd ff ff    	jne    0x4013d6
  4016d1:	e9 00 00 00 00       	jmp    0x4016d6
  4016d6:	4d 85 ff             	test   %r15,%r15
  4016d9:	0f 84 63 17 00 00    	je     0x402e42
  4016df:	49 ff cf             	dec    %r15
  4016e2:	48 ff c3             	inc    %rbx
  4016e5:	4d 8b 95 48 00 00 00 	mov    0x48(%r13),%r10
  4016ec:	49 8b 02             	mov    (%r10),%rax
  4016ef:	49 89 85 68 00 00 00 	mov    %rax,0x68(%r13)
  4016f6:	4d 85 ff             	test   %r15,%r15
  4016f9:	0f 84 8b 17 00 00    	je     0x402e8a
  4016ff:	49 ff cf             	dec    %r15
  401702:	48 ff c3             	inc    %rbx
  401705:	49 8b 85 48 00 00 00 	mov    0x48(%r13),%rax
  40170c:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  401713:	0f 80 89 17 00 00    	jo     0x402ea2
  401719:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401720:	4d 85 ff             	test   %r15,%r15
  401723:	0f 84 91 17 00 00    	je     0x402eba
  401729:	49 ff cf             	dec    %r15
  40172c:	48 ff c3             	inc    %rbx
  40172f:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401736:	49 8b 02             	mov    (%r10),%rax
  401739:	49 89 85 70 00 00 00 	mov    %rax,0x70(%r13)
  401740:	4d 85 ff             	test   %r15,%r15
  401743:	0f 84 b9 17 00 00    	je     0x402f02
  401749:	49 ff cf             	dec    %r15
  40174c:	48 ff c3             	inc    %rbx
  40174f:	49 8b 85 68 00 00 00 	mov    0x68(%r13),%rax
  401756:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  40175d:	0f 9d c0             	setge  %al
  401760:	48 0f b6 c0          	movzbq %al,%rax
  401764:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  40176b:	4d 85 ff             	test   %r15,%r15
  40176e:	0f 84 a6 17 00 00    	je     0x402f1a
  401774:	49 ff cf             	dec    %r15
  401777:	48 ff c3             	inc    %rbx
  40177a:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401781:	00 
  401782:	0f 85 05 00 00 00    	jne    0x40178d
  401788:	e9 a7 0e 00 00       	jmp    0x402634
  40178d:	4d 85 ff             	test   %r15,%r15
  401790:	0f 84 9c 17 00 00    	je     0x402f32
  401796:	49 ff cf             	dec    %r15
  401799:	48 ff c3             	inc    %rbx
  40179c:	49 8b 85 68 00 00 00 	mov    0x68(%r13),%rax
  4017a3:	49 3b 85 e8 00 00 00 	cmp    0xe8(%r13),%rax
  4017aa:	0f 9e c0             	setle  %al
  4017ad:	48 0f b6 c0          	movzbq %al,%rax
  4017b1:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4017b8:	4d 85 ff             	test   %r15,%r15
  4017bb:	0f 84 89 17 00 00    	je     0x402f4a
  4017c1:	49 ff cf             	dec    %r15
  4017c4:	48 ff c3             	inc    %rbx
  4017c7:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4017ce:	00 
  4017cf:	0f 85 05 00 00 00    	jne    0x4017da
  4017d5:	e9 5a 0e 00 00       	jmp    0x402634
  4017da:	4d 85 ff             	test   %r15,%r15
  4017dd:	0f 84 7f 17 00 00    	je     0x402f62
  4017e3:	49 ff cf             	dec    %r15
  4017e6:	48 ff c3             	inc    %rbx
  4017e9:	49 8b 85 70 00 00 00 	mov    0x70(%r13),%rax
  4017f0:	49 3b 85 d8 00 00 00 	cmp    0xd8(%r13),%rax
  4017f7:	0f 9d c0             	setge  %al
  4017fa:	48 0f b6 c0          	movzbq %al,%rax
  4017fe:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401805:	4d 85 ff             	test   %r15,%r15
  401808:	0f 84 6c 17 00 00    	je     0x402f7a
  40180e:	49 ff cf             	dec    %r15
  401811:	48 ff c3             	inc    %rbx
  401814:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  40181b:	00 
  40181c:	0f 85 05 00 00 00    	jne    0x401827
  401822:	e9 0d 0e 00 00       	jmp    0x402634
  401827:	4d 85 ff             	test   %r15,%r15
  40182a:	0f 84 62 17 00 00    	je     0x402f92
  401830:	49 ff cf             	dec    %r15
  401833:	48 ff c3             	inc    %rbx
  401836:	49 8b 85 70 00 00 00 	mov    0x70(%r13),%rax
  40183d:	49 3b 85 f0 00 00 00 	cmp    0xf0(%r13),%rax
  401844:	0f 9e c0             	setle  %al
  401847:	48 0f b6 c0          	movzbq %al,%rax
  40184b:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401852:	4d 85 ff             	test   %r15,%r15
  401855:	0f 84 4f 17 00 00    	je     0x402faa
  40185b:	49 ff cf             	dec    %r15
  40185e:	48 ff c3             	inc    %rbx
  401861:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401868:	00 
  401869:	0f 85 05 00 00 00    	jne    0x401874
  40186f:	e9 c0 0d 00 00       	jmp    0x402634
  401874:	4d 85 ff             	test   %r15,%r15
  401877:	0f 84 45 17 00 00    	je     0x402fc2
  40187d:	49 ff cf             	dec    %r15
  401880:	48 ff c3             	inc    %rbx
  401883:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  40188a:	49 8b 85 d8 00 00 00 	mov    0xd8(%r13),%rax
  401891:	49 89 02             	mov    %rax,(%r10)
  401894:	4d 85 ff             	test   %r15,%r15
  401897:	0f 84 6d 17 00 00    	je     0x40300a
  40189d:	49 ff cf             	dec    %r15
  4018a0:	48 ff c3             	inc    %rbx
  4018a3:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4018aa:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  4018b1:	0f 80 6b 17 00 00    	jo     0x403022
  4018b7:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4018be:	4d 85 ff             	test   %r15,%r15
  4018c1:	0f 84 73 17 00 00    	je     0x40303a
  4018c7:	49 ff cf             	dec    %r15
  4018ca:	48 ff c3             	inc    %rbx
  4018cd:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  4018d4:	49 8b 85 58 00 00 00 	mov    0x58(%r13),%rax
  4018db:	49 89 02             	mov    %rax,(%r10)
  4018de:	4d 85 ff             	test   %r15,%r15
  4018e1:	0f 84 9b 17 00 00    	je     0x403082
  4018e7:	49 ff cf             	dec    %r15
  4018ea:	48 ff c3             	inc    %rbx
  4018ed:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4018f4:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  4018fb:	0f 80 99 17 00 00    	jo     0x40309a
  401901:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401908:	4d 85 ff             	test   %r15,%r15
  40190b:	0f 84 a1 17 00 00    	je     0x4030b2
  401911:	49 ff cf             	dec    %r15
  401914:	48 ff c3             	inc    %rbx
  401917:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40191e:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401925:	49 89 02             	mov    %rax,(%r10)
  401928:	4d 85 ff             	test   %r15,%r15
  40192b:	0f 84 c9 17 00 00    	je     0x4030fa
  401931:	49 ff cf             	dec    %r15
  401934:	48 ff c3             	inc    %rbx
  401937:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  40193e:	00 
  40193f:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  401946:	ba 06 00 00 00       	mov    $0x6,%edx
  40194b:	48 39 d0             	cmp    %rdx,%rax
  40194e:	0f 85 be 17 00 00    	jne    0x403112
  401954:	4d 8b 9b 00 00 00 00 	mov    0x0(%r11),%r11
  40195b:	49 8b 85 00 01 00 00 	mov    0x100(%r13),%rax
  401962:	49 8b bb 00 00 00 00 	mov    0x0(%r11),%rdi
  401969:	49 8b b3 08 00 00 00 	mov    0x8(%r11),%rsi
  401970:	49 8b 93 10 00 00 00 	mov    0x10(%r11),%rdx
  401977:	4d 8b 93 18 00 00 00 	mov    0x18(%r11),%r10
  40197e:	4d 8b 83 20 00 00 00 	mov    0x20(%r11),%r8
  401985:	4d 8b 8b 28 00 00 00 	mov    0x28(%r11),%r9
  40198c:	0f 05                	syscall
  40198e:	49 89 85 30 00 00 00 	mov    %rax,0x30(%r13)
  401995:	4d 85 ff             	test   %r15,%r15
  401998:	0f 84 a4 17 00 00    	je     0x403142
  40199e:	49 ff cf             	dec    %r15
  4019a1:	48 ff c3             	inc    %rbx
  4019a4:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4019ab:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  4019b2:	0f 94 c0             	sete   %al
  4019b5:	48 0f b6 c0          	movzbq %al,%rax
  4019b9:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4019c0:	4d 85 ff             	test   %r15,%r15
  4019c3:	0f 84 91 17 00 00    	je     0x40315a
  4019c9:	49 ff cf             	dec    %r15
  4019cc:	48 ff c3             	inc    %rbx
  4019cf:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4019d6:	00 
  4019d7:	0f 85 05 00 00 00    	jne    0x4019e2
  4019dd:	e9 52 0c 00 00       	jmp    0x402634
  4019e2:	4d 85 ff             	test   %r15,%r15
  4019e5:	0f 84 87 17 00 00    	je     0x403172
  4019eb:	49 ff cf             	dec    %r15
  4019ee:	48 ff c3             	inc    %rbx
  4019f1:	49 8b 85 70 00 00 00 	mov    0x70(%r13),%rax
  4019f8:	49 89 85 78 00 00 00 	mov    %rax,0x78(%r13)
  4019ff:	4d 85 ff             	test   %r15,%r15
  401a02:	0f 84 82 17 00 00    	je     0x40318a
  401a08:	49 ff cf             	dec    %r15
  401a0b:	48 ff c3             	inc    %rbx
  401a0e:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401a15:	49 89 85 80 00 00 00 	mov    %rax,0x80(%r13)
  401a1c:	4d 85 ff             	test   %r15,%r15
  401a1f:	0f 84 7d 17 00 00    	je     0x4031a2
  401a25:	49 ff cf             	dec    %r15
  401a28:	48 ff c3             	inc    %rbx
  401a2b:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401a32:	49 89 85 88 00 00 00 	mov    %rax,0x88(%r13)
  401a39:	4d 85 ff             	test   %r15,%r15
  401a3c:	0f 84 78 17 00 00    	je     0x4031ba
  401a42:	49 ff cf             	dec    %r15
  401a45:	48 ff c3             	inc    %rbx
  401a48:	e9 07 0c 00 00       	jmp    0x402654
  401a4d:	4d 85 ff             	test   %r15,%r15
  401a50:	0f 84 7c 17 00 00    	je     0x4031d2
  401a56:	49 ff cf             	dec    %r15
  401a59:	48 ff c3             	inc    %rbx
  401a5c:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  401a63:	49 8b 85 d8 00 00 00 	mov    0xd8(%r13),%rax
  401a6a:	49 89 02             	mov    %rax,(%r10)
  401a6d:	4d 85 ff             	test   %r15,%r15
  401a70:	0f 84 a4 17 00 00    	je     0x40321a
  401a76:	49 ff cf             	dec    %r15
  401a79:	48 ff c3             	inc    %rbx
  401a7c:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401a83:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  401a8a:	0f 80 a2 17 00 00    	jo     0x403232
  401a90:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401a97:	4d 85 ff             	test   %r15,%r15
  401a9a:	0f 84 aa 17 00 00    	je     0x40324a
  401aa0:	49 ff cf             	dec    %r15
  401aa3:	48 ff c3             	inc    %rbx
  401aa6:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401aad:	49 8b 85 60 00 00 00 	mov    0x60(%r13),%rax
  401ab4:	49 89 02             	mov    %rax,(%r10)
  401ab7:	4d 85 ff             	test   %r15,%r15
  401aba:	0f 84 d2 17 00 00    	je     0x403292
  401ac0:	49 ff cf             	dec    %r15
  401ac3:	48 ff c3             	inc    %rbx
  401ac6:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401acd:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  401ad4:	0f 80 d0 17 00 00    	jo     0x4032aa
  401ada:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401ae1:	4d 85 ff             	test   %r15,%r15
  401ae4:	0f 84 d8 17 00 00    	je     0x4032c2
  401aea:	49 ff cf             	dec    %r15
  401aed:	48 ff c3             	inc    %rbx
  401af0:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401af7:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401afe:	49 89 02             	mov    %rax,(%r10)
  401b01:	4d 85 ff             	test   %r15,%r15
  401b04:	0f 84 00 18 00 00    	je     0x40330a
  401b0a:	49 ff cf             	dec    %r15
  401b0d:	48 ff c3             	inc    %rbx
  401b10:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401b17:	49 03 85 28 01 00 00 	add    0x128(%r13),%rax
  401b1e:	0f 80 fe 17 00 00    	jo     0x403322
  401b24:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401b2b:	4d 85 ff             	test   %r15,%r15
  401b2e:	0f 84 06 18 00 00    	je     0x40333a
  401b34:	49 ff cf             	dec    %r15
  401b37:	48 ff c3             	inc    %rbx
  401b3a:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401b41:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401b48:	49 89 02             	mov    %rax,(%r10)
  401b4b:	4d 85 ff             	test   %r15,%r15
  401b4e:	0f 84 2e 18 00 00    	je     0x403382
  401b54:	49 ff cf             	dec    %r15
  401b57:	48 ff c3             	inc    %rbx
  401b5a:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401b61:	49 03 85 30 01 00 00 	add    0x130(%r13),%rax
  401b68:	0f 80 2c 18 00 00    	jo     0x40339a
  401b6e:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401b75:	4d 85 ff             	test   %r15,%r15
  401b78:	0f 84 34 18 00 00    	je     0x4033b2
  401b7e:	49 ff cf             	dec    %r15
  401b81:	48 ff c3             	inc    %rbx
  401b84:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401b8b:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401b92:	49 89 02             	mov    %rax,(%r10)
  401b95:	4d 85 ff             	test   %r15,%r15
  401b98:	0f 84 5c 18 00 00    	je     0x4033fa
  401b9e:	49 ff cf             	dec    %r15
  401ba1:	48 ff c3             	inc    %rbx
  401ba4:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401bab:	49 03 85 38 01 00 00 	add    0x138(%r13),%rax
  401bb2:	0f 80 5a 18 00 00    	jo     0x403412
  401bb8:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401bbf:	4d 85 ff             	test   %r15,%r15
  401bc2:	0f 84 62 18 00 00    	je     0x40342a
  401bc8:	49 ff cf             	dec    %r15
  401bcb:	48 ff c3             	inc    %rbx
  401bce:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401bd5:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401bdc:	49 89 02             	mov    %rax,(%r10)
  401bdf:	4d 85 ff             	test   %r15,%r15
  401be2:	0f 84 8a 18 00 00    	je     0x403472
  401be8:	49 ff cf             	dec    %r15
  401beb:	48 ff c3             	inc    %rbx
  401bee:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  401bf5:	00 
  401bf6:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  401bfd:	ba 06 00 00 00       	mov    $0x6,%edx
  401c02:	48 39 d0             	cmp    %rdx,%rax
  401c05:	0f 85 7f 18 00 00    	jne    0x40348a
  401c0b:	4d 8b 9b 00 00 00 00 	mov    0x0(%r11),%r11
  401c12:	49 8b 85 00 01 00 00 	mov    0x100(%r13),%rax
  401c19:	49 8b bb 00 00 00 00 	mov    0x0(%r11),%rdi
  401c20:	49 8b b3 08 00 00 00 	mov    0x8(%r11),%rsi
  401c27:	49 8b 93 10 00 00 00 	mov    0x10(%r11),%rdx
  401c2e:	4d 8b 93 18 00 00 00 	mov    0x18(%r11),%r10
  401c35:	4d 8b 83 20 00 00 00 	mov    0x20(%r11),%r8
  401c3c:	4d 8b 8b 28 00 00 00 	mov    0x28(%r11),%r9
  401c43:	0f 05                	syscall
  401c45:	49 89 85 30 00 00 00 	mov    %rax,0x30(%r13)
  401c4c:	4d 85 ff             	test   %r15,%r15
  401c4f:	0f 84 65 18 00 00    	je     0x4034ba
  401c55:	49 ff cf             	dec    %r15
  401c58:	48 ff c3             	inc    %rbx
  401c5b:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  401c62:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401c69:	0f 94 c0             	sete   %al
  401c6c:	48 0f b6 c0          	movzbq %al,%rax
  401c70:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401c77:	4d 85 ff             	test   %r15,%r15
  401c7a:	0f 84 52 18 00 00    	je     0x4034d2
  401c80:	49 ff cf             	dec    %r15
  401c83:	48 ff c3             	inc    %rbx
  401c86:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401c8d:	00 
  401c8e:	0f 85 05 00 00 00    	jne    0x401c99
  401c94:	e9 9b 09 00 00       	jmp    0x402634
  401c99:	4d 85 ff             	test   %r15,%r15
  401c9c:	0f 84 48 18 00 00    	je     0x4034ea
  401ca2:	49 ff cf             	dec    %r15
  401ca5:	48 ff c3             	inc    %rbx
  401ca8:	4d 8b 95 58 00 00 00 	mov    0x58(%r13),%r10
  401caf:	49 8b 02             	mov    (%r10),%rax
  401cb2:	49 89 85 a0 00 00 00 	mov    %rax,0xa0(%r13)
  401cb9:	4d 85 ff             	test   %r15,%r15
  401cbc:	0f 84 70 18 00 00    	je     0x403532
  401cc2:	49 ff cf             	dec    %r15
  401cc5:	48 ff c3             	inc    %rbx
  401cc8:	49 8b 85 58 00 00 00 	mov    0x58(%r13),%rax
  401ccf:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  401cd6:	0f 80 6e 18 00 00    	jo     0x40354a
  401cdc:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401ce3:	4d 85 ff             	test   %r15,%r15
  401ce6:	0f 84 76 18 00 00    	je     0x403562
  401cec:	49 ff cf             	dec    %r15
  401cef:	48 ff c3             	inc    %rbx
  401cf2:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401cf9:	49 8b 02             	mov    (%r10),%rax
  401cfc:	49 89 85 a8 00 00 00 	mov    %rax,0xa8(%r13)
  401d03:	4d 85 ff             	test   %r15,%r15
  401d06:	0f 84 9e 18 00 00    	je     0x4035aa
  401d0c:	49 ff cf             	dec    %r15
  401d0f:	48 ff c3             	inc    %rbx
  401d12:	4d 8b 95 60 00 00 00 	mov    0x60(%r13),%r10
  401d19:	49 8b 02             	mov    (%r10),%rax
  401d1c:	49 89 85 b0 00 00 00 	mov    %rax,0xb0(%r13)
  401d23:	4d 85 ff             	test   %r15,%r15
  401d26:	0f 84 c6 18 00 00    	je     0x4035f2
  401d2c:	49 ff cf             	dec    %r15
  401d2f:	48 ff c3             	inc    %rbx
  401d32:	49 8b 85 60 00 00 00 	mov    0x60(%r13),%rax
  401d39:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  401d40:	0f 80 c4 18 00 00    	jo     0x40360a
  401d46:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401d4d:	4d 85 ff             	test   %r15,%r15
  401d50:	0f 84 cc 18 00 00    	je     0x403622
  401d56:	49 ff cf             	dec    %r15
  401d59:	48 ff c3             	inc    %rbx
  401d5c:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401d63:	49 8b 02             	mov    (%r10),%rax
  401d66:	49 89 85 b8 00 00 00 	mov    %rax,0xb8(%r13)
  401d6d:	4d 85 ff             	test   %r15,%r15
  401d70:	0f 84 f4 18 00 00    	je     0x40366a
  401d76:	49 ff cf             	dec    %r15
  401d79:	48 ff c3             	inc    %rbx
  401d7c:	49 8b 85 a8 00 00 00 	mov    0xa8(%r13),%rax
  401d83:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401d8a:	0f 9d c0             	setge  %al
  401d8d:	48 0f b6 c0          	movzbq %al,%rax
  401d91:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401d98:	4d 85 ff             	test   %r15,%r15
  401d9b:	0f 84 e1 18 00 00    	je     0x403682
  401da1:	49 ff cf             	dec    %r15
  401da4:	48 ff c3             	inc    %rbx
  401da7:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401dae:	00 
  401daf:	0f 85 05 00 00 00    	jne    0x401dba
  401db5:	e9 7a 08 00 00       	jmp    0x402634
  401dba:	4d 85 ff             	test   %r15,%r15
  401dbd:	0f 84 d7 18 00 00    	je     0x40369a
  401dc3:	49 ff cf             	dec    %r15
  401dc6:	48 ff c3             	inc    %rbx
  401dc9:	49 8b 85 a8 00 00 00 	mov    0xa8(%r13),%rax
  401dd0:	49 3b 85 08 01 00 00 	cmp    0x108(%r13),%rax
  401dd7:	0f 9c c0             	setl   %al
  401dda:	48 0f b6 c0          	movzbq %al,%rax
  401dde:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401de5:	4d 85 ff             	test   %r15,%r15
  401de8:	0f 84 c4 18 00 00    	je     0x4036b2
  401dee:	49 ff cf             	dec    %r15
  401df1:	48 ff c3             	inc    %rbx
  401df4:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401dfb:	00 
  401dfc:	0f 85 05 00 00 00    	jne    0x401e07
  401e02:	e9 2d 08 00 00       	jmp    0x402634
  401e07:	4d 85 ff             	test   %r15,%r15
  401e0a:	0f 84 ba 18 00 00    	je     0x4036ca
  401e10:	49 ff cf             	dec    %r15
  401e13:	48 ff c3             	inc    %rbx
  401e16:	49 8b 85 b8 00 00 00 	mov    0xb8(%r13),%rax
  401e1d:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401e24:	0f 9d c0             	setge  %al
  401e27:	48 0f b6 c0          	movzbq %al,%rax
  401e2b:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401e32:	4d 85 ff             	test   %r15,%r15
  401e35:	0f 84 a7 18 00 00    	je     0x4036e2
  401e3b:	49 ff cf             	dec    %r15
  401e3e:	48 ff c3             	inc    %rbx
  401e41:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401e48:	00 
  401e49:	0f 85 05 00 00 00    	jne    0x401e54
  401e4f:	e9 e0 07 00 00       	jmp    0x402634
  401e54:	4d 85 ff             	test   %r15,%r15
  401e57:	0f 84 9d 18 00 00    	je     0x4036fa
  401e5d:	49 ff cf             	dec    %r15
  401e60:	48 ff c3             	inc    %rbx
  401e63:	49 8b 85 b8 00 00 00 	mov    0xb8(%r13),%rax
  401e6a:	49 3b 85 08 01 00 00 	cmp    0x108(%r13),%rax
  401e71:	0f 9c c0             	setl   %al
  401e74:	48 0f b6 c0          	movzbq %al,%rax
  401e78:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401e7f:	4d 85 ff             	test   %r15,%r15
  401e82:	0f 84 8a 18 00 00    	je     0x403712
  401e88:	49 ff cf             	dec    %r15
  401e8b:	48 ff c3             	inc    %rbx
  401e8e:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401e95:	00 
  401e96:	0f 85 05 00 00 00    	jne    0x401ea1
  401e9c:	e9 93 07 00 00       	jmp    0x402634
  401ea1:	4d 85 ff             	test   %r15,%r15
  401ea4:	0f 84 80 18 00 00    	je     0x40372a
  401eaa:	49 ff cf             	dec    %r15
  401ead:	48 ff c3             	inc    %rbx
  401eb0:	49 8b 85 b0 00 00 00 	mov    0xb0(%r13),%rax
  401eb7:	49 2b 85 a0 00 00 00 	sub    0xa0(%r13),%rax
  401ebe:	0f 80 7e 18 00 00    	jo     0x403742
  401ec4:	49 89 85 c0 00 00 00 	mov    %rax,0xc0(%r13)
  401ecb:	4d 85 ff             	test   %r15,%r15
  401ece:	0f 84 86 18 00 00    	je     0x40375a
  401ed4:	49 ff cf             	dec    %r15
  401ed7:	48 ff c3             	inc    %rbx
  401eda:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  401ee1:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401ee8:	0f 9d c0             	setge  %al
  401eeb:	48 0f b6 c0          	movzbq %al,%rax
  401eef:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401ef6:	4d 85 ff             	test   %r15,%r15
  401ef9:	0f 84 73 18 00 00    	je     0x403772
  401eff:	49 ff cf             	dec    %r15
  401f02:	48 ff c3             	inc    %rbx
  401f05:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401f0c:	00 
  401f0d:	0f 85 05 00 00 00    	jne    0x401f18
  401f13:	e9 1c 07 00 00       	jmp    0x402634
  401f18:	4d 85 ff             	test   %r15,%r15
  401f1b:	0f 84 69 18 00 00    	je     0x40378a
  401f21:	49 ff cf             	dec    %r15
  401f24:	48 ff c3             	inc    %rbx
  401f27:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  401f2e:	49 0f af 85 08 01 00 	imul   0x108(%r13),%rax
  401f35:	00 
  401f36:	0f 80 66 18 00 00    	jo     0x4037a2
  401f3c:	49 89 85 c0 00 00 00 	mov    %rax,0xc0(%r13)
  401f43:	4d 85 ff             	test   %r15,%r15
  401f46:	0f 84 6e 18 00 00    	je     0x4037ba
  401f4c:	49 ff cf             	dec    %r15
  401f4f:	48 ff c3             	inc    %rbx
  401f52:	49 8b 85 b8 00 00 00 	mov    0xb8(%r13),%rax
  401f59:	49 2b 85 a8 00 00 00 	sub    0xa8(%r13),%rax
  401f60:	0f 80 6c 18 00 00    	jo     0x4037d2
  401f66:	49 89 85 c8 00 00 00 	mov    %rax,0xc8(%r13)
  401f6d:	4d 85 ff             	test   %r15,%r15
  401f70:	0f 84 74 18 00 00    	je     0x4037ea
  401f76:	49 ff cf             	dec    %r15
  401f79:	48 ff c3             	inc    %rbx
  401f7c:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  401f83:	49 03 85 c8 00 00 00 	add    0xc8(%r13),%rax
  401f8a:	0f 80 72 18 00 00    	jo     0x403802
  401f90:	49 89 85 c0 00 00 00 	mov    %rax,0xc0(%r13)
  401f97:	4d 85 ff             	test   %r15,%r15
  401f9a:	0f 84 7a 18 00 00    	je     0x40381a
  401fa0:	49 ff cf             	dec    %r15
  401fa3:	48 ff c3             	inc    %rbx
  401fa6:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  401fad:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401fb4:	0f 9d c0             	setge  %al
  401fb7:	48 0f b6 c0          	movzbq %al,%rax
  401fbb:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401fc2:	4d 85 ff             	test   %r15,%r15
  401fc5:	0f 84 67 18 00 00    	je     0x403832
  401fcb:	49 ff cf             	dec    %r15
  401fce:	48 ff c3             	inc    %rbx
  401fd1:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401fd8:	00 
  401fd9:	0f 85 05 00 00 00    	jne    0x401fe4
  401fdf:	e9 50 06 00 00       	jmp    0x402634
  401fe4:	4d 85 ff             	test   %r15,%r15
  401fe7:	0f 84 5d 18 00 00    	je     0x40384a
  401fed:	49 ff cf             	dec    %r15
  401ff0:	48 ff c3             	inc    %rbx
  401ff3:	4d 8b 95 50 00 00 00 	mov    0x50(%r13),%r10
  401ffa:	49 8b 85 88 00 00 00 	mov    0x88(%r13),%rax
  402001:	49 89 02             	mov    %rax,(%r10)
  402004:	4d 85 ff             	test   %r15,%r15
  402007:	0f 84 85 18 00 00    	je     0x403892
  40200d:	49 ff cf             	dec    %r15
  402010:	48 ff c3             	inc    %rbx
  402013:	49 8b 85 50 00 00 00 	mov    0x50(%r13),%rax
  40201a:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  402021:	0f 80 83 18 00 00    	jo     0x4038aa
  402027:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  40202e:	4d 85 ff             	test   %r15,%r15
  402031:	0f 84 8b 18 00 00    	je     0x4038c2
  402037:	49 ff cf             	dec    %r15
  40203a:	48 ff c3             	inc    %rbx
  40203d:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402044:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  40204b:	49 89 02             	mov    %rax,(%r10)
  40204e:	4d 85 ff             	test   %r15,%r15
  402051:	0f 84 b3 18 00 00    	je     0x40390a
  402057:	49 ff cf             	dec    %r15
  40205a:	48 ff c3             	inc    %rbx
  40205d:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  402064:	49 8b 85 d8 00 00 00 	mov    0xd8(%r13),%rax
  40206b:	49 89 02             	mov    %rax,(%r10)
  40206e:	4d 85 ff             	test   %r15,%r15
  402071:	0f 84 db 18 00 00    	je     0x403952
  402077:	49 ff cf             	dec    %r15
  40207a:	48 ff c3             	inc    %rbx
  40207d:	49 8b 85 50 00 00 00 	mov    0x50(%r13),%rax
  402084:	49 89 85 38 00 00 00 	mov    %rax,0x38(%r13)
  40208b:	4d 85 ff             	test   %r15,%r15
  40208e:	0f 84 d6 18 00 00    	je     0x40396a
  402094:	49 ff cf             	dec    %r15
  402097:	48 ff c3             	inc    %rbx
  40209a:	49 8b 85 e0 00 00 00 	mov    0xe0(%r13),%rax
  4020a1:	49 89 85 40 00 00 00 	mov    %rax,0x40(%r13)
  4020a8:	4d 85 ff             	test   %r15,%r15
  4020ab:	0f 84 d1 18 00 00    	je     0x403982
  4020b1:	49 ff cf             	dec    %r15
  4020b4:	48 ff c3             	inc    %rbx
  4020b7:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  4020be:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  4020c5:	4d 85 ff             	test   %r15,%r15
  4020c8:	0f 84 cc 18 00 00    	je     0x40399a
  4020ce:	49 ff cf             	dec    %r15
  4020d1:	48 ff c3             	inc    %rbx
  4020d4:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  4020db:	49 03 85 d8 00 00 00 	add    0xd8(%r13),%rax
  4020e2:	0f 80 ca 18 00 00    	jo     0x4039b2
  4020e8:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  4020ef:	4d 85 ff             	test   %r15,%r15
  4020f2:	0f 84 d2 18 00 00    	je     0x4039ca
  4020f8:	49 ff cf             	dec    %r15
  4020fb:	48 ff c3             	inc    %rbx
  4020fe:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  402105:	49 3b 85 20 01 00 00 	cmp    0x120(%r13),%rax
  40210c:	0f 9e c0             	setle  %al
  40210f:	48 0f b6 c0          	movzbq %al,%rax
  402113:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  40211a:	4d 85 ff             	test   %r15,%r15
  40211d:	0f 84 bf 18 00 00    	je     0x4039e2
  402123:	49 ff cf             	dec    %r15
  402126:	48 ff c3             	inc    %rbx
  402129:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402130:	00 
  402131:	0f 85 05 00 00 00    	jne    0x40213c
  402137:	e9 f8 04 00 00       	jmp    0x402634
  40213c:	4d 85 ff             	test   %r15,%r15
  40213f:	0f 84 b5 18 00 00    	je     0x4039fa
  402145:	49 ff cf             	dec    %r15
  402148:	48 ff c3             	inc    %rbx
  40214b:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402152:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  402159:	0f 80 b3 18 00 00    	jo     0x403a12
  40215f:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402166:	4d 85 ff             	test   %r15,%r15
  402169:	0f 84 bb 18 00 00    	je     0x403a2a
  40216f:	49 ff cf             	dec    %r15
  402172:	48 ff c3             	inc    %rbx
  402175:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40217c:	49 8b 85 38 00 00 00 	mov    0x38(%r13),%rax
  402183:	49 89 02             	mov    %rax,(%r10)
  402186:	4d 85 ff             	test   %r15,%r15
  402189:	0f 84 e3 18 00 00    	je     0x403a72
  40218f:	49 ff cf             	dec    %r15
  402192:	48 ff c3             	inc    %rbx
  402195:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  40219c:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  4021a3:	0f 80 e1 18 00 00    	jo     0x403a8a
  4021a9:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4021b0:	4d 85 ff             	test   %r15,%r15
  4021b3:	0f 84 e9 18 00 00    	je     0x403aa2
  4021b9:	49 ff cf             	dec    %r15
  4021bc:	48 ff c3             	inc    %rbx
  4021bf:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  4021c6:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  4021cd:	49 89 02             	mov    %rax,(%r10)
  4021d0:	4d 85 ff             	test   %r15,%r15
  4021d3:	0f 84 11 19 00 00    	je     0x403aea
  4021d9:	49 ff cf             	dec    %r15
  4021dc:	48 ff c3             	inc    %rbx
  4021df:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  4021e6:	00 
  4021e7:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  4021ee:	ba 06 00 00 00       	mov    $0x6,%edx
  4021f3:	48 39 d0             	cmp    %rdx,%rax
  4021f6:	0f 85 06 19 00 00    	jne    0x403b02
  4021fc:	4d 8b 9b 00 00 00 00 	mov    0x0(%r11),%r11
  402203:	49 8b 85 d8 00 00 00 	mov    0xd8(%r13),%rax
  40220a:	49 8b bb 00 00 00 00 	mov    0x0(%r11),%rdi
  402211:	49 8b b3 08 00 00 00 	mov    0x8(%r11),%rsi
  402218:	49 8b 93 10 00 00 00 	mov    0x10(%r11),%rdx
  40221f:	4d 8b 93 18 00 00 00 	mov    0x18(%r11),%r10
  402226:	4d 8b 83 20 00 00 00 	mov    0x20(%r11),%r8
  40222d:	4d 8b 8b 28 00 00 00 	mov    0x28(%r11),%r9
  402234:	0f 05                	syscall
  402236:	49 89 85 30 00 00 00 	mov    %rax,0x30(%r13)
  40223d:	4d 85 ff             	test   %r15,%r15
  402240:	0f 84 ec 18 00 00    	je     0x403b32
  402246:	49 ff cf             	dec    %r15
  402249:	48 ff c3             	inc    %rbx
  40224c:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  402253:	49 3b 85 f8 00 00 00 	cmp    0xf8(%r13),%rax
  40225a:	0f 94 c0             	sete   %al
  40225d:	48 0f b6 c0          	movzbq %al,%rax
  402261:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  402268:	4d 85 ff             	test   %r15,%r15
  40226b:	0f 84 d9 18 00 00    	je     0x403b4a
  402271:	49 ff cf             	dec    %r15
  402274:	48 ff c3             	inc    %rbx
  402277:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  40227e:	00 
  40227f:	0f 85 40 fe ff ff    	jne    0x4020c5
  402285:	e9 00 00 00 00       	jmp    0x40228a
  40228a:	4d 85 ff             	test   %r15,%r15
  40228d:	0f 84 cf 18 00 00    	je     0x403b62
  402293:	49 ff cf             	dec    %r15
  402296:	48 ff c3             	inc    %rbx
  402299:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4022a0:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  4022a7:	0f 9f c0             	setg   %al
  4022aa:	48 0f b6 c0          	movzbq %al,%rax
  4022ae:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4022b5:	4d 85 ff             	test   %r15,%r15
  4022b8:	0f 84 bc 18 00 00    	je     0x403b7a
  4022be:	49 ff cf             	dec    %r15
  4022c1:	48 ff c3             	inc    %rbx
  4022c4:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4022cb:	00 
  4022cc:	0f 85 05 00 00 00    	jne    0x4022d7
  4022d2:	e9 5d 03 00 00       	jmp    0x402634
  4022d7:	4d 85 ff             	test   %r15,%r15
  4022da:	0f 84 b2 18 00 00    	je     0x403b92
  4022e0:	49 ff cf             	dec    %r15
  4022e3:	48 ff c3             	inc    %rbx
  4022e6:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4022ed:	49 3b 85 40 00 00 00 	cmp    0x40(%r13),%rax
  4022f4:	0f 9e c0             	setle  %al
  4022f7:	48 0f b6 c0          	movzbq %al,%rax
  4022fb:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  402302:	4d 85 ff             	test   %r15,%r15
  402305:	0f 84 9f 18 00 00    	je     0x403baa
  40230b:	49 ff cf             	dec    %r15
  40230e:	48 ff c3             	inc    %rbx
  402311:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402318:	00 
  402319:	0f 85 05 00 00 00    	jne    0x402324
  40231f:	e9 10 03 00 00       	jmp    0x402634
  402324:	4d 85 ff             	test   %r15,%r15
  402327:	0f 84 95 18 00 00    	je     0x403bc2
  40232d:	49 ff cf             	dec    %r15
  402330:	48 ff c3             	inc    %rbx
  402333:	49 8b 85 38 00 00 00 	mov    0x38(%r13),%rax
  40233a:	49 03 85 30 00 00 00 	add    0x30(%r13),%rax
  402341:	0f 80 93 18 00 00    	jo     0x403bda
  402347:	49 89 85 38 00 00 00 	mov    %rax,0x38(%r13)
  40234e:	4d 85 ff             	test   %r15,%r15
  402351:	0f 84 9b 18 00 00    	je     0x403bf2
  402357:	49 ff cf             	dec    %r15
  40235a:	48 ff c3             	inc    %rbx
  40235d:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  402364:	49 2b 85 30 00 00 00 	sub    0x30(%r13),%rax
  40236b:	0f 80 99 18 00 00    	jo     0x403c0a
  402371:	49 89 85 40 00 00 00 	mov    %rax,0x40(%r13)
  402378:	4d 85 ff             	test   %r15,%r15
  40237b:	0f 84 a1 18 00 00    	je     0x403c22
  402381:	49 ff cf             	dec    %r15
  402384:	48 ff c3             	inc    %rbx
  402387:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  40238e:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  402395:	0f 9f c0             	setg   %al
  402398:	48 0f b6 c0          	movzbq %al,%rax
  40239c:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4023a3:	4d 85 ff             	test   %r15,%r15
  4023a6:	0f 84 8e 18 00 00    	je     0x403c3a
  4023ac:	49 ff cf             	dec    %r15
  4023af:	48 ff c3             	inc    %rbx
  4023b2:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4023b9:	00 
  4023ba:	0f 85 05 fd ff ff    	jne    0x4020c5
  4023c0:	e9 00 00 00 00       	jmp    0x4023c5
  4023c5:	4d 85 ff             	test   %r15,%r15
  4023c8:	0f 84 84 18 00 00    	je     0x403c52
  4023ce:	49 ff cf             	dec    %r15
  4023d1:	48 ff c3             	inc    %rbx
  4023d4:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  4023db:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  4023e2:	49 89 02             	mov    %rax,(%r10)
  4023e5:	4d 85 ff             	test   %r15,%r15
  4023e8:	0f 84 ac 18 00 00    	je     0x403c9a
  4023ee:	49 ff cf             	dec    %r15
  4023f1:	48 ff c3             	inc    %rbx
  4023f4:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4023fb:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  402402:	0f 80 aa 18 00 00    	jo     0x403cb2
  402408:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  40240f:	4d 85 ff             	test   %r15,%r15
  402412:	0f 84 b2 18 00 00    	je     0x403cca
  402418:	49 ff cf             	dec    %r15
  40241b:	48 ff c3             	inc    %rbx
  40241e:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402425:	49 8b 85 48 00 00 00 	mov    0x48(%r13),%rax
  40242c:	49 89 02             	mov    %rax,(%r10)
  40242f:	4d 85 ff             	test   %r15,%r15
  402432:	0f 84 da 18 00 00    	je     0x403d12
  402438:	49 ff cf             	dec    %r15
  40243b:	48 ff c3             	inc    %rbx
  40243e:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402445:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  40244c:	0f 80 d8 18 00 00    	jo     0x403d2a
  402452:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402459:	4d 85 ff             	test   %r15,%r15
  40245c:	0f 84 e0 18 00 00    	je     0x403d42
  402462:	49 ff cf             	dec    %r15
  402465:	48 ff c3             	inc    %rbx
  402468:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40246f:	49 8b 85 d8 00 00 00 	mov    0xd8(%r13),%rax
  402476:	49 89 02             	mov    %rax,(%r10)
  402479:	4d 85 ff             	test   %r15,%r15
  40247c:	0f 84 08 19 00 00    	je     0x403d8a
  402482:	49 ff cf             	dec    %r15
  402485:	48 ff c3             	inc    %rbx
  402488:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  40248f:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  402496:	4d 85 ff             	test   %r15,%r15
  402499:	0f 84 03 19 00 00    	je     0x403da2
  40249f:	49 ff cf             	dec    %r15
  4024a2:	48 ff c3             	inc    %rbx
  4024a5:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  4024ac:	49 03 85 d8 00 00 00 	add    0xd8(%r13),%rax
  4024b3:	0f 80 01 19 00 00    	jo     0x403dba
  4024b9:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  4024c0:	4d 85 ff             	test   %r15,%r15
  4024c3:	0f 84 09 19 00 00    	je     0x403dd2
  4024c9:	49 ff cf             	dec    %r15
  4024cc:	48 ff c3             	inc    %rbx
  4024cf:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  4024d6:	49 3b 85 20 01 00 00 	cmp    0x120(%r13),%rax
  4024dd:	0f 9e c0             	setle  %al
  4024e0:	48 0f b6 c0          	movzbq %al,%rax
  4024e4:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4024eb:	4d 85 ff             	test   %r15,%r15
  4024ee:	0f 84 f6 18 00 00    	je     0x403dea
  4024f4:	49 ff cf             	dec    %r15
  4024f7:	48 ff c3             	inc    %rbx
  4024fa:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402501:	00 
  402502:	0f 85 05 00 00 00    	jne    0x40250d
  402508:	e9 27 01 00 00       	jmp    0x402634
  40250d:	4d 85 ff             	test   %r15,%r15
  402510:	0f 84 ec 18 00 00    	je     0x403e02
  402516:	49 ff cf             	dec    %r15
  402519:	48 ff c3             	inc    %rbx
  40251c:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  402523:	00 
  402524:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  40252b:	ba 06 00 00 00       	mov    $0x6,%edx
  402530:	48 39 d0             	cmp    %rdx,%rax
  402533:	0f 85 e1 18 00 00    	jne    0x403e1a
  402539:	4d 8b 9b 00 00 00 00 	mov    0x0(%r11),%r11
  402540:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  402547:	49 8b bb 00 00 00 00 	mov    0x0(%r11),%rdi
  40254e:	49 8b b3 08 00 00 00 	mov    0x8(%r11),%rsi
  402555:	49 8b 93 10 00 00 00 	mov    0x10(%r11),%rdx
  40255c:	4d 8b 93 18 00 00 00 	mov    0x18(%r11),%r10
  402563:	4d 8b 83 20 00 00 00 	mov    0x20(%r11),%r8
  40256a:	4d 8b 8b 28 00 00 00 	mov    0x28(%r11),%r9
  402571:	0f 05                	syscall
  402573:	49 89 85 30 00 00 00 	mov    %rax,0x30(%r13)
  40257a:	4d 85 ff             	test   %r15,%r15
  40257d:	0f 84 c7 18 00 00    	je     0x403e4a
  402583:	49 ff cf             	dec    %r15
  402586:	48 ff c3             	inc    %rbx
  402589:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  402590:	49 3b 85 f8 00 00 00 	cmp    0xf8(%r13),%rax
  402597:	0f 94 c0             	sete   %al
  40259a:	48 0f b6 c0          	movzbq %al,%rax
  40259e:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4025a5:	4d 85 ff             	test   %r15,%r15
  4025a8:	0f 84 b4 18 00 00    	je     0x403e62
  4025ae:	49 ff cf             	dec    %r15
  4025b1:	48 ff c3             	inc    %rbx
  4025b4:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4025bb:	00 
  4025bc:	0f 85 d4 fe ff ff    	jne    0x402496
  4025c2:	e9 00 00 00 00       	jmp    0x4025c7
  4025c7:	4d 85 ff             	test   %r15,%r15
  4025ca:	0f 84 aa 18 00 00    	je     0x403e7a
  4025d0:	49 ff cf             	dec    %r15
  4025d3:	48 ff c3             	inc    %rbx
  4025d6:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4025dd:	49 3b 85 d8 00 00 00 	cmp    0xd8(%r13),%rax
  4025e4:	0f 94 c0             	sete   %al
  4025e7:	48 0f b6 c0          	movzbq %al,%rax
  4025eb:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4025f2:	4d 85 ff             	test   %r15,%r15
  4025f5:	0f 84 97 18 00 00    	je     0x403e92
  4025fb:	49 ff cf             	dec    %r15
  4025fe:	48 ff c3             	inc    %rbx
  402601:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402608:	00 
  402609:	0f 85 05 00 00 00    	jne    0x402614
  40260f:	e9 20 00 00 00       	jmp    0x402634
  402614:	4d 85 ff             	test   %r15,%r15
  402617:	0f 84 8d 18 00 00    	je     0x403eaa
  40261d:	49 ff cf             	dec    %r15
  402620:	48 ff c3             	inc    %rbx
  402623:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  40262a:	49 89 44 24 50       	mov    %rax,0x50(%r12)
  40262f:	e9 52 01 00 00       	jmp    0x402786
  402634:	4d 85 ff             	test   %r15,%r15
  402637:	0f 84 85 18 00 00    	je     0x403ec2
  40263d:	49 ff cf             	dec    %r15
  402640:	48 ff c3             	inc    %rbx
  402643:	49 8b 85 40 01 00 00 	mov    0x140(%r13),%rax
  40264a:	49 89 44 24 50       	mov    %rax,0x50(%r12)
  40264f:	e9 32 01 00 00       	jmp    0x402786
  402654:	4d 85 ff             	test   %r15,%r15
  402657:	0f 84 7d 18 00 00    	je     0x403eda
  40265d:	49 ff cf             	dec    %r15
  402660:	48 ff c3             	inc    %rbx
  402663:	49 8b 85 80 00 00 00 	mov    0x80(%r13),%rax
  40266a:	49 3b 85 68 00 00 00 	cmp    0x68(%r13),%rax
  402671:	0f 9c c0             	setl   %al
  402674:	48 0f b6 c0          	movzbq %al,%rax
  402678:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  40267f:	4d 85 ff             	test   %r15,%r15
  402682:	0f 84 6a 18 00 00    	je     0x403ef2
  402688:	49 ff cf             	dec    %r15
  40268b:	48 ff c3             	inc    %rbx
  40268e:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402695:	00 
  402696:	0f 85 05 00 00 00    	jne    0x4026a1
  40269c:	e9 b4 00 00 00       	jmp    0x402755
  4026a1:	4d 85 ff             	test   %r15,%r15
  4026a4:	0f 84 60 18 00 00    	je     0x403f0a
  4026aa:	49 ff cf             	dec    %r15
  4026ad:	48 ff c3             	inc    %rbx
  4026b0:	49 8b 85 78 00 00 00 	mov    0x78(%r13),%rax
  4026b7:	49 0f af 85 90 00 00 	imul   0x90(%r13),%rax
  4026be:	00 
  4026bf:	0f 80 5d 18 00 00    	jo     0x403f22
  4026c5:	49 89 85 78 00 00 00 	mov    %rax,0x78(%r13)
  4026cc:	4d 85 ff             	test   %r15,%r15
  4026cf:	0f 84 65 18 00 00    	je     0x403f3a
  4026d5:	49 ff cf             	dec    %r15
  4026d8:	48 ff c3             	inc    %rbx
  4026db:	49 8b 85 78 00 00 00 	mov    0x78(%r13),%rax
  4026e2:	49 8b 8d 98 00 00 00 	mov    0x98(%r13),%rcx
  4026e9:	48 85 c9             	test   %rcx,%rcx
  4026ec:	0f 84 78 18 00 00    	je     0x403f6a
  4026f2:	48 83 f9 ff          	cmp    $0xffffffffffffffff,%rcx
  4026f6:	75 13                	jne    0x40270b
  4026f8:	49 ba 00 00 00 00 00 	movabs $0x8000000000000000,%r10
  4026ff:	00 00 80 
  402702:	4c 39 d0             	cmp    %r10,%rax
  402705:	0f 84 47 18 00 00    	je     0x403f52
  40270b:	48 99                	cqto
  40270d:	48 f7 f9             	idiv   %rcx
  402710:	49 89 95 78 00 00 00 	mov    %rdx,0x78(%r13)
  402717:	4d 85 ff             	test   %r15,%r15
  40271a:	0f 84 62 18 00 00    	je     0x403f82
  402720:	49 ff cf             	dec    %r15
  402723:	48 ff c3             	inc    %rbx
  402726:	49 8b 85 80 00 00 00 	mov    0x80(%r13),%rax
  40272d:	49 03 85 d8 00 00 00 	add    0xd8(%r13),%rax
  402734:	0f 80 60 18 00 00    	jo     0x403f9a
  40273a:	49 89 85 80 00 00 00 	mov    %rax,0x80(%r13)
  402741:	4d 85 ff             	test   %r15,%r15
  402744:	0f 84 68 18 00 00    	je     0x403fb2
  40274a:	49 ff cf             	dec    %r15
  40274d:	48 ff c3             	inc    %rbx
  402750:	e9 ff fe ff ff       	jmp    0x402654
  402755:	4d 85 ff             	test   %r15,%r15
  402758:	0f 84 6c 18 00 00    	je     0x403fca
  40275e:	49 ff cf             	dec    %r15
  402761:	48 ff c3             	inc    %rbx
  402764:	49 8b 85 78 00 00 00 	mov    0x78(%r13),%rax
  40276b:	49 89 85 88 00 00 00 	mov    %rax,0x88(%r13)
  402772:	4d 85 ff             	test   %r15,%r15
  402775:	0f 84 67 18 00 00    	je     0x403fe2
  40277b:	49 ff cf             	dec    %r15
  40277e:	48 ff c3             	inc    %rbx
  402781:	e9 c7 f2 ff ff       	jmp    0x401a4d
  402786:	4d 89 7c 24 10       	mov    %r15,0x10(%r12)
  40278b:	49 89 5c 24 18       	mov    %rbx,0x18(%r12)
  402790:	41 5f                	pop    %r15
  402792:	41 5e                	pop    %r14
  402794:	41 5d                	pop    %r13
  402796:	41 5c                	pop    %r12
  402798:	5b                   	pop    %rbx
  402799:	c3                   	ret
  40279a:	b8 00 00 00 00       	mov    $0x0,%eax
  40279f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4027a4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4027ab:	00 00 
  4027ad:	e9 d4 ff ff ff       	jmp    0x402786
  4027b2:	b8 01 00 00 00       	mov    $0x1,%eax
  4027b7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4027bc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4027c3:	00 00 
  4027c5:	e9 bc ff ff ff       	jmp    0x402786
  4027ca:	b8 02 00 00 00       	mov    $0x2,%eax
  4027cf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4027d4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4027db:	00 00 
  4027dd:	e9 a4 ff ff ff       	jmp    0x402786
  4027e2:	b8 03 00 00 00       	mov    $0x3,%eax
  4027e7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4027ec:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4027f3:	00 00 
  4027f5:	e9 8c ff ff ff       	jmp    0x402786
  4027fa:	b8 04 00 00 00       	mov    $0x4,%eax
  4027ff:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402804:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40280b:	00 00 
  40280d:	e9 74 ff ff ff       	jmp    0x402786
  402812:	b8 05 00 00 00       	mov    $0x5,%eax
  402817:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40281c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402823:	00 00 
  402825:	e9 5c ff ff ff       	jmp    0x402786
  40282a:	b8 06 00 00 00       	mov    $0x6,%eax
  40282f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402834:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40283b:	00 00 
  40283d:	e9 44 ff ff ff       	jmp    0x402786
  402842:	b8 07 00 00 00       	mov    $0x7,%eax
  402847:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40284c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402853:	00 00 
  402855:	e9 2c ff ff ff       	jmp    0x402786
  40285a:	b8 08 00 00 00       	mov    $0x8,%eax
  40285f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402864:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40286b:	00 00 
  40286d:	e9 14 ff ff ff       	jmp    0x402786
  402872:	b8 09 00 00 00       	mov    $0x9,%eax
  402877:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40287c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402883:	00 00 
  402885:	e9 fc fe ff ff       	jmp    0x402786
  40288a:	b8 0a 00 00 00       	mov    $0xa,%eax
  40288f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402894:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40289b:	00 00 
  40289d:	e9 e4 fe ff ff       	jmp    0x402786
  4028a2:	b8 0b 00 00 00       	mov    $0xb,%eax
  4028a7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4028ac:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4028b3:	00 00 
  4028b5:	e9 cc fe ff ff       	jmp    0x402786
  4028ba:	b8 0c 00 00 00       	mov    $0xc,%eax
  4028bf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4028c4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4028cb:	00 00 
  4028cd:	e9 b4 fe ff ff       	jmp    0x402786
  4028d2:	b8 0d 00 00 00       	mov    $0xd,%eax
  4028d7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4028dc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4028e3:	00 00 
  4028e5:	e9 9c fe ff ff       	jmp    0x402786
  4028ea:	b8 0e 00 00 00       	mov    $0xe,%eax
  4028ef:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4028f4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4028fb:	00 00 
  4028fd:	e9 84 fe ff ff       	jmp    0x402786
  402902:	b8 0f 00 00 00       	mov    $0xf,%eax
  402907:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40290c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402913:	00 00 
  402915:	e9 6c fe ff ff       	jmp    0x402786
  40291a:	b8 10 00 00 00       	mov    $0x10,%eax
  40291f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402924:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40292b:	00 00 
  40292d:	e9 54 fe ff ff       	jmp    0x402786
  402932:	b8 11 00 00 00       	mov    $0x11,%eax
  402937:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40293c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402943:	00 00 
  402945:	e9 3c fe ff ff       	jmp    0x402786
  40294a:	b8 12 00 00 00       	mov    $0x12,%eax
  40294f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402954:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40295b:	00 00 
  40295d:	e9 24 fe ff ff       	jmp    0x402786
  402962:	b8 13 00 00 00       	mov    $0x13,%eax
  402967:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40296c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402973:	00 00 
  402975:	e9 0c fe ff ff       	jmp    0x402786
  40297a:	b8 14 00 00 00       	mov    $0x14,%eax
  40297f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402984:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40298b:	00 00 
  40298d:	e9 f4 fd ff ff       	jmp    0x402786
  402992:	b8 15 00 00 00       	mov    $0x15,%eax
  402997:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40299c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4029a3:	00 00 
  4029a5:	e9 dc fd ff ff       	jmp    0x402786
  4029aa:	b8 15 00 00 00       	mov    $0x15,%eax
  4029af:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4029b4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4029bb:	00 00 
  4029bd:	e9 c4 fd ff ff       	jmp    0x402786
  4029c2:	b8 15 00 00 00       	mov    $0x15,%eax
  4029c7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4029cc:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4029d3:	00 00 
  4029d5:	e9 ac fd ff ff       	jmp    0x402786
  4029da:	b8 16 00 00 00       	mov    $0x16,%eax
  4029df:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4029e4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4029eb:	00 00 
  4029ed:	e9 94 fd ff ff       	jmp    0x402786
  4029f2:	b8 16 00 00 00       	mov    $0x16,%eax
  4029f7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4029fc:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  402a03:	00 00 
  402a05:	e9 7c fd ff ff       	jmp    0x402786
  402a0a:	b8 17 00 00 00       	mov    $0x17,%eax
  402a0f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402a14:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402a1b:	00 00 
  402a1d:	e9 64 fd ff ff       	jmp    0x402786
  402a22:	b8 17 00 00 00       	mov    $0x17,%eax
  402a27:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402a2c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  402a33:	00 00 
  402a35:	e9 4c fd ff ff       	jmp    0x402786
  402a3a:	b8 17 00 00 00       	mov    $0x17,%eax
  402a3f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402a44:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  402a4b:	00 00 
  402a4d:	e9 34 fd ff ff       	jmp    0x402786
  402a52:	b8 18 00 00 00       	mov    $0x18,%eax
  402a57:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402a5c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402a63:	00 00 
  402a65:	e9 1c fd ff ff       	jmp    0x402786
  402a6a:	b8 18 00 00 00       	mov    $0x18,%eax
  402a6f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402a74:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  402a7b:	00 00 
  402a7d:	e9 04 fd ff ff       	jmp    0x402786
  402a82:	b8 19 00 00 00       	mov    $0x19,%eax
  402a87:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402a8c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402a93:	00 00 
  402a95:	e9 ec fc ff ff       	jmp    0x402786
  402a9a:	b8 19 00 00 00       	mov    $0x19,%eax
  402a9f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402aa4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  402aab:	00 00 
  402aad:	e9 d4 fc ff ff       	jmp    0x402786
  402ab2:	b8 19 00 00 00       	mov    $0x19,%eax
  402ab7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402abc:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  402ac3:	00 00 
  402ac5:	e9 bc fc ff ff       	jmp    0x402786
  402aca:	b8 1a 00 00 00       	mov    $0x1a,%eax
  402acf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402ad4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402adb:	00 00 
  402add:	e9 a4 fc ff ff       	jmp    0x402786
  402ae2:	b8 1a 00 00 00       	mov    $0x1a,%eax
  402ae7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402aec:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  402af3:	00 00 
  402af5:	e9 8c fc ff ff       	jmp    0x402786
  402afa:	b8 1b 00 00 00       	mov    $0x1b,%eax
  402aff:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402b04:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402b0b:	00 00 
  402b0d:	e9 74 fc ff ff       	jmp    0x402786
  402b12:	b8 1b 00 00 00       	mov    $0x1b,%eax
  402b17:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402b1c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  402b23:	00 00 
  402b25:	e9 5c fc ff ff       	jmp    0x402786
  402b2a:	b8 1b 00 00 00       	mov    $0x1b,%eax
  402b2f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402b34:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  402b3b:	00 00 
  402b3d:	e9 44 fc ff ff       	jmp    0x402786
  402b42:	b8 1c 00 00 00       	mov    $0x1c,%eax
  402b47:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402b4c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402b53:	00 00 
  402b55:	e9 2c fc ff ff       	jmp    0x402786
  402b5a:	b8 1d 00 00 00       	mov    $0x1d,%eax
  402b5f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402b64:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402b6b:	00 00 
  402b6d:	e9 14 fc ff ff       	jmp    0x402786
  402b72:	b8 1e 00 00 00       	mov    $0x1e,%eax
  402b77:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402b7c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402b83:	00 00 
  402b85:	e9 fc fb ff ff       	jmp    0x402786
  402b8a:	b8 1f 00 00 00       	mov    $0x1f,%eax
  402b8f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402b94:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402b9b:	00 00 
  402b9d:	e9 e4 fb ff ff       	jmp    0x402786
  402ba2:	b8 1f 00 00 00       	mov    $0x1f,%eax
  402ba7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402bac:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  402bb3:	00 00 
  402bb5:	e9 cc fb ff ff       	jmp    0x402786
  402bba:	b8 20 00 00 00       	mov    $0x20,%eax
  402bbf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402bc4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402bcb:	00 00 
  402bcd:	e9 b4 fb ff ff       	jmp    0x402786
  402bd2:	b8 21 00 00 00       	mov    $0x21,%eax
  402bd7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402bdc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402be3:	00 00 
  402be5:	e9 9c fb ff ff       	jmp    0x402786
  402bea:	b8 22 00 00 00       	mov    $0x22,%eax
  402bef:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402bf4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402bfb:	00 00 
  402bfd:	e9 84 fb ff ff       	jmp    0x402786
  402c02:	b8 22 00 00 00       	mov    $0x22,%eax
  402c07:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402c0c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  402c13:	00 00 
  402c15:	e9 6c fb ff ff       	jmp    0x402786
  402c1a:	b8 23 00 00 00       	mov    $0x23,%eax
  402c1f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402c24:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402c2b:	00 00 
  402c2d:	e9 54 fb ff ff       	jmp    0x402786
  402c32:	b8 23 00 00 00       	mov    $0x23,%eax
  402c37:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402c3c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  402c43:	00 00 
  402c45:	e9 3c fb ff ff       	jmp    0x402786
  402c4a:	b8 23 00 00 00       	mov    $0x23,%eax
  402c4f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402c54:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  402c5b:	00 00 
  402c5d:	e9 24 fb ff ff       	jmp    0x402786
  402c62:	b8 24 00 00 00       	mov    $0x24,%eax
  402c67:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402c6c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402c73:	00 00 
  402c75:	e9 0c fb ff ff       	jmp    0x402786
  402c7a:	b8 24 00 00 00       	mov    $0x24,%eax
  402c7f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402c84:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  402c8b:	00 00 
  402c8d:	e9 f4 fa ff ff       	jmp    0x402786
  402c92:	b8 25 00 00 00       	mov    $0x25,%eax
  402c97:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402c9c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402ca3:	00 00 
  402ca5:	e9 dc fa ff ff       	jmp    0x402786
  402caa:	b8 25 00 00 00       	mov    $0x25,%eax
  402caf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402cb4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  402cbb:	00 00 
  402cbd:	e9 c4 fa ff ff       	jmp    0x402786
  402cc2:	b8 25 00 00 00       	mov    $0x25,%eax
  402cc7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402ccc:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  402cd3:	00 00 
  402cd5:	e9 ac fa ff ff       	jmp    0x402786
  402cda:	b8 26 00 00 00       	mov    $0x26,%eax
  402cdf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402ce4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402ceb:	00 00 
  402ced:	e9 94 fa ff ff       	jmp    0x402786
  402cf2:	b8 26 00 00 00       	mov    $0x26,%eax
  402cf7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402cfc:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  402d03:	00 00 
  402d05:	e9 7c fa ff ff       	jmp    0x402786
  402d0a:	b8 26 00 00 00       	mov    $0x26,%eax
  402d0f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402d14:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  402d1b:	00 00 
  402d1d:	e9 64 fa ff ff       	jmp    0x402786
  402d22:	b8 27 00 00 00       	mov    $0x27,%eax
  402d27:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402d2c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402d33:	00 00 
  402d35:	e9 4c fa ff ff       	jmp    0x402786
  402d3a:	b8 28 00 00 00       	mov    $0x28,%eax
  402d3f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402d44:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402d4b:	00 00 
  402d4d:	e9 34 fa ff ff       	jmp    0x402786
  402d52:	b8 29 00 00 00       	mov    $0x29,%eax
  402d57:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402d5c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402d63:	00 00 
  402d65:	e9 1c fa ff ff       	jmp    0x402786
  402d6a:	b8 2a 00 00 00       	mov    $0x2a,%eax
  402d6f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402d74:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402d7b:	00 00 
  402d7d:	e9 04 fa ff ff       	jmp    0x402786
  402d82:	b8 2b 00 00 00       	mov    $0x2b,%eax
  402d87:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402d8c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402d93:	00 00 
  402d95:	e9 ec f9 ff ff       	jmp    0x402786
  402d9a:	b8 2c 00 00 00       	mov    $0x2c,%eax
  402d9f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402da4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402dab:	00 00 
  402dad:	e9 d4 f9 ff ff       	jmp    0x402786
  402db2:	b8 2d 00 00 00       	mov    $0x2d,%eax
  402db7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402dbc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402dc3:	00 00 
  402dc5:	e9 bc f9 ff ff       	jmp    0x402786
  402dca:	b8 2d 00 00 00       	mov    $0x2d,%eax
  402dcf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402dd4:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  402ddb:	00 00 
  402ddd:	e9 a4 f9 ff ff       	jmp    0x402786
  402de2:	b8 2e 00 00 00       	mov    $0x2e,%eax
  402de7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402dec:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402df3:	00 00 
  402df5:	e9 8c f9 ff ff       	jmp    0x402786
  402dfa:	b8 2e 00 00 00       	mov    $0x2e,%eax
  402dff:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402e04:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  402e0b:	00 00 
  402e0d:	e9 74 f9 ff ff       	jmp    0x402786
  402e12:	b8 2f 00 00 00       	mov    $0x2f,%eax
  402e17:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402e1c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402e23:	00 00 
  402e25:	e9 5c f9 ff ff       	jmp    0x402786
  402e2a:	b8 30 00 00 00       	mov    $0x30,%eax
  402e2f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402e34:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402e3b:	00 00 
  402e3d:	e9 44 f9 ff ff       	jmp    0x402786
  402e42:	b8 31 00 00 00       	mov    $0x31,%eax
  402e47:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402e4c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402e53:	00 00 
  402e55:	e9 2c f9 ff ff       	jmp    0x402786
  402e5a:	b8 31 00 00 00       	mov    $0x31,%eax
  402e5f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402e64:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  402e6b:	00 00 
  402e6d:	e9 14 f9 ff ff       	jmp    0x402786
  402e72:	b8 31 00 00 00       	mov    $0x31,%eax
  402e77:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402e7c:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  402e83:	00 00 
  402e85:	e9 fc f8 ff ff       	jmp    0x402786
  402e8a:	b8 32 00 00 00       	mov    $0x32,%eax
  402e8f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402e94:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402e9b:	00 00 
  402e9d:	e9 e4 f8 ff ff       	jmp    0x402786
  402ea2:	b8 32 00 00 00       	mov    $0x32,%eax
  402ea7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402eac:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  402eb3:	00 00 
  402eb5:	e9 cc f8 ff ff       	jmp    0x402786
  402eba:	b8 33 00 00 00       	mov    $0x33,%eax
  402ebf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402ec4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402ecb:	00 00 
  402ecd:	e9 b4 f8 ff ff       	jmp    0x402786
  402ed2:	b8 33 00 00 00       	mov    $0x33,%eax
  402ed7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402edc:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  402ee3:	00 00 
  402ee5:	e9 9c f8 ff ff       	jmp    0x402786
  402eea:	b8 33 00 00 00       	mov    $0x33,%eax
  402eef:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402ef4:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  402efb:	00 00 
  402efd:	e9 84 f8 ff ff       	jmp    0x402786
  402f02:	b8 34 00 00 00       	mov    $0x34,%eax
  402f07:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402f0c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402f13:	00 00 
  402f15:	e9 6c f8 ff ff       	jmp    0x402786
  402f1a:	b8 35 00 00 00       	mov    $0x35,%eax
  402f1f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402f24:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402f2b:	00 00 
  402f2d:	e9 54 f8 ff ff       	jmp    0x402786
  402f32:	b8 36 00 00 00       	mov    $0x36,%eax
  402f37:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402f3c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402f43:	00 00 
  402f45:	e9 3c f8 ff ff       	jmp    0x402786
  402f4a:	b8 37 00 00 00       	mov    $0x37,%eax
  402f4f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402f54:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402f5b:	00 00 
  402f5d:	e9 24 f8 ff ff       	jmp    0x402786
  402f62:	b8 38 00 00 00       	mov    $0x38,%eax
  402f67:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402f6c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402f73:	00 00 
  402f75:	e9 0c f8 ff ff       	jmp    0x402786
  402f7a:	b8 39 00 00 00       	mov    $0x39,%eax
  402f7f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402f84:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402f8b:	00 00 
  402f8d:	e9 f4 f7 ff ff       	jmp    0x402786
  402f92:	b8 3a 00 00 00       	mov    $0x3a,%eax
  402f97:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402f9c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402fa3:	00 00 
  402fa5:	e9 dc f7 ff ff       	jmp    0x402786
  402faa:	b8 3b 00 00 00       	mov    $0x3b,%eax
  402faf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402fb4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402fbb:	00 00 
  402fbd:	e9 c4 f7 ff ff       	jmp    0x402786
  402fc2:	b8 3c 00 00 00       	mov    $0x3c,%eax
  402fc7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402fcc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402fd3:	00 00 
  402fd5:	e9 ac f7 ff ff       	jmp    0x402786
  402fda:	b8 3c 00 00 00       	mov    $0x3c,%eax
  402fdf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402fe4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  402feb:	00 00 
  402fed:	e9 94 f7 ff ff       	jmp    0x402786
  402ff2:	b8 3c 00 00 00       	mov    $0x3c,%eax
  402ff7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402ffc:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403003:	00 00 
  403005:	e9 7c f7 ff ff       	jmp    0x402786
  40300a:	b8 3d 00 00 00       	mov    $0x3d,%eax
  40300f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403014:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40301b:	00 00 
  40301d:	e9 64 f7 ff ff       	jmp    0x402786
  403022:	b8 3d 00 00 00       	mov    $0x3d,%eax
  403027:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40302c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403033:	00 00 
  403035:	e9 4c f7 ff ff       	jmp    0x402786
  40303a:	b8 3e 00 00 00       	mov    $0x3e,%eax
  40303f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403044:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40304b:	00 00 
  40304d:	e9 34 f7 ff ff       	jmp    0x402786
  403052:	b8 3e 00 00 00       	mov    $0x3e,%eax
  403057:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40305c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403063:	00 00 
  403065:	e9 1c f7 ff ff       	jmp    0x402786
  40306a:	b8 3e 00 00 00       	mov    $0x3e,%eax
  40306f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403074:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  40307b:	00 00 
  40307d:	e9 04 f7 ff ff       	jmp    0x402786
  403082:	b8 3f 00 00 00       	mov    $0x3f,%eax
  403087:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40308c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403093:	00 00 
  403095:	e9 ec f6 ff ff       	jmp    0x402786
  40309a:	b8 3f 00 00 00       	mov    $0x3f,%eax
  40309f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4030a4:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4030ab:	00 00 
  4030ad:	e9 d4 f6 ff ff       	jmp    0x402786
  4030b2:	b8 40 00 00 00       	mov    $0x40,%eax
  4030b7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4030bc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4030c3:	00 00 
  4030c5:	e9 bc f6 ff ff       	jmp    0x402786
  4030ca:	b8 40 00 00 00       	mov    $0x40,%eax
  4030cf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4030d4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4030db:	00 00 
  4030dd:	e9 a4 f6 ff ff       	jmp    0x402786
  4030e2:	b8 40 00 00 00       	mov    $0x40,%eax
  4030e7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4030ec:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4030f3:	00 00 
  4030f5:	e9 8c f6 ff ff       	jmp    0x402786
  4030fa:	b8 41 00 00 00       	mov    $0x41,%eax
  4030ff:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403104:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40310b:	00 00 
  40310d:	e9 74 f6 ff ff       	jmp    0x402786
  403112:	b8 41 00 00 00       	mov    $0x41,%eax
  403117:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40311c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403123:	00 00 
  403125:	e9 5c f6 ff ff       	jmp    0x402786
  40312a:	b8 41 00 00 00       	mov    $0x41,%eax
  40312f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403134:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  40313b:	00 00 
  40313d:	e9 44 f6 ff ff       	jmp    0x402786
  403142:	b8 42 00 00 00       	mov    $0x42,%eax
  403147:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40314c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403153:	00 00 
  403155:	e9 2c f6 ff ff       	jmp    0x402786
  40315a:	b8 43 00 00 00       	mov    $0x43,%eax
  40315f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403164:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40316b:	00 00 
  40316d:	e9 14 f6 ff ff       	jmp    0x402786
  403172:	b8 44 00 00 00       	mov    $0x44,%eax
  403177:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40317c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403183:	00 00 
  403185:	e9 fc f5 ff ff       	jmp    0x402786
  40318a:	b8 45 00 00 00       	mov    $0x45,%eax
  40318f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403194:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40319b:	00 00 
  40319d:	e9 e4 f5 ff ff       	jmp    0x402786
  4031a2:	b8 46 00 00 00       	mov    $0x46,%eax
  4031a7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4031ac:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4031b3:	00 00 
  4031b5:	e9 cc f5 ff ff       	jmp    0x402786
  4031ba:	b8 47 00 00 00       	mov    $0x47,%eax
  4031bf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4031c4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4031cb:	00 00 
  4031cd:	e9 b4 f5 ff ff       	jmp    0x402786
  4031d2:	b8 48 00 00 00       	mov    $0x48,%eax
  4031d7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4031dc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4031e3:	00 00 
  4031e5:	e9 9c f5 ff ff       	jmp    0x402786
  4031ea:	b8 48 00 00 00       	mov    $0x48,%eax
  4031ef:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4031f4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4031fb:	00 00 
  4031fd:	e9 84 f5 ff ff       	jmp    0x402786
  403202:	b8 48 00 00 00       	mov    $0x48,%eax
  403207:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40320c:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403213:	00 00 
  403215:	e9 6c f5 ff ff       	jmp    0x402786
  40321a:	b8 49 00 00 00       	mov    $0x49,%eax
  40321f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403224:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40322b:	00 00 
  40322d:	e9 54 f5 ff ff       	jmp    0x402786
  403232:	b8 49 00 00 00       	mov    $0x49,%eax
  403237:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40323c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403243:	00 00 
  403245:	e9 3c f5 ff ff       	jmp    0x402786
  40324a:	b8 4a 00 00 00       	mov    $0x4a,%eax
  40324f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403254:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40325b:	00 00 
  40325d:	e9 24 f5 ff ff       	jmp    0x402786
  403262:	b8 4a 00 00 00       	mov    $0x4a,%eax
  403267:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40326c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403273:	00 00 
  403275:	e9 0c f5 ff ff       	jmp    0x402786
  40327a:	b8 4a 00 00 00       	mov    $0x4a,%eax
  40327f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403284:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  40328b:	00 00 
  40328d:	e9 f4 f4 ff ff       	jmp    0x402786
  403292:	b8 4b 00 00 00       	mov    $0x4b,%eax
  403297:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40329c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4032a3:	00 00 
  4032a5:	e9 dc f4 ff ff       	jmp    0x402786
  4032aa:	b8 4b 00 00 00       	mov    $0x4b,%eax
  4032af:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4032b4:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4032bb:	00 00 
  4032bd:	e9 c4 f4 ff ff       	jmp    0x402786
  4032c2:	b8 4c 00 00 00       	mov    $0x4c,%eax
  4032c7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4032cc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4032d3:	00 00 
  4032d5:	e9 ac f4 ff ff       	jmp    0x402786
  4032da:	b8 4c 00 00 00       	mov    $0x4c,%eax
  4032df:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4032e4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4032eb:	00 00 
  4032ed:	e9 94 f4 ff ff       	jmp    0x402786
  4032f2:	b8 4c 00 00 00       	mov    $0x4c,%eax
  4032f7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4032fc:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403303:	00 00 
  403305:	e9 7c f4 ff ff       	jmp    0x402786
  40330a:	b8 4d 00 00 00       	mov    $0x4d,%eax
  40330f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403314:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40331b:	00 00 
  40331d:	e9 64 f4 ff ff       	jmp    0x402786
  403322:	b8 4d 00 00 00       	mov    $0x4d,%eax
  403327:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40332c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403333:	00 00 
  403335:	e9 4c f4 ff ff       	jmp    0x402786
  40333a:	b8 4e 00 00 00       	mov    $0x4e,%eax
  40333f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403344:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40334b:	00 00 
  40334d:	e9 34 f4 ff ff       	jmp    0x402786
  403352:	b8 4e 00 00 00       	mov    $0x4e,%eax
  403357:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40335c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403363:	00 00 
  403365:	e9 1c f4 ff ff       	jmp    0x402786
  40336a:	b8 4e 00 00 00       	mov    $0x4e,%eax
  40336f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403374:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  40337b:	00 00 
  40337d:	e9 04 f4 ff ff       	jmp    0x402786
  403382:	b8 4f 00 00 00       	mov    $0x4f,%eax
  403387:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40338c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403393:	00 00 
  403395:	e9 ec f3 ff ff       	jmp    0x402786
  40339a:	b8 4f 00 00 00       	mov    $0x4f,%eax
  40339f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4033a4:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4033ab:	00 00 
  4033ad:	e9 d4 f3 ff ff       	jmp    0x402786
  4033b2:	b8 50 00 00 00       	mov    $0x50,%eax
  4033b7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4033bc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4033c3:	00 00 
  4033c5:	e9 bc f3 ff ff       	jmp    0x402786
  4033ca:	b8 50 00 00 00       	mov    $0x50,%eax
  4033cf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4033d4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4033db:	00 00 
  4033dd:	e9 a4 f3 ff ff       	jmp    0x402786
  4033e2:	b8 50 00 00 00       	mov    $0x50,%eax
  4033e7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4033ec:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4033f3:	00 00 
  4033f5:	e9 8c f3 ff ff       	jmp    0x402786
  4033fa:	b8 51 00 00 00       	mov    $0x51,%eax
  4033ff:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403404:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40340b:	00 00 
  40340d:	e9 74 f3 ff ff       	jmp    0x402786
  403412:	b8 51 00 00 00       	mov    $0x51,%eax
  403417:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40341c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403423:	00 00 
  403425:	e9 5c f3 ff ff       	jmp    0x402786
  40342a:	b8 52 00 00 00       	mov    $0x52,%eax
  40342f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403434:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40343b:	00 00 
  40343d:	e9 44 f3 ff ff       	jmp    0x402786
  403442:	b8 52 00 00 00       	mov    $0x52,%eax
  403447:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40344c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403453:	00 00 
  403455:	e9 2c f3 ff ff       	jmp    0x402786
  40345a:	b8 52 00 00 00       	mov    $0x52,%eax
  40345f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403464:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  40346b:	00 00 
  40346d:	e9 14 f3 ff ff       	jmp    0x402786
  403472:	b8 53 00 00 00       	mov    $0x53,%eax
  403477:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40347c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403483:	00 00 
  403485:	e9 fc f2 ff ff       	jmp    0x402786
  40348a:	b8 53 00 00 00       	mov    $0x53,%eax
  40348f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403494:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  40349b:	00 00 
  40349d:	e9 e4 f2 ff ff       	jmp    0x402786
  4034a2:	b8 53 00 00 00       	mov    $0x53,%eax
  4034a7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4034ac:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4034b3:	00 00 
  4034b5:	e9 cc f2 ff ff       	jmp    0x402786
  4034ba:	b8 54 00 00 00       	mov    $0x54,%eax
  4034bf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4034c4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4034cb:	00 00 
  4034cd:	e9 b4 f2 ff ff       	jmp    0x402786
  4034d2:	b8 55 00 00 00       	mov    $0x55,%eax
  4034d7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4034dc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4034e3:	00 00 
  4034e5:	e9 9c f2 ff ff       	jmp    0x402786
  4034ea:	b8 56 00 00 00       	mov    $0x56,%eax
  4034ef:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4034f4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4034fb:	00 00 
  4034fd:	e9 84 f2 ff ff       	jmp    0x402786
  403502:	b8 56 00 00 00       	mov    $0x56,%eax
  403507:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40350c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403513:	00 00 
  403515:	e9 6c f2 ff ff       	jmp    0x402786
  40351a:	b8 56 00 00 00       	mov    $0x56,%eax
  40351f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403524:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  40352b:	00 00 
  40352d:	e9 54 f2 ff ff       	jmp    0x402786
  403532:	b8 57 00 00 00       	mov    $0x57,%eax
  403537:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40353c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403543:	00 00 
  403545:	e9 3c f2 ff ff       	jmp    0x402786
  40354a:	b8 57 00 00 00       	mov    $0x57,%eax
  40354f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403554:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  40355b:	00 00 
  40355d:	e9 24 f2 ff ff       	jmp    0x402786
  403562:	b8 58 00 00 00       	mov    $0x58,%eax
  403567:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40356c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403573:	00 00 
  403575:	e9 0c f2 ff ff       	jmp    0x402786
  40357a:	b8 58 00 00 00       	mov    $0x58,%eax
  40357f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403584:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  40358b:	00 00 
  40358d:	e9 f4 f1 ff ff       	jmp    0x402786
  403592:	b8 58 00 00 00       	mov    $0x58,%eax
  403597:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40359c:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4035a3:	00 00 
  4035a5:	e9 dc f1 ff ff       	jmp    0x402786
  4035aa:	b8 59 00 00 00       	mov    $0x59,%eax
  4035af:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4035b4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4035bb:	00 00 
  4035bd:	e9 c4 f1 ff ff       	jmp    0x402786
  4035c2:	b8 59 00 00 00       	mov    $0x59,%eax
  4035c7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4035cc:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4035d3:	00 00 
  4035d5:	e9 ac f1 ff ff       	jmp    0x402786
  4035da:	b8 59 00 00 00       	mov    $0x59,%eax
  4035df:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4035e4:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4035eb:	00 00 
  4035ed:	e9 94 f1 ff ff       	jmp    0x402786
  4035f2:	b8 5a 00 00 00       	mov    $0x5a,%eax
  4035f7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4035fc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403603:	00 00 
  403605:	e9 7c f1 ff ff       	jmp    0x402786
  40360a:	b8 5a 00 00 00       	mov    $0x5a,%eax
  40360f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403614:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  40361b:	00 00 
  40361d:	e9 64 f1 ff ff       	jmp    0x402786
  403622:	b8 5b 00 00 00       	mov    $0x5b,%eax
  403627:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40362c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403633:	00 00 
  403635:	e9 4c f1 ff ff       	jmp    0x402786
  40363a:	b8 5b 00 00 00       	mov    $0x5b,%eax
  40363f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403644:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  40364b:	00 00 
  40364d:	e9 34 f1 ff ff       	jmp    0x402786
  403652:	b8 5b 00 00 00       	mov    $0x5b,%eax
  403657:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40365c:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403663:	00 00 
  403665:	e9 1c f1 ff ff       	jmp    0x402786
  40366a:	b8 5c 00 00 00       	mov    $0x5c,%eax
  40366f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403674:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40367b:	00 00 
  40367d:	e9 04 f1 ff ff       	jmp    0x402786
  403682:	b8 5d 00 00 00       	mov    $0x5d,%eax
  403687:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40368c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403693:	00 00 
  403695:	e9 ec f0 ff ff       	jmp    0x402786
  40369a:	b8 5e 00 00 00       	mov    $0x5e,%eax
  40369f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4036a4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4036ab:	00 00 
  4036ad:	e9 d4 f0 ff ff       	jmp    0x402786
  4036b2:	b8 5f 00 00 00       	mov    $0x5f,%eax
  4036b7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4036bc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4036c3:	00 00 
  4036c5:	e9 bc f0 ff ff       	jmp    0x402786
  4036ca:	b8 60 00 00 00       	mov    $0x60,%eax
  4036cf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4036d4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4036db:	00 00 
  4036dd:	e9 a4 f0 ff ff       	jmp    0x402786
  4036e2:	b8 61 00 00 00       	mov    $0x61,%eax
  4036e7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4036ec:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4036f3:	00 00 
  4036f5:	e9 8c f0 ff ff       	jmp    0x402786
  4036fa:	b8 62 00 00 00       	mov    $0x62,%eax
  4036ff:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403704:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40370b:	00 00 
  40370d:	e9 74 f0 ff ff       	jmp    0x402786
  403712:	b8 63 00 00 00       	mov    $0x63,%eax
  403717:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40371c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403723:	00 00 
  403725:	e9 5c f0 ff ff       	jmp    0x402786
  40372a:	b8 64 00 00 00       	mov    $0x64,%eax
  40372f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403734:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40373b:	00 00 
  40373d:	e9 44 f0 ff ff       	jmp    0x402786
  403742:	b8 64 00 00 00       	mov    $0x64,%eax
  403747:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40374c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403753:	00 00 
  403755:	e9 2c f0 ff ff       	jmp    0x402786
  40375a:	b8 65 00 00 00       	mov    $0x65,%eax
  40375f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403764:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40376b:	00 00 
  40376d:	e9 14 f0 ff ff       	jmp    0x402786
  403772:	b8 66 00 00 00       	mov    $0x66,%eax
  403777:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40377c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403783:	00 00 
  403785:	e9 fc ef ff ff       	jmp    0x402786
  40378a:	b8 67 00 00 00       	mov    $0x67,%eax
  40378f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403794:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40379b:	00 00 
  40379d:	e9 e4 ef ff ff       	jmp    0x402786
  4037a2:	b8 67 00 00 00       	mov    $0x67,%eax
  4037a7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4037ac:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4037b3:	00 00 
  4037b5:	e9 cc ef ff ff       	jmp    0x402786
  4037ba:	b8 68 00 00 00       	mov    $0x68,%eax
  4037bf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4037c4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4037cb:	00 00 
  4037cd:	e9 b4 ef ff ff       	jmp    0x402786
  4037d2:	b8 68 00 00 00       	mov    $0x68,%eax
  4037d7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4037dc:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4037e3:	00 00 
  4037e5:	e9 9c ef ff ff       	jmp    0x402786
  4037ea:	b8 69 00 00 00       	mov    $0x69,%eax
  4037ef:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4037f4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4037fb:	00 00 
  4037fd:	e9 84 ef ff ff       	jmp    0x402786
  403802:	b8 69 00 00 00       	mov    $0x69,%eax
  403807:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40380c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403813:	00 00 
  403815:	e9 6c ef ff ff       	jmp    0x402786
  40381a:	b8 6a 00 00 00       	mov    $0x6a,%eax
  40381f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403824:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40382b:	00 00 
  40382d:	e9 54 ef ff ff       	jmp    0x402786
  403832:	b8 6b 00 00 00       	mov    $0x6b,%eax
  403837:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40383c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403843:	00 00 
  403845:	e9 3c ef ff ff       	jmp    0x402786
  40384a:	b8 6c 00 00 00       	mov    $0x6c,%eax
  40384f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403854:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40385b:	00 00 
  40385d:	e9 24 ef ff ff       	jmp    0x402786
  403862:	b8 6c 00 00 00       	mov    $0x6c,%eax
  403867:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40386c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403873:	00 00 
  403875:	e9 0c ef ff ff       	jmp    0x402786
  40387a:	b8 6c 00 00 00       	mov    $0x6c,%eax
  40387f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403884:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  40388b:	00 00 
  40388d:	e9 f4 ee ff ff       	jmp    0x402786
  403892:	b8 6d 00 00 00       	mov    $0x6d,%eax
  403897:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40389c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4038a3:	00 00 
  4038a5:	e9 dc ee ff ff       	jmp    0x402786
  4038aa:	b8 6d 00 00 00       	mov    $0x6d,%eax
  4038af:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4038b4:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4038bb:	00 00 
  4038bd:	e9 c4 ee ff ff       	jmp    0x402786
  4038c2:	b8 6e 00 00 00       	mov    $0x6e,%eax
  4038c7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4038cc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4038d3:	00 00 
  4038d5:	e9 ac ee ff ff       	jmp    0x402786
  4038da:	b8 6e 00 00 00       	mov    $0x6e,%eax
  4038df:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4038e4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4038eb:	00 00 
  4038ed:	e9 94 ee ff ff       	jmp    0x402786
  4038f2:	b8 6e 00 00 00       	mov    $0x6e,%eax
  4038f7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4038fc:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403903:	00 00 
  403905:	e9 7c ee ff ff       	jmp    0x402786
  40390a:	b8 6f 00 00 00       	mov    $0x6f,%eax
  40390f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403914:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40391b:	00 00 
  40391d:	e9 64 ee ff ff       	jmp    0x402786
  403922:	b8 6f 00 00 00       	mov    $0x6f,%eax
  403927:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40392c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403933:	00 00 
  403935:	e9 4c ee ff ff       	jmp    0x402786
  40393a:	b8 6f 00 00 00       	mov    $0x6f,%eax
  40393f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403944:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  40394b:	00 00 
  40394d:	e9 34 ee ff ff       	jmp    0x402786
  403952:	b8 70 00 00 00       	mov    $0x70,%eax
  403957:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40395c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403963:	00 00 
  403965:	e9 1c ee ff ff       	jmp    0x402786
  40396a:	b8 71 00 00 00       	mov    $0x71,%eax
  40396f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403974:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  40397b:	00 00 
  40397d:	e9 04 ee ff ff       	jmp    0x402786
  403982:	b8 72 00 00 00       	mov    $0x72,%eax
  403987:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  40398c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403993:	00 00 
  403995:	e9 ec ed ff ff       	jmp    0x402786
  40399a:	b8 73 00 00 00       	mov    $0x73,%eax
  40399f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4039a4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4039ab:	00 00 
  4039ad:	e9 d4 ed ff ff       	jmp    0x402786
  4039b2:	b8 73 00 00 00       	mov    $0x73,%eax
  4039b7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4039bc:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4039c3:	00 00 
  4039c5:	e9 bc ed ff ff       	jmp    0x402786
  4039ca:	b8 74 00 00 00       	mov    $0x74,%eax
  4039cf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4039d4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4039db:	00 00 
  4039dd:	e9 a4 ed ff ff       	jmp    0x402786
  4039e2:	b8 75 00 00 00       	mov    $0x75,%eax
  4039e7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4039ec:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4039f3:	00 00 
  4039f5:	e9 8c ed ff ff       	jmp    0x402786
  4039fa:	b8 76 00 00 00       	mov    $0x76,%eax
  4039ff:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a04:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403a0b:	00 00 
  403a0d:	e9 74 ed ff ff       	jmp    0x402786
  403a12:	b8 76 00 00 00       	mov    $0x76,%eax
  403a17:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a1c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403a23:	00 00 
  403a25:	e9 5c ed ff ff       	jmp    0x402786
  403a2a:	b8 77 00 00 00       	mov    $0x77,%eax
  403a2f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a34:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403a3b:	00 00 
  403a3d:	e9 44 ed ff ff       	jmp    0x402786
  403a42:	b8 77 00 00 00       	mov    $0x77,%eax
  403a47:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a4c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403a53:	00 00 
  403a55:	e9 2c ed ff ff       	jmp    0x402786
  403a5a:	b8 77 00 00 00       	mov    $0x77,%eax
  403a5f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a64:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403a6b:	00 00 
  403a6d:	e9 14 ed ff ff       	jmp    0x402786
  403a72:	b8 78 00 00 00       	mov    $0x78,%eax
  403a77:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a7c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403a83:	00 00 
  403a85:	e9 fc ec ff ff       	jmp    0x402786
  403a8a:	b8 78 00 00 00       	mov    $0x78,%eax
  403a8f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a94:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403a9b:	00 00 
  403a9d:	e9 e4 ec ff ff       	jmp    0x402786
  403aa2:	b8 79 00 00 00       	mov    $0x79,%eax
  403aa7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403aac:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ab3:	00 00 
  403ab5:	e9 cc ec ff ff       	jmp    0x402786
  403aba:	b8 79 00 00 00       	mov    $0x79,%eax
  403abf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ac4:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403acb:	00 00 
  403acd:	e9 b4 ec ff ff       	jmp    0x402786
  403ad2:	b8 79 00 00 00       	mov    $0x79,%eax
  403ad7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403adc:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403ae3:	00 00 
  403ae5:	e9 9c ec ff ff       	jmp    0x402786
  403aea:	b8 7a 00 00 00       	mov    $0x7a,%eax
  403aef:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403af4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403afb:	00 00 
  403afd:	e9 84 ec ff ff       	jmp    0x402786
  403b02:	b8 7a 00 00 00       	mov    $0x7a,%eax
  403b07:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b0c:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403b13:	00 00 
  403b15:	e9 6c ec ff ff       	jmp    0x402786
  403b1a:	b8 7a 00 00 00       	mov    $0x7a,%eax
  403b1f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b24:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403b2b:	00 00 
  403b2d:	e9 54 ec ff ff       	jmp    0x402786
  403b32:	b8 7b 00 00 00       	mov    $0x7b,%eax
  403b37:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b3c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403b43:	00 00 
  403b45:	e9 3c ec ff ff       	jmp    0x402786
  403b4a:	b8 7c 00 00 00       	mov    $0x7c,%eax
  403b4f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b54:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403b5b:	00 00 
  403b5d:	e9 24 ec ff ff       	jmp    0x402786
  403b62:	b8 7d 00 00 00       	mov    $0x7d,%eax
  403b67:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b6c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403b73:	00 00 
  403b75:	e9 0c ec ff ff       	jmp    0x402786
  403b7a:	b8 7e 00 00 00       	mov    $0x7e,%eax
  403b7f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b84:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403b8b:	00 00 
  403b8d:	e9 f4 eb ff ff       	jmp    0x402786
  403b92:	b8 7f 00 00 00       	mov    $0x7f,%eax
  403b97:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b9c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ba3:	00 00 
  403ba5:	e9 dc eb ff ff       	jmp    0x402786
  403baa:	b8 80 00 00 00       	mov    $0x80,%eax
  403baf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403bb4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403bbb:	00 00 
  403bbd:	e9 c4 eb ff ff       	jmp    0x402786
  403bc2:	b8 81 00 00 00       	mov    $0x81,%eax
  403bc7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403bcc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403bd3:	00 00 
  403bd5:	e9 ac eb ff ff       	jmp    0x402786
  403bda:	b8 81 00 00 00       	mov    $0x81,%eax
  403bdf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403be4:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403beb:	00 00 
  403bed:	e9 94 eb ff ff       	jmp    0x402786
  403bf2:	b8 82 00 00 00       	mov    $0x82,%eax
  403bf7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403bfc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403c03:	00 00 
  403c05:	e9 7c eb ff ff       	jmp    0x402786
  403c0a:	b8 82 00 00 00       	mov    $0x82,%eax
  403c0f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c14:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403c1b:	00 00 
  403c1d:	e9 64 eb ff ff       	jmp    0x402786
  403c22:	b8 83 00 00 00       	mov    $0x83,%eax
  403c27:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c2c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403c33:	00 00 
  403c35:	e9 4c eb ff ff       	jmp    0x402786
  403c3a:	b8 84 00 00 00       	mov    $0x84,%eax
  403c3f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c44:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403c4b:	00 00 
  403c4d:	e9 34 eb ff ff       	jmp    0x402786
  403c52:	b8 85 00 00 00       	mov    $0x85,%eax
  403c57:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c5c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403c63:	00 00 
  403c65:	e9 1c eb ff ff       	jmp    0x402786
  403c6a:	b8 85 00 00 00       	mov    $0x85,%eax
  403c6f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c74:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403c7b:	00 00 
  403c7d:	e9 04 eb ff ff       	jmp    0x402786
  403c82:	b8 85 00 00 00       	mov    $0x85,%eax
  403c87:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c8c:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403c93:	00 00 
  403c95:	e9 ec ea ff ff       	jmp    0x402786
  403c9a:	b8 86 00 00 00       	mov    $0x86,%eax
  403c9f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ca4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403cab:	00 00 
  403cad:	e9 d4 ea ff ff       	jmp    0x402786
  403cb2:	b8 86 00 00 00       	mov    $0x86,%eax
  403cb7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403cbc:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403cc3:	00 00 
  403cc5:	e9 bc ea ff ff       	jmp    0x402786
  403cca:	b8 87 00 00 00       	mov    $0x87,%eax
  403ccf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403cd4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403cdb:	00 00 
  403cdd:	e9 a4 ea ff ff       	jmp    0x402786
  403ce2:	b8 87 00 00 00       	mov    $0x87,%eax
  403ce7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403cec:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403cf3:	00 00 
  403cf5:	e9 8c ea ff ff       	jmp    0x402786
  403cfa:	b8 87 00 00 00       	mov    $0x87,%eax
  403cff:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d04:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403d0b:	00 00 
  403d0d:	e9 74 ea ff ff       	jmp    0x402786
  403d12:	b8 88 00 00 00       	mov    $0x88,%eax
  403d17:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d1c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403d23:	00 00 
  403d25:	e9 5c ea ff ff       	jmp    0x402786
  403d2a:	b8 88 00 00 00       	mov    $0x88,%eax
  403d2f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d34:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403d3b:	00 00 
  403d3d:	e9 44 ea ff ff       	jmp    0x402786
  403d42:	b8 89 00 00 00       	mov    $0x89,%eax
  403d47:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d4c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403d53:	00 00 
  403d55:	e9 2c ea ff ff       	jmp    0x402786
  403d5a:	b8 89 00 00 00       	mov    $0x89,%eax
  403d5f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d64:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403d6b:	00 00 
  403d6d:	e9 14 ea ff ff       	jmp    0x402786
  403d72:	b8 89 00 00 00       	mov    $0x89,%eax
  403d77:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d7c:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403d83:	00 00 
  403d85:	e9 fc e9 ff ff       	jmp    0x402786
  403d8a:	b8 8a 00 00 00       	mov    $0x8a,%eax
  403d8f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d94:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403d9b:	00 00 
  403d9d:	e9 e4 e9 ff ff       	jmp    0x402786
  403da2:	b8 8b 00 00 00       	mov    $0x8b,%eax
  403da7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403dac:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403db3:	00 00 
  403db5:	e9 cc e9 ff ff       	jmp    0x402786
  403dba:	b8 8b 00 00 00       	mov    $0x8b,%eax
  403dbf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403dc4:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403dcb:	00 00 
  403dcd:	e9 b4 e9 ff ff       	jmp    0x402786
  403dd2:	b8 8c 00 00 00       	mov    $0x8c,%eax
  403dd7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ddc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403de3:	00 00 
  403de5:	e9 9c e9 ff ff       	jmp    0x402786
  403dea:	b8 8d 00 00 00       	mov    $0x8d,%eax
  403def:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403df4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403dfb:	00 00 
  403dfd:	e9 84 e9 ff ff       	jmp    0x402786
  403e02:	b8 8e 00 00 00       	mov    $0x8e,%eax
  403e07:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e0c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403e13:	00 00 
  403e15:	e9 6c e9 ff ff       	jmp    0x402786
  403e1a:	b8 8e 00 00 00       	mov    $0x8e,%eax
  403e1f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e24:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403e2b:	00 00 
  403e2d:	e9 54 e9 ff ff       	jmp    0x402786
  403e32:	b8 8e 00 00 00       	mov    $0x8e,%eax
  403e37:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e3c:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403e43:	00 00 
  403e45:	e9 3c e9 ff ff       	jmp    0x402786
  403e4a:	b8 8f 00 00 00       	mov    $0x8f,%eax
  403e4f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e54:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403e5b:	00 00 
  403e5d:	e9 24 e9 ff ff       	jmp    0x402786
  403e62:	b8 90 00 00 00       	mov    $0x90,%eax
  403e67:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e6c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403e73:	00 00 
  403e75:	e9 0c e9 ff ff       	jmp    0x402786
  403e7a:	b8 91 00 00 00       	mov    $0x91,%eax
  403e7f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e84:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403e8b:	00 00 
  403e8d:	e9 f4 e8 ff ff       	jmp    0x402786
  403e92:	b8 92 00 00 00       	mov    $0x92,%eax
  403e97:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e9c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ea3:	00 00 
  403ea5:	e9 dc e8 ff ff       	jmp    0x402786
  403eaa:	b8 93 00 00 00       	mov    $0x93,%eax
  403eaf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403eb4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ebb:	00 00 
  403ebd:	e9 c4 e8 ff ff       	jmp    0x402786
  403ec2:	b8 94 00 00 00       	mov    $0x94,%eax
  403ec7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ecc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ed3:	00 00 
  403ed5:	e9 ac e8 ff ff       	jmp    0x402786
  403eda:	b8 95 00 00 00       	mov    $0x95,%eax
  403edf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ee4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403eeb:	00 00 
  403eed:	e9 94 e8 ff ff       	jmp    0x402786
  403ef2:	b8 96 00 00 00       	mov    $0x96,%eax
  403ef7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403efc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f03:	00 00 
  403f05:	e9 7c e8 ff ff       	jmp    0x402786
  403f0a:	b8 97 00 00 00       	mov    $0x97,%eax
  403f0f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f14:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f1b:	00 00 
  403f1d:	e9 64 e8 ff ff       	jmp    0x402786
  403f22:	b8 97 00 00 00       	mov    $0x97,%eax
  403f27:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f2c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403f33:	00 00 
  403f35:	e9 4c e8 ff ff       	jmp    0x402786
  403f3a:	b8 98 00 00 00       	mov    $0x98,%eax
  403f3f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f44:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f4b:	00 00 
  403f4d:	e9 34 e8 ff ff       	jmp    0x402786
  403f52:	b8 98 00 00 00       	mov    $0x98,%eax
  403f57:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f5c:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403f63:	00 00 
  403f65:	e9 1c e8 ff ff       	jmp    0x402786
  403f6a:	b8 98 00 00 00       	mov    $0x98,%eax
  403f6f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f74:	49 c7 44 24 48 07 00 	movq   $0x7,0x48(%r12)
  403f7b:	00 00 
  403f7d:	e9 04 e8 ff ff       	jmp    0x402786
  403f82:	b8 99 00 00 00       	mov    $0x99,%eax
  403f87:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f8c:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f93:	00 00 
  403f95:	e9 ec e7 ff ff       	jmp    0x402786
  403f9a:	b8 99 00 00 00       	mov    $0x99,%eax
  403f9f:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403fa4:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403fab:	00 00 
  403fad:	e9 d4 e7 ff ff       	jmp    0x402786
  403fb2:	b8 9a 00 00 00       	mov    $0x9a,%eax
  403fb7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403fbc:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403fc3:	00 00 
  403fc5:	e9 bc e7 ff ff       	jmp    0x402786
  403fca:	b8 9b 00 00 00       	mov    $0x9b,%eax
  403fcf:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403fd4:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403fdb:	00 00 
  403fdd:	e9 a4 e7 ff ff       	jmp    0x402786
  403fe2:	b8 9c 00 00 00       	mov    $0x9c,%eax
  403fe7:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403fec:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ff3:	00 00 
  403ff5:	e9 8c e7 ff ff       	jmp    0x402786
