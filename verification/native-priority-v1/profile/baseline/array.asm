
verification/native-priority-v1/profile/baseline/array.text.bin:     file format binary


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
  401023:	0f 84 96 1f 00 00    	je     0x402fbf
  401029:	49 ff cf             	dec    %r15
  40102c:	48 ff c3             	inc    %rbx
  40102f:	49 8b 86 00 00 00 00 	mov    0x0(%r14),%rax
  401036:	49 89 85 10 00 00 00 	mov    %rax,0x10(%r13)
  40103d:	4d 85 ff             	test   %r15,%r15
  401040:	0f 84 91 1f 00 00    	je     0x402fd7
  401046:	49 ff cf             	dec    %r15
  401049:	48 ff c3             	inc    %rbx
  40104c:	49 8b 85 00 00 00 00 	mov    0x0(%r13),%rax
  401053:	49 89 85 18 00 00 00 	mov    %rax,0x18(%r13)
  40105a:	4d 85 ff             	test   %r15,%r15
  40105d:	0f 84 8c 1f 00 00    	je     0x402fef
  401063:	49 ff cf             	dec    %r15
  401066:	48 ff c3             	inc    %rbx
  401069:	49 8b 86 08 00 00 00 	mov    0x8(%r14),%rax
  401070:	49 89 85 48 00 00 00 	mov    %rax,0x48(%r13)
  401077:	4d 85 ff             	test   %r15,%r15
  40107a:	0f 84 87 1f 00 00    	je     0x403007
  401080:	49 ff cf             	dec    %r15
  401083:	48 ff c3             	inc    %rbx
  401086:	49 8b 86 10 00 00 00 	mov    0x10(%r14),%rax
  40108d:	49 89 85 50 00 00 00 	mov    %rax,0x50(%r13)
  401094:	4d 85 ff             	test   %r15,%r15
  401097:	0f 84 82 1f 00 00    	je     0x40301f
  40109d:	49 ff cf             	dec    %r15
  4010a0:	48 ff c3             	inc    %rbx
  4010a3:	49 8b 86 18 00 00 00 	mov    0x18(%r14),%rax
  4010aa:	49 89 85 58 00 00 00 	mov    %rax,0x58(%r13)
  4010b1:	4d 85 ff             	test   %r15,%r15
  4010b4:	0f 84 7d 1f 00 00    	je     0x403037
  4010ba:	49 ff cf             	dec    %r15
  4010bd:	48 ff c3             	inc    %rbx
  4010c0:	49 8b 86 20 00 00 00 	mov    0x20(%r14),%rax
  4010c7:	49 89 85 60 00 00 00 	mov    %rax,0x60(%r13)
  4010ce:	4d 85 ff             	test   %r15,%r15
  4010d1:	0f 84 78 1f 00 00    	je     0x40304f
  4010d7:	49 ff cf             	dec    %r15
  4010da:	48 ff c3             	inc    %rbx
  4010dd:	49 8b 86 28 00 00 00 	mov    0x28(%r14),%rax
  4010e4:	49 89 85 d0 00 00 00 	mov    %rax,0xd0(%r13)
  4010eb:	4d 85 ff             	test   %r15,%r15
  4010ee:	0f 84 73 1f 00 00    	je     0x403067
  4010f4:	49 ff cf             	dec    %r15
  4010f7:	48 ff c3             	inc    %rbx
  4010fa:	49 8b 86 30 00 00 00 	mov    0x30(%r14),%rax
  401101:	49 89 85 d8 00 00 00 	mov    %rax,0xd8(%r13)
  401108:	4d 85 ff             	test   %r15,%r15
  40110b:	0f 84 6e 1f 00 00    	je     0x40307f
  401111:	49 ff cf             	dec    %r15
  401114:	48 ff c3             	inc    %rbx
  401117:	49 8b 86 38 00 00 00 	mov    0x38(%r14),%rax
  40111e:	49 89 85 e0 00 00 00 	mov    %rax,0xe0(%r13)
  401125:	4d 85 ff             	test   %r15,%r15
  401128:	0f 84 69 1f 00 00    	je     0x403097
  40112e:	49 ff cf             	dec    %r15
  401131:	48 ff c3             	inc    %rbx
  401134:	49 8b 86 40 00 00 00 	mov    0x40(%r14),%rax
  40113b:	49 89 85 e8 00 00 00 	mov    %rax,0xe8(%r13)
  401142:	4d 85 ff             	test   %r15,%r15
  401145:	0f 84 64 1f 00 00    	je     0x4030af
  40114b:	49 ff cf             	dec    %r15
  40114e:	48 ff c3             	inc    %rbx
  401151:	49 8b 86 48 00 00 00 	mov    0x48(%r14),%rax
  401158:	49 89 85 f0 00 00 00 	mov    %rax,0xf0(%r13)
  40115f:	4d 85 ff             	test   %r15,%r15
  401162:	0f 84 5f 1f 00 00    	je     0x4030c7
  401168:	49 ff cf             	dec    %r15
  40116b:	48 ff c3             	inc    %rbx
  40116e:	49 8b 86 50 00 00 00 	mov    0x50(%r14),%rax
  401175:	49 89 85 f8 00 00 00 	mov    %rax,0xf8(%r13)
  40117c:	4d 85 ff             	test   %r15,%r15
  40117f:	0f 84 5a 1f 00 00    	je     0x4030df
  401185:	49 ff cf             	dec    %r15
  401188:	48 ff c3             	inc    %rbx
  40118b:	49 8b 86 58 00 00 00 	mov    0x58(%r14),%rax
  401192:	49 89 85 00 01 00 00 	mov    %rax,0x100(%r13)
  401199:	4d 85 ff             	test   %r15,%r15
  40119c:	0f 84 55 1f 00 00    	je     0x4030f7
  4011a2:	49 ff cf             	dec    %r15
  4011a5:	48 ff c3             	inc    %rbx
  4011a8:	49 8b 86 60 00 00 00 	mov    0x60(%r14),%rax
  4011af:	49 89 85 08 01 00 00 	mov    %rax,0x108(%r13)
  4011b6:	4d 85 ff             	test   %r15,%r15
  4011b9:	0f 84 50 1f 00 00    	je     0x40310f
  4011bf:	49 ff cf             	dec    %r15
  4011c2:	48 ff c3             	inc    %rbx
  4011c5:	49 8b 86 68 00 00 00 	mov    0x68(%r14),%rax
  4011cc:	49 89 85 20 01 00 00 	mov    %rax,0x120(%r13)
  4011d3:	4d 85 ff             	test   %r15,%r15
  4011d6:	0f 84 4b 1f 00 00    	je     0x403127
  4011dc:	49 ff cf             	dec    %r15
  4011df:	48 ff c3             	inc    %rbx
  4011e2:	49 8b 86 70 00 00 00 	mov    0x70(%r14),%rax
  4011e9:	49 89 85 28 01 00 00 	mov    %rax,0x128(%r13)
  4011f0:	4d 85 ff             	test   %r15,%r15
  4011f3:	0f 84 46 1f 00 00    	je     0x40313f
  4011f9:	49 ff cf             	dec    %r15
  4011fc:	48 ff c3             	inc    %rbx
  4011ff:	49 8b 86 78 00 00 00 	mov    0x78(%r14),%rax
  401206:	49 89 85 30 01 00 00 	mov    %rax,0x130(%r13)
  40120d:	4d 85 ff             	test   %r15,%r15
  401210:	0f 84 41 1f 00 00    	je     0x403157
  401216:	49 ff cf             	dec    %r15
  401219:	48 ff c3             	inc    %rbx
  40121c:	49 8b 86 80 00 00 00 	mov    0x80(%r14),%rax
  401223:	49 89 85 38 01 00 00 	mov    %rax,0x138(%r13)
  40122a:	4d 85 ff             	test   %r15,%r15
  40122d:	0f 84 3c 1f 00 00    	je     0x40316f
  401233:	49 ff cf             	dec    %r15
  401236:	48 ff c3             	inc    %rbx
  401239:	49 8b 86 88 00 00 00 	mov    0x88(%r14),%rax
  401240:	49 89 85 40 01 00 00 	mov    %rax,0x140(%r13)
  401247:	4d 85 ff             	test   %r15,%r15
  40124a:	0f 84 37 1f 00 00    	je     0x403187
  401250:	49 ff cf             	dec    %r15
  401253:	48 ff c3             	inc    %rbx
  401256:	49 8b 86 90 00 00 00 	mov    0x90(%r14),%rax
  40125d:	49 89 85 90 00 00 00 	mov    %rax,0x90(%r13)
  401264:	4d 85 ff             	test   %r15,%r15
  401267:	0f 84 32 1f 00 00    	je     0x40319f
  40126d:	49 ff cf             	dec    %r15
  401270:	48 ff c3             	inc    %rbx
  401273:	49 8b 86 98 00 00 00 	mov    0x98(%r14),%rax
  40127a:	49 89 85 98 00 00 00 	mov    %rax,0x98(%r13)
  401281:	4d 85 ff             	test   %r15,%r15
  401284:	0f 84 2d 1f 00 00    	je     0x4031b7
  40128a:	49 ff cf             	dec    %r15
  40128d:	48 ff c3             	inc    %rbx
  401290:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  401297:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  40129e:	49 89 02             	mov    %rax,(%r10)
  4012a1:	4d 85 ff             	test   %r15,%r15
  4012a4:	0f 84 55 1f 00 00    	je     0x4031ff
  4012aa:	49 ff cf             	dec    %r15
  4012ad:	48 ff c3             	inc    %rbx
  4012b0:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4012b7:	49 03 85 28 01 00 00 	add    0x128(%r13),%rax
  4012be:	0f 80 53 1f 00 00    	jo     0x403217
  4012c4:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4012cb:	4d 85 ff             	test   %r15,%r15
  4012ce:	0f 84 5b 1f 00 00    	je     0x40322f
  4012d4:	49 ff cf             	dec    %r15
  4012d7:	48 ff c3             	inc    %rbx
  4012da:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  4012e1:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  4012e8:	49 89 02             	mov    %rax,(%r10)
  4012eb:	4d 85 ff             	test   %r15,%r15
  4012ee:	0f 84 83 1f 00 00    	je     0x403277
  4012f4:	49 ff cf             	dec    %r15
  4012f7:	48 ff c3             	inc    %rbx
  4012fa:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401301:	49 03 85 30 01 00 00 	add    0x130(%r13),%rax
  401308:	0f 80 81 1f 00 00    	jo     0x40328f
  40130e:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401315:	4d 85 ff             	test   %r15,%r15
  401318:	0f 84 89 1f 00 00    	je     0x4032a7
  40131e:	49 ff cf             	dec    %r15
  401321:	48 ff c3             	inc    %rbx
  401324:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40132b:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401332:	49 89 02             	mov    %rax,(%r10)
  401335:	4d 85 ff             	test   %r15,%r15
  401338:	0f 84 b1 1f 00 00    	je     0x4032ef
  40133e:	49 ff cf             	dec    %r15
  401341:	48 ff c3             	inc    %rbx
  401344:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  40134b:	49 03 85 38 01 00 00 	add    0x138(%r13),%rax
  401352:	0f 80 af 1f 00 00    	jo     0x403307
  401358:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  40135f:	4d 85 ff             	test   %r15,%r15
  401362:	0f 84 b7 1f 00 00    	je     0x40331f
  401368:	49 ff cf             	dec    %r15
  40136b:	48 ff c3             	inc    %rbx
  40136e:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401375:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  40137c:	49 89 02             	mov    %rax,(%r10)
  40137f:	4d 85 ff             	test   %r15,%r15
  401382:	0f 84 df 1f 00 00    	je     0x403367
  401388:	49 ff cf             	dec    %r15
  40138b:	48 ff c3             	inc    %rbx
  40138e:	49 8b 85 48 00 00 00 	mov    0x48(%r13),%rax
  401395:	49 89 85 38 00 00 00 	mov    %rax,0x38(%r13)
  40139c:	4d 85 ff             	test   %r15,%r15
  40139f:	0f 84 da 1f 00 00    	je     0x40337f
  4013a5:	49 ff cf             	dec    %r15
  4013a8:	48 ff c3             	inc    %rbx
  4013ab:	49 8b 85 e0 00 00 00 	mov    0xe0(%r13),%rax
  4013b2:	49 89 85 40 00 00 00 	mov    %rax,0x40(%r13)
  4013b9:	4d 85 ff             	test   %r15,%r15
  4013bc:	0f 84 d5 1f 00 00    	je     0x403397
  4013c2:	49 ff cf             	dec    %r15
  4013c5:	48 ff c3             	inc    %rbx
  4013c8:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  4013cf:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  4013d6:	4d 85 ff             	test   %r15,%r15
  4013d9:	0f 84 d0 1f 00 00    	je     0x4033af
  4013df:	49 ff cf             	dec    %r15
  4013e2:	48 ff c3             	inc    %rbx
  4013e5:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  4013ec:	49 03 85 d8 00 00 00 	add    0xd8(%r13),%rax
  4013f3:	0f 80 ce 1f 00 00    	jo     0x4033c7
  4013f9:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  401400:	4d 85 ff             	test   %r15,%r15
  401403:	0f 84 d6 1f 00 00    	je     0x4033df
  401409:	49 ff cf             	dec    %r15
  40140c:	48 ff c3             	inc    %rbx
  40140f:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  401416:	49 3b 85 20 01 00 00 	cmp    0x120(%r13),%rax
  40141d:	0f 9e c0             	setle  %al
  401420:	48 0f b6 c0          	movzbq %al,%rax
  401424:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  40142b:	4d 85 ff             	test   %r15,%r15
  40142e:	0f 84 c3 1f 00 00    	je     0x4033f7
  401434:	49 ff cf             	dec    %r15
  401437:	48 ff c3             	inc    %rbx
  40143a:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401441:	00 
  401442:	0f 85 05 00 00 00    	jne    0x40144d
  401448:	e9 e7 11 00 00       	jmp    0x402634
  40144d:	4d 85 ff             	test   %r15,%r15
  401450:	0f 84 b9 1f 00 00    	je     0x40340f
  401456:	49 ff cf             	dec    %r15
  401459:	48 ff c3             	inc    %rbx
  40145c:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401463:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  40146a:	0f 80 b7 1f 00 00    	jo     0x403427
  401470:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401477:	4d 85 ff             	test   %r15,%r15
  40147a:	0f 84 bf 1f 00 00    	je     0x40343f
  401480:	49 ff cf             	dec    %r15
  401483:	48 ff c3             	inc    %rbx
  401486:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40148d:	49 8b 85 38 00 00 00 	mov    0x38(%r13),%rax
  401494:	49 89 02             	mov    %rax,(%r10)
  401497:	4d 85 ff             	test   %r15,%r15
  40149a:	0f 84 e7 1f 00 00    	je     0x403487
  4014a0:	49 ff cf             	dec    %r15
  4014a3:	48 ff c3             	inc    %rbx
  4014a6:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4014ad:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  4014b4:	0f 80 e5 1f 00 00    	jo     0x40349f
  4014ba:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4014c1:	4d 85 ff             	test   %r15,%r15
  4014c4:	0f 84 ed 1f 00 00    	je     0x4034b7
  4014ca:	49 ff cf             	dec    %r15
  4014cd:	48 ff c3             	inc    %rbx
  4014d0:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  4014d7:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  4014de:	49 89 02             	mov    %rax,(%r10)
  4014e1:	4d 85 ff             	test   %r15,%r15
  4014e4:	0f 84 15 20 00 00    	je     0x4034ff
  4014ea:	49 ff cf             	dec    %r15
  4014ed:	48 ff c3             	inc    %rbx
  4014f0:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  4014f7:	00 
  4014f8:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  4014ff:	ba 06 00 00 00       	mov    $0x6,%edx
  401504:	48 39 d0             	cmp    %rdx,%rax
  401507:	0f 85 0a 20 00 00    	jne    0x403517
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
  401551:	0f 84 f0 1f 00 00    	je     0x403547
  401557:	49 ff cf             	dec    %r15
  40155a:	48 ff c3             	inc    %rbx
  40155d:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  401564:	49 3b 85 f8 00 00 00 	cmp    0xf8(%r13),%rax
  40156b:	0f 94 c0             	sete   %al
  40156e:	48 0f b6 c0          	movzbq %al,%rax
  401572:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401579:	4d 85 ff             	test   %r15,%r15
  40157c:	0f 84 dd 1f 00 00    	je     0x40355f
  401582:	49 ff cf             	dec    %r15
  401585:	48 ff c3             	inc    %rbx
  401588:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  40158f:	00 
  401590:	0f 85 40 fe ff ff    	jne    0x4013d6
  401596:	e9 00 00 00 00       	jmp    0x40159b
  40159b:	4d 85 ff             	test   %r15,%r15
  40159e:	0f 84 d3 1f 00 00    	je     0x403577
  4015a4:	49 ff cf             	dec    %r15
  4015a7:	48 ff c3             	inc    %rbx
  4015aa:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4015b1:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  4015b8:	0f 9f c0             	setg   %al
  4015bb:	48 0f b6 c0          	movzbq %al,%rax
  4015bf:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4015c6:	4d 85 ff             	test   %r15,%r15
  4015c9:	0f 84 c0 1f 00 00    	je     0x40358f
  4015cf:	49 ff cf             	dec    %r15
  4015d2:	48 ff c3             	inc    %rbx
  4015d5:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4015dc:	00 
  4015dd:	0f 85 05 00 00 00    	jne    0x4015e8
  4015e3:	e9 4c 10 00 00       	jmp    0x402634
  4015e8:	4d 85 ff             	test   %r15,%r15
  4015eb:	0f 84 b6 1f 00 00    	je     0x4035a7
  4015f1:	49 ff cf             	dec    %r15
  4015f4:	48 ff c3             	inc    %rbx
  4015f7:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4015fe:	49 3b 85 40 00 00 00 	cmp    0x40(%r13),%rax
  401605:	0f 9e c0             	setle  %al
  401608:	48 0f b6 c0          	movzbq %al,%rax
  40160c:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401613:	4d 85 ff             	test   %r15,%r15
  401616:	0f 84 a3 1f 00 00    	je     0x4035bf
  40161c:	49 ff cf             	dec    %r15
  40161f:	48 ff c3             	inc    %rbx
  401622:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401629:	00 
  40162a:	0f 85 05 00 00 00    	jne    0x401635
  401630:	e9 ff 0f 00 00       	jmp    0x402634
  401635:	4d 85 ff             	test   %r15,%r15
  401638:	0f 84 99 1f 00 00    	je     0x4035d7
  40163e:	49 ff cf             	dec    %r15
  401641:	48 ff c3             	inc    %rbx
  401644:	49 8b 85 38 00 00 00 	mov    0x38(%r13),%rax
  40164b:	49 03 85 30 00 00 00 	add    0x30(%r13),%rax
  401652:	0f 80 97 1f 00 00    	jo     0x4035ef
  401658:	49 89 85 38 00 00 00 	mov    %rax,0x38(%r13)
  40165f:	4d 85 ff             	test   %r15,%r15
  401662:	0f 84 9f 1f 00 00    	je     0x403607
  401668:	49 ff cf             	dec    %r15
  40166b:	48 ff c3             	inc    %rbx
  40166e:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  401675:	49 2b 85 30 00 00 00 	sub    0x30(%r13),%rax
  40167c:	0f 80 9d 1f 00 00    	jo     0x40361f
  401682:	49 89 85 40 00 00 00 	mov    %rax,0x40(%r13)
  401689:	4d 85 ff             	test   %r15,%r15
  40168c:	0f 84 a5 1f 00 00    	je     0x403637
  401692:	49 ff cf             	dec    %r15
  401695:	48 ff c3             	inc    %rbx
  401698:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  40169f:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  4016a6:	0f 9f c0             	setg   %al
  4016a9:	48 0f b6 c0          	movzbq %al,%rax
  4016ad:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4016b4:	4d 85 ff             	test   %r15,%r15
  4016b7:	0f 84 92 1f 00 00    	je     0x40364f
  4016bd:	49 ff cf             	dec    %r15
  4016c0:	48 ff c3             	inc    %rbx
  4016c3:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4016ca:	00 
  4016cb:	0f 85 05 fd ff ff    	jne    0x4013d6
  4016d1:	e9 00 00 00 00       	jmp    0x4016d6
  4016d6:	4d 85 ff             	test   %r15,%r15
  4016d9:	0f 84 88 1f 00 00    	je     0x403667
  4016df:	49 ff cf             	dec    %r15
  4016e2:	48 ff c3             	inc    %rbx
  4016e5:	4d 8b 95 48 00 00 00 	mov    0x48(%r13),%r10
  4016ec:	49 8b 02             	mov    (%r10),%rax
  4016ef:	49 89 85 68 00 00 00 	mov    %rax,0x68(%r13)
  4016f6:	4d 85 ff             	test   %r15,%r15
  4016f9:	0f 84 b0 1f 00 00    	je     0x4036af
  4016ff:	49 ff cf             	dec    %r15
  401702:	48 ff c3             	inc    %rbx
  401705:	49 8b 85 48 00 00 00 	mov    0x48(%r13),%rax
  40170c:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  401713:	0f 80 ae 1f 00 00    	jo     0x4036c7
  401719:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401720:	4d 85 ff             	test   %r15,%r15
  401723:	0f 84 b6 1f 00 00    	je     0x4036df
  401729:	49 ff cf             	dec    %r15
  40172c:	48 ff c3             	inc    %rbx
  40172f:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401736:	49 8b 02             	mov    (%r10),%rax
  401739:	49 89 85 70 00 00 00 	mov    %rax,0x70(%r13)
  401740:	4d 85 ff             	test   %r15,%r15
  401743:	0f 84 de 1f 00 00    	je     0x403727
  401749:	49 ff cf             	dec    %r15
  40174c:	48 ff c3             	inc    %rbx
  40174f:	49 8b 85 68 00 00 00 	mov    0x68(%r13),%rax
  401756:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  40175d:	0f 9d c0             	setge  %al
  401760:	48 0f b6 c0          	movzbq %al,%rax
  401764:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  40176b:	4d 85 ff             	test   %r15,%r15
  40176e:	0f 84 cb 1f 00 00    	je     0x40373f
  401774:	49 ff cf             	dec    %r15
  401777:	48 ff c3             	inc    %rbx
  40177a:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401781:	00 
  401782:	0f 85 05 00 00 00    	jne    0x40178d
  401788:	e9 a7 0e 00 00       	jmp    0x402634
  40178d:	4d 85 ff             	test   %r15,%r15
  401790:	0f 84 c1 1f 00 00    	je     0x403757
  401796:	49 ff cf             	dec    %r15
  401799:	48 ff c3             	inc    %rbx
  40179c:	49 8b 85 68 00 00 00 	mov    0x68(%r13),%rax
  4017a3:	49 3b 85 e8 00 00 00 	cmp    0xe8(%r13),%rax
  4017aa:	0f 9e c0             	setle  %al
  4017ad:	48 0f b6 c0          	movzbq %al,%rax
  4017b1:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4017b8:	4d 85 ff             	test   %r15,%r15
  4017bb:	0f 84 ae 1f 00 00    	je     0x40376f
  4017c1:	49 ff cf             	dec    %r15
  4017c4:	48 ff c3             	inc    %rbx
  4017c7:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4017ce:	00 
  4017cf:	0f 85 05 00 00 00    	jne    0x4017da
  4017d5:	e9 5a 0e 00 00       	jmp    0x402634
  4017da:	4d 85 ff             	test   %r15,%r15
  4017dd:	0f 84 a4 1f 00 00    	je     0x403787
  4017e3:	49 ff cf             	dec    %r15
  4017e6:	48 ff c3             	inc    %rbx
  4017e9:	49 8b 85 70 00 00 00 	mov    0x70(%r13),%rax
  4017f0:	49 3b 85 d8 00 00 00 	cmp    0xd8(%r13),%rax
  4017f7:	0f 9d c0             	setge  %al
  4017fa:	48 0f b6 c0          	movzbq %al,%rax
  4017fe:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401805:	4d 85 ff             	test   %r15,%r15
  401808:	0f 84 91 1f 00 00    	je     0x40379f
  40180e:	49 ff cf             	dec    %r15
  401811:	48 ff c3             	inc    %rbx
  401814:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  40181b:	00 
  40181c:	0f 85 05 00 00 00    	jne    0x401827
  401822:	e9 0d 0e 00 00       	jmp    0x402634
  401827:	4d 85 ff             	test   %r15,%r15
  40182a:	0f 84 87 1f 00 00    	je     0x4037b7
  401830:	49 ff cf             	dec    %r15
  401833:	48 ff c3             	inc    %rbx
  401836:	49 8b 85 70 00 00 00 	mov    0x70(%r13),%rax
  40183d:	49 3b 85 f0 00 00 00 	cmp    0xf0(%r13),%rax
  401844:	0f 9e c0             	setle  %al
  401847:	48 0f b6 c0          	movzbq %al,%rax
  40184b:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401852:	4d 85 ff             	test   %r15,%r15
  401855:	0f 84 74 1f 00 00    	je     0x4037cf
  40185b:	49 ff cf             	dec    %r15
  40185e:	48 ff c3             	inc    %rbx
  401861:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401868:	00 
  401869:	0f 85 05 00 00 00    	jne    0x401874
  40186f:	e9 c0 0d 00 00       	jmp    0x402634
  401874:	4d 85 ff             	test   %r15,%r15
  401877:	0f 84 6a 1f 00 00    	je     0x4037e7
  40187d:	49 ff cf             	dec    %r15
  401880:	48 ff c3             	inc    %rbx
  401883:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  40188a:	49 8b 85 d8 00 00 00 	mov    0xd8(%r13),%rax
  401891:	49 89 02             	mov    %rax,(%r10)
  401894:	4d 85 ff             	test   %r15,%r15
  401897:	0f 84 92 1f 00 00    	je     0x40382f
  40189d:	49 ff cf             	dec    %r15
  4018a0:	48 ff c3             	inc    %rbx
  4018a3:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4018aa:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  4018b1:	0f 80 90 1f 00 00    	jo     0x403847
  4018b7:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4018be:	4d 85 ff             	test   %r15,%r15
  4018c1:	0f 84 98 1f 00 00    	je     0x40385f
  4018c7:	49 ff cf             	dec    %r15
  4018ca:	48 ff c3             	inc    %rbx
  4018cd:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  4018d4:	49 8b 85 58 00 00 00 	mov    0x58(%r13),%rax
  4018db:	49 89 02             	mov    %rax,(%r10)
  4018de:	4d 85 ff             	test   %r15,%r15
  4018e1:	0f 84 c0 1f 00 00    	je     0x4038a7
  4018e7:	49 ff cf             	dec    %r15
  4018ea:	48 ff c3             	inc    %rbx
  4018ed:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4018f4:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  4018fb:	0f 80 be 1f 00 00    	jo     0x4038bf
  401901:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401908:	4d 85 ff             	test   %r15,%r15
  40190b:	0f 84 c6 1f 00 00    	je     0x4038d7
  401911:	49 ff cf             	dec    %r15
  401914:	48 ff c3             	inc    %rbx
  401917:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40191e:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401925:	49 89 02             	mov    %rax,(%r10)
  401928:	4d 85 ff             	test   %r15,%r15
  40192b:	0f 84 ee 1f 00 00    	je     0x40391f
  401931:	49 ff cf             	dec    %r15
  401934:	48 ff c3             	inc    %rbx
  401937:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  40193e:	00 
  40193f:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  401946:	ba 06 00 00 00       	mov    $0x6,%edx
  40194b:	48 39 d0             	cmp    %rdx,%rax
  40194e:	0f 85 e3 1f 00 00    	jne    0x403937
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
  401998:	0f 84 c9 1f 00 00    	je     0x403967
  40199e:	49 ff cf             	dec    %r15
  4019a1:	48 ff c3             	inc    %rbx
  4019a4:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4019ab:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  4019b2:	0f 94 c0             	sete   %al
  4019b5:	48 0f b6 c0          	movzbq %al,%rax
  4019b9:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4019c0:	4d 85 ff             	test   %r15,%r15
  4019c3:	0f 84 b6 1f 00 00    	je     0x40397f
  4019c9:	49 ff cf             	dec    %r15
  4019cc:	48 ff c3             	inc    %rbx
  4019cf:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4019d6:	00 
  4019d7:	0f 85 05 00 00 00    	jne    0x4019e2
  4019dd:	e9 52 0c 00 00       	jmp    0x402634
  4019e2:	4d 85 ff             	test   %r15,%r15
  4019e5:	0f 84 ac 1f 00 00    	je     0x403997
  4019eb:	49 ff cf             	dec    %r15
  4019ee:	48 ff c3             	inc    %rbx
  4019f1:	49 8b 85 70 00 00 00 	mov    0x70(%r13),%rax
  4019f8:	49 89 85 78 00 00 00 	mov    %rax,0x78(%r13)
  4019ff:	4d 85 ff             	test   %r15,%r15
  401a02:	0f 84 a7 1f 00 00    	je     0x4039af
  401a08:	49 ff cf             	dec    %r15
  401a0b:	48 ff c3             	inc    %rbx
  401a0e:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401a15:	49 89 85 80 00 00 00 	mov    %rax,0x80(%r13)
  401a1c:	4d 85 ff             	test   %r15,%r15
  401a1f:	0f 84 a2 1f 00 00    	je     0x4039c7
  401a25:	49 ff cf             	dec    %r15
  401a28:	48 ff c3             	inc    %rbx
  401a2b:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401a32:	49 89 85 88 00 00 00 	mov    %rax,0x88(%r13)
  401a39:	4d 85 ff             	test   %r15,%r15
  401a3c:	0f 84 9d 1f 00 00    	je     0x4039df
  401a42:	49 ff cf             	dec    %r15
  401a45:	48 ff c3             	inc    %rbx
  401a48:	e9 07 0c 00 00       	jmp    0x402654
  401a4d:	4d 85 ff             	test   %r15,%r15
  401a50:	0f 84 a1 1f 00 00    	je     0x4039f7
  401a56:	49 ff cf             	dec    %r15
  401a59:	48 ff c3             	inc    %rbx
  401a5c:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  401a63:	49 8b 85 d8 00 00 00 	mov    0xd8(%r13),%rax
  401a6a:	49 89 02             	mov    %rax,(%r10)
  401a6d:	4d 85 ff             	test   %r15,%r15
  401a70:	0f 84 c9 1f 00 00    	je     0x403a3f
  401a76:	49 ff cf             	dec    %r15
  401a79:	48 ff c3             	inc    %rbx
  401a7c:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401a83:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  401a8a:	0f 80 c7 1f 00 00    	jo     0x403a57
  401a90:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401a97:	4d 85 ff             	test   %r15,%r15
  401a9a:	0f 84 cf 1f 00 00    	je     0x403a6f
  401aa0:	49 ff cf             	dec    %r15
  401aa3:	48 ff c3             	inc    %rbx
  401aa6:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401aad:	49 8b 85 60 00 00 00 	mov    0x60(%r13),%rax
  401ab4:	49 89 02             	mov    %rax,(%r10)
  401ab7:	4d 85 ff             	test   %r15,%r15
  401aba:	0f 84 f7 1f 00 00    	je     0x403ab7
  401ac0:	49 ff cf             	dec    %r15
  401ac3:	48 ff c3             	inc    %rbx
  401ac6:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401acd:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  401ad4:	0f 80 f5 1f 00 00    	jo     0x403acf
  401ada:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401ae1:	4d 85 ff             	test   %r15,%r15
  401ae4:	0f 84 fd 1f 00 00    	je     0x403ae7
  401aea:	49 ff cf             	dec    %r15
  401aed:	48 ff c3             	inc    %rbx
  401af0:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401af7:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401afe:	49 89 02             	mov    %rax,(%r10)
  401b01:	4d 85 ff             	test   %r15,%r15
  401b04:	0f 84 25 20 00 00    	je     0x403b2f
  401b0a:	49 ff cf             	dec    %r15
  401b0d:	48 ff c3             	inc    %rbx
  401b10:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401b17:	49 03 85 28 01 00 00 	add    0x128(%r13),%rax
  401b1e:	0f 80 23 20 00 00    	jo     0x403b47
  401b24:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401b2b:	4d 85 ff             	test   %r15,%r15
  401b2e:	0f 84 2b 20 00 00    	je     0x403b5f
  401b34:	49 ff cf             	dec    %r15
  401b37:	48 ff c3             	inc    %rbx
  401b3a:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401b41:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401b48:	49 89 02             	mov    %rax,(%r10)
  401b4b:	4d 85 ff             	test   %r15,%r15
  401b4e:	0f 84 53 20 00 00    	je     0x403ba7
  401b54:	49 ff cf             	dec    %r15
  401b57:	48 ff c3             	inc    %rbx
  401b5a:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401b61:	49 03 85 30 01 00 00 	add    0x130(%r13),%rax
  401b68:	0f 80 51 20 00 00    	jo     0x403bbf
  401b6e:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401b75:	4d 85 ff             	test   %r15,%r15
  401b78:	0f 84 59 20 00 00    	je     0x403bd7
  401b7e:	49 ff cf             	dec    %r15
  401b81:	48 ff c3             	inc    %rbx
  401b84:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401b8b:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401b92:	49 89 02             	mov    %rax,(%r10)
  401b95:	4d 85 ff             	test   %r15,%r15
  401b98:	0f 84 81 20 00 00    	je     0x403c1f
  401b9e:	49 ff cf             	dec    %r15
  401ba1:	48 ff c3             	inc    %rbx
  401ba4:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  401bab:	49 03 85 38 01 00 00 	add    0x138(%r13),%rax
  401bb2:	0f 80 7f 20 00 00    	jo     0x403c37
  401bb8:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401bbf:	4d 85 ff             	test   %r15,%r15
  401bc2:	0f 84 87 20 00 00    	je     0x403c4f
  401bc8:	49 ff cf             	dec    %r15
  401bcb:	48 ff c3             	inc    %rbx
  401bce:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401bd5:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  401bdc:	49 89 02             	mov    %rax,(%r10)
  401bdf:	4d 85 ff             	test   %r15,%r15
  401be2:	0f 84 af 20 00 00    	je     0x403c97
  401be8:	49 ff cf             	dec    %r15
  401beb:	48 ff c3             	inc    %rbx
  401bee:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  401bf5:	00 
  401bf6:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  401bfd:	ba 06 00 00 00       	mov    $0x6,%edx
  401c02:	48 39 d0             	cmp    %rdx,%rax
  401c05:	0f 85 a4 20 00 00    	jne    0x403caf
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
  401c4f:	0f 84 8a 20 00 00    	je     0x403cdf
  401c55:	49 ff cf             	dec    %r15
  401c58:	48 ff c3             	inc    %rbx
  401c5b:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  401c62:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401c69:	0f 94 c0             	sete   %al
  401c6c:	48 0f b6 c0          	movzbq %al,%rax
  401c70:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401c77:	4d 85 ff             	test   %r15,%r15
  401c7a:	0f 84 77 20 00 00    	je     0x403cf7
  401c80:	49 ff cf             	dec    %r15
  401c83:	48 ff c3             	inc    %rbx
  401c86:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401c8d:	00 
  401c8e:	0f 85 05 00 00 00    	jne    0x401c99
  401c94:	e9 9b 09 00 00       	jmp    0x402634
  401c99:	4d 85 ff             	test   %r15,%r15
  401c9c:	0f 84 6d 20 00 00    	je     0x403d0f
  401ca2:	49 ff cf             	dec    %r15
  401ca5:	48 ff c3             	inc    %rbx
  401ca8:	4d 8b 95 58 00 00 00 	mov    0x58(%r13),%r10
  401caf:	49 8b 02             	mov    (%r10),%rax
  401cb2:	49 89 85 a0 00 00 00 	mov    %rax,0xa0(%r13)
  401cb9:	4d 85 ff             	test   %r15,%r15
  401cbc:	0f 84 95 20 00 00    	je     0x403d57
  401cc2:	49 ff cf             	dec    %r15
  401cc5:	48 ff c3             	inc    %rbx
  401cc8:	49 8b 85 58 00 00 00 	mov    0x58(%r13),%rax
  401ccf:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  401cd6:	0f 80 93 20 00 00    	jo     0x403d6f
  401cdc:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401ce3:	4d 85 ff             	test   %r15,%r15
  401ce6:	0f 84 9b 20 00 00    	je     0x403d87
  401cec:	49 ff cf             	dec    %r15
  401cef:	48 ff c3             	inc    %rbx
  401cf2:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401cf9:	49 8b 02             	mov    (%r10),%rax
  401cfc:	49 89 85 a8 00 00 00 	mov    %rax,0xa8(%r13)
  401d03:	4d 85 ff             	test   %r15,%r15
  401d06:	0f 84 c3 20 00 00    	je     0x403dcf
  401d0c:	49 ff cf             	dec    %r15
  401d0f:	48 ff c3             	inc    %rbx
  401d12:	4d 8b 95 60 00 00 00 	mov    0x60(%r13),%r10
  401d19:	49 8b 02             	mov    (%r10),%rax
  401d1c:	49 89 85 b0 00 00 00 	mov    %rax,0xb0(%r13)
  401d23:	4d 85 ff             	test   %r15,%r15
  401d26:	0f 84 eb 20 00 00    	je     0x403e17
  401d2c:	49 ff cf             	dec    %r15
  401d2f:	48 ff c3             	inc    %rbx
  401d32:	49 8b 85 60 00 00 00 	mov    0x60(%r13),%rax
  401d39:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  401d40:	0f 80 e9 20 00 00    	jo     0x403e2f
  401d46:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  401d4d:	4d 85 ff             	test   %r15,%r15
  401d50:	0f 84 f1 20 00 00    	je     0x403e47
  401d56:	49 ff cf             	dec    %r15
  401d59:	48 ff c3             	inc    %rbx
  401d5c:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  401d63:	49 8b 02             	mov    (%r10),%rax
  401d66:	49 89 85 b8 00 00 00 	mov    %rax,0xb8(%r13)
  401d6d:	4d 85 ff             	test   %r15,%r15
  401d70:	0f 84 19 21 00 00    	je     0x403e8f
  401d76:	49 ff cf             	dec    %r15
  401d79:	48 ff c3             	inc    %rbx
  401d7c:	49 8b 85 a8 00 00 00 	mov    0xa8(%r13),%rax
  401d83:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401d8a:	0f 9d c0             	setge  %al
  401d8d:	48 0f b6 c0          	movzbq %al,%rax
  401d91:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401d98:	4d 85 ff             	test   %r15,%r15
  401d9b:	0f 84 06 21 00 00    	je     0x403ea7
  401da1:	49 ff cf             	dec    %r15
  401da4:	48 ff c3             	inc    %rbx
  401da7:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401dae:	00 
  401daf:	0f 85 05 00 00 00    	jne    0x401dba
  401db5:	e9 7a 08 00 00       	jmp    0x402634
  401dba:	4d 85 ff             	test   %r15,%r15
  401dbd:	0f 84 fc 20 00 00    	je     0x403ebf
  401dc3:	49 ff cf             	dec    %r15
  401dc6:	48 ff c3             	inc    %rbx
  401dc9:	49 8b 85 a8 00 00 00 	mov    0xa8(%r13),%rax
  401dd0:	49 3b 85 08 01 00 00 	cmp    0x108(%r13),%rax
  401dd7:	0f 9c c0             	setl   %al
  401dda:	48 0f b6 c0          	movzbq %al,%rax
  401dde:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401de5:	4d 85 ff             	test   %r15,%r15
  401de8:	0f 84 e9 20 00 00    	je     0x403ed7
  401dee:	49 ff cf             	dec    %r15
  401df1:	48 ff c3             	inc    %rbx
  401df4:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401dfb:	00 
  401dfc:	0f 85 05 00 00 00    	jne    0x401e07
  401e02:	e9 2d 08 00 00       	jmp    0x402634
  401e07:	4d 85 ff             	test   %r15,%r15
  401e0a:	0f 84 df 20 00 00    	je     0x403eef
  401e10:	49 ff cf             	dec    %r15
  401e13:	48 ff c3             	inc    %rbx
  401e16:	49 8b 85 b8 00 00 00 	mov    0xb8(%r13),%rax
  401e1d:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401e24:	0f 9d c0             	setge  %al
  401e27:	48 0f b6 c0          	movzbq %al,%rax
  401e2b:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401e32:	4d 85 ff             	test   %r15,%r15
  401e35:	0f 84 cc 20 00 00    	je     0x403f07
  401e3b:	49 ff cf             	dec    %r15
  401e3e:	48 ff c3             	inc    %rbx
  401e41:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401e48:	00 
  401e49:	0f 85 05 00 00 00    	jne    0x401e54
  401e4f:	e9 e0 07 00 00       	jmp    0x402634
  401e54:	4d 85 ff             	test   %r15,%r15
  401e57:	0f 84 c2 20 00 00    	je     0x403f1f
  401e5d:	49 ff cf             	dec    %r15
  401e60:	48 ff c3             	inc    %rbx
  401e63:	49 8b 85 b8 00 00 00 	mov    0xb8(%r13),%rax
  401e6a:	49 3b 85 08 01 00 00 	cmp    0x108(%r13),%rax
  401e71:	0f 9c c0             	setl   %al
  401e74:	48 0f b6 c0          	movzbq %al,%rax
  401e78:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401e7f:	4d 85 ff             	test   %r15,%r15
  401e82:	0f 84 af 20 00 00    	je     0x403f37
  401e88:	49 ff cf             	dec    %r15
  401e8b:	48 ff c3             	inc    %rbx
  401e8e:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401e95:	00 
  401e96:	0f 85 05 00 00 00    	jne    0x401ea1
  401e9c:	e9 93 07 00 00       	jmp    0x402634
  401ea1:	4d 85 ff             	test   %r15,%r15
  401ea4:	0f 84 a5 20 00 00    	je     0x403f4f
  401eaa:	49 ff cf             	dec    %r15
  401ead:	48 ff c3             	inc    %rbx
  401eb0:	49 8b 85 b0 00 00 00 	mov    0xb0(%r13),%rax
  401eb7:	49 2b 85 a0 00 00 00 	sub    0xa0(%r13),%rax
  401ebe:	0f 80 a3 20 00 00    	jo     0x403f67
  401ec4:	49 89 85 c0 00 00 00 	mov    %rax,0xc0(%r13)
  401ecb:	4d 85 ff             	test   %r15,%r15
  401ece:	0f 84 ab 20 00 00    	je     0x403f7f
  401ed4:	49 ff cf             	dec    %r15
  401ed7:	48 ff c3             	inc    %rbx
  401eda:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  401ee1:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401ee8:	0f 9d c0             	setge  %al
  401eeb:	48 0f b6 c0          	movzbq %al,%rax
  401eef:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401ef6:	4d 85 ff             	test   %r15,%r15
  401ef9:	0f 84 98 20 00 00    	je     0x403f97
  401eff:	49 ff cf             	dec    %r15
  401f02:	48 ff c3             	inc    %rbx
  401f05:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401f0c:	00 
  401f0d:	0f 85 05 00 00 00    	jne    0x401f18
  401f13:	e9 1c 07 00 00       	jmp    0x402634
  401f18:	4d 85 ff             	test   %r15,%r15
  401f1b:	0f 84 8e 20 00 00    	je     0x403faf
  401f21:	49 ff cf             	dec    %r15
  401f24:	48 ff c3             	inc    %rbx
  401f27:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  401f2e:	49 0f af 85 08 01 00 	imul   0x108(%r13),%rax
  401f35:	00 
  401f36:	0f 80 8b 20 00 00    	jo     0x403fc7
  401f3c:	49 89 85 c0 00 00 00 	mov    %rax,0xc0(%r13)
  401f43:	4d 85 ff             	test   %r15,%r15
  401f46:	0f 84 93 20 00 00    	je     0x403fdf
  401f4c:	49 ff cf             	dec    %r15
  401f4f:	48 ff c3             	inc    %rbx
  401f52:	49 8b 85 b8 00 00 00 	mov    0xb8(%r13),%rax
  401f59:	49 2b 85 a8 00 00 00 	sub    0xa8(%r13),%rax
  401f60:	0f 80 91 20 00 00    	jo     0x403ff7
  401f66:	49 89 85 c8 00 00 00 	mov    %rax,0xc8(%r13)
  401f6d:	4d 85 ff             	test   %r15,%r15
  401f70:	0f 84 99 20 00 00    	je     0x40400f
  401f76:	49 ff cf             	dec    %r15
  401f79:	48 ff c3             	inc    %rbx
  401f7c:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  401f83:	49 03 85 c8 00 00 00 	add    0xc8(%r13),%rax
  401f8a:	0f 80 97 20 00 00    	jo     0x404027
  401f90:	49 89 85 c0 00 00 00 	mov    %rax,0xc0(%r13)
  401f97:	4d 85 ff             	test   %r15,%r15
  401f9a:	0f 84 9f 20 00 00    	je     0x40403f
  401fa0:	49 ff cf             	dec    %r15
  401fa3:	48 ff c3             	inc    %rbx
  401fa6:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  401fad:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  401fb4:	0f 9d c0             	setge  %al
  401fb7:	48 0f b6 c0          	movzbq %al,%rax
  401fbb:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  401fc2:	4d 85 ff             	test   %r15,%r15
  401fc5:	0f 84 8c 20 00 00    	je     0x404057
  401fcb:	49 ff cf             	dec    %r15
  401fce:	48 ff c3             	inc    %rbx
  401fd1:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  401fd8:	00 
  401fd9:	0f 85 05 00 00 00    	jne    0x401fe4
  401fdf:	e9 50 06 00 00       	jmp    0x402634
  401fe4:	4d 85 ff             	test   %r15,%r15
  401fe7:	0f 84 82 20 00 00    	je     0x40406f
  401fed:	49 ff cf             	dec    %r15
  401ff0:	48 ff c3             	inc    %rbx
  401ff3:	4d 8b 95 50 00 00 00 	mov    0x50(%r13),%r10
  401ffa:	49 8b 85 88 00 00 00 	mov    0x88(%r13),%rax
  402001:	49 89 02             	mov    %rax,(%r10)
  402004:	4d 85 ff             	test   %r15,%r15
  402007:	0f 84 aa 20 00 00    	je     0x4040b7
  40200d:	49 ff cf             	dec    %r15
  402010:	48 ff c3             	inc    %rbx
  402013:	49 8b 85 50 00 00 00 	mov    0x50(%r13),%rax
  40201a:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  402021:	0f 80 a8 20 00 00    	jo     0x4040cf
  402027:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  40202e:	4d 85 ff             	test   %r15,%r15
  402031:	0f 84 b0 20 00 00    	je     0x4040e7
  402037:	49 ff cf             	dec    %r15
  40203a:	48 ff c3             	inc    %rbx
  40203d:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402044:	49 8b 85 c0 00 00 00 	mov    0xc0(%r13),%rax
  40204b:	49 89 02             	mov    %rax,(%r10)
  40204e:	4d 85 ff             	test   %r15,%r15
  402051:	0f 84 d8 20 00 00    	je     0x40412f
  402057:	49 ff cf             	dec    %r15
  40205a:	48 ff c3             	inc    %rbx
  40205d:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  402064:	49 8b 85 d8 00 00 00 	mov    0xd8(%r13),%rax
  40206b:	49 89 02             	mov    %rax,(%r10)
  40206e:	4d 85 ff             	test   %r15,%r15
  402071:	0f 84 00 21 00 00    	je     0x404177
  402077:	49 ff cf             	dec    %r15
  40207a:	48 ff c3             	inc    %rbx
  40207d:	49 8b 85 50 00 00 00 	mov    0x50(%r13),%rax
  402084:	49 89 85 38 00 00 00 	mov    %rax,0x38(%r13)
  40208b:	4d 85 ff             	test   %r15,%r15
  40208e:	0f 84 fb 20 00 00    	je     0x40418f
  402094:	49 ff cf             	dec    %r15
  402097:	48 ff c3             	inc    %rbx
  40209a:	49 8b 85 e0 00 00 00 	mov    0xe0(%r13),%rax
  4020a1:	49 89 85 40 00 00 00 	mov    %rax,0x40(%r13)
  4020a8:	4d 85 ff             	test   %r15,%r15
  4020ab:	0f 84 f6 20 00 00    	je     0x4041a7
  4020b1:	49 ff cf             	dec    %r15
  4020b4:	48 ff c3             	inc    %rbx
  4020b7:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  4020be:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  4020c5:	4d 85 ff             	test   %r15,%r15
  4020c8:	0f 84 f1 20 00 00    	je     0x4041bf
  4020ce:	49 ff cf             	dec    %r15
  4020d1:	48 ff c3             	inc    %rbx
  4020d4:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  4020db:	49 03 85 d8 00 00 00 	add    0xd8(%r13),%rax
  4020e2:	0f 80 ef 20 00 00    	jo     0x4041d7
  4020e8:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  4020ef:	4d 85 ff             	test   %r15,%r15
  4020f2:	0f 84 f7 20 00 00    	je     0x4041ef
  4020f8:	49 ff cf             	dec    %r15
  4020fb:	48 ff c3             	inc    %rbx
  4020fe:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  402105:	49 3b 85 20 01 00 00 	cmp    0x120(%r13),%rax
  40210c:	0f 9e c0             	setle  %al
  40210f:	48 0f b6 c0          	movzbq %al,%rax
  402113:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  40211a:	4d 85 ff             	test   %r15,%r15
  40211d:	0f 84 e4 20 00 00    	je     0x404207
  402123:	49 ff cf             	dec    %r15
  402126:	48 ff c3             	inc    %rbx
  402129:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402130:	00 
  402131:	0f 85 05 00 00 00    	jne    0x40213c
  402137:	e9 f8 04 00 00       	jmp    0x402634
  40213c:	4d 85 ff             	test   %r15,%r15
  40213f:	0f 84 da 20 00 00    	je     0x40421f
  402145:	49 ff cf             	dec    %r15
  402148:	48 ff c3             	inc    %rbx
  40214b:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402152:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  402159:	0f 80 d8 20 00 00    	jo     0x404237
  40215f:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402166:	4d 85 ff             	test   %r15,%r15
  402169:	0f 84 e0 20 00 00    	je     0x40424f
  40216f:	49 ff cf             	dec    %r15
  402172:	48 ff c3             	inc    %rbx
  402175:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40217c:	49 8b 85 38 00 00 00 	mov    0x38(%r13),%rax
  402183:	49 89 02             	mov    %rax,(%r10)
  402186:	4d 85 ff             	test   %r15,%r15
  402189:	0f 84 08 21 00 00    	je     0x404297
  40218f:	49 ff cf             	dec    %r15
  402192:	48 ff c3             	inc    %rbx
  402195:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  40219c:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  4021a3:	0f 80 06 21 00 00    	jo     0x4042af
  4021a9:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4021b0:	4d 85 ff             	test   %r15,%r15
  4021b3:	0f 84 0e 21 00 00    	je     0x4042c7
  4021b9:	49 ff cf             	dec    %r15
  4021bc:	48 ff c3             	inc    %rbx
  4021bf:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  4021c6:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  4021cd:	49 89 02             	mov    %rax,(%r10)
  4021d0:	4d 85 ff             	test   %r15,%r15
  4021d3:	0f 84 36 21 00 00    	je     0x40430f
  4021d9:	49 ff cf             	dec    %r15
  4021dc:	48 ff c3             	inc    %rbx
  4021df:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  4021e6:	00 
  4021e7:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  4021ee:	ba 06 00 00 00       	mov    $0x6,%edx
  4021f3:	48 39 d0             	cmp    %rdx,%rax
  4021f6:	0f 85 2b 21 00 00    	jne    0x404327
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
  402240:	0f 84 11 21 00 00    	je     0x404357
  402246:	49 ff cf             	dec    %r15
  402249:	48 ff c3             	inc    %rbx
  40224c:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  402253:	49 3b 85 f8 00 00 00 	cmp    0xf8(%r13),%rax
  40225a:	0f 94 c0             	sete   %al
  40225d:	48 0f b6 c0          	movzbq %al,%rax
  402261:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  402268:	4d 85 ff             	test   %r15,%r15
  40226b:	0f 84 fe 20 00 00    	je     0x40436f
  402271:	49 ff cf             	dec    %r15
  402274:	48 ff c3             	inc    %rbx
  402277:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  40227e:	00 
  40227f:	0f 85 40 fe ff ff    	jne    0x4020c5
  402285:	e9 00 00 00 00       	jmp    0x40228a
  40228a:	4d 85 ff             	test   %r15,%r15
  40228d:	0f 84 f4 20 00 00    	je     0x404387
  402293:	49 ff cf             	dec    %r15
  402296:	48 ff c3             	inc    %rbx
  402299:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4022a0:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  4022a7:	0f 9f c0             	setg   %al
  4022aa:	48 0f b6 c0          	movzbq %al,%rax
  4022ae:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4022b5:	4d 85 ff             	test   %r15,%r15
  4022b8:	0f 84 e1 20 00 00    	je     0x40439f
  4022be:	49 ff cf             	dec    %r15
  4022c1:	48 ff c3             	inc    %rbx
  4022c4:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4022cb:	00 
  4022cc:	0f 85 05 00 00 00    	jne    0x4022d7
  4022d2:	e9 5d 03 00 00       	jmp    0x402634
  4022d7:	4d 85 ff             	test   %r15,%r15
  4022da:	0f 84 d7 20 00 00    	je     0x4043b7
  4022e0:	49 ff cf             	dec    %r15
  4022e3:	48 ff c3             	inc    %rbx
  4022e6:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4022ed:	49 3b 85 40 00 00 00 	cmp    0x40(%r13),%rax
  4022f4:	0f 9e c0             	setle  %al
  4022f7:	48 0f b6 c0          	movzbq %al,%rax
  4022fb:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  402302:	4d 85 ff             	test   %r15,%r15
  402305:	0f 84 c4 20 00 00    	je     0x4043cf
  40230b:	49 ff cf             	dec    %r15
  40230e:	48 ff c3             	inc    %rbx
  402311:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402318:	00 
  402319:	0f 85 05 00 00 00    	jne    0x402324
  40231f:	e9 10 03 00 00       	jmp    0x402634
  402324:	4d 85 ff             	test   %r15,%r15
  402327:	0f 84 ba 20 00 00    	je     0x4043e7
  40232d:	49 ff cf             	dec    %r15
  402330:	48 ff c3             	inc    %rbx
  402333:	49 8b 85 38 00 00 00 	mov    0x38(%r13),%rax
  40233a:	49 03 85 30 00 00 00 	add    0x30(%r13),%rax
  402341:	0f 80 b8 20 00 00    	jo     0x4043ff
  402347:	49 89 85 38 00 00 00 	mov    %rax,0x38(%r13)
  40234e:	4d 85 ff             	test   %r15,%r15
  402351:	0f 84 c0 20 00 00    	je     0x404417
  402357:	49 ff cf             	dec    %r15
  40235a:	48 ff c3             	inc    %rbx
  40235d:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  402364:	49 2b 85 30 00 00 00 	sub    0x30(%r13),%rax
  40236b:	0f 80 be 20 00 00    	jo     0x40442f
  402371:	49 89 85 40 00 00 00 	mov    %rax,0x40(%r13)
  402378:	4d 85 ff             	test   %r15,%r15
  40237b:	0f 84 c6 20 00 00    	je     0x404447
  402381:	49 ff cf             	dec    %r15
  402384:	48 ff c3             	inc    %rbx
  402387:	49 8b 85 40 00 00 00 	mov    0x40(%r13),%rax
  40238e:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  402395:	0f 9f c0             	setg   %al
  402398:	48 0f b6 c0          	movzbq %al,%rax
  40239c:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4023a3:	4d 85 ff             	test   %r15,%r15
  4023a6:	0f 84 b3 20 00 00    	je     0x40445f
  4023ac:	49 ff cf             	dec    %r15
  4023af:	48 ff c3             	inc    %rbx
  4023b2:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4023b9:	00 
  4023ba:	0f 85 05 fd ff ff    	jne    0x4020c5
  4023c0:	e9 00 00 00 00       	jmp    0x4023c5
  4023c5:	4d 85 ff             	test   %r15,%r15
  4023c8:	0f 84 a9 20 00 00    	je     0x404477
  4023ce:	49 ff cf             	dec    %r15
  4023d1:	48 ff c3             	inc    %rbx
  4023d4:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  4023db:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  4023e2:	49 89 02             	mov    %rax,(%r10)
  4023e5:	4d 85 ff             	test   %r15,%r15
  4023e8:	0f 84 d1 20 00 00    	je     0x4044bf
  4023ee:	49 ff cf             	dec    %r15
  4023f1:	48 ff c3             	inc    %rbx
  4023f4:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4023fb:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  402402:	0f 80 cf 20 00 00    	jo     0x4044d7
  402408:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  40240f:	4d 85 ff             	test   %r15,%r15
  402412:	0f 84 d7 20 00 00    	je     0x4044ef
  402418:	49 ff cf             	dec    %r15
  40241b:	48 ff c3             	inc    %rbx
  40241e:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402425:	49 8b 85 48 00 00 00 	mov    0x48(%r13),%rax
  40242c:	49 89 02             	mov    %rax,(%r10)
  40242f:	4d 85 ff             	test   %r15,%r15
  402432:	0f 84 ff 20 00 00    	je     0x404537
  402438:	49 ff cf             	dec    %r15
  40243b:	48 ff c3             	inc    %rbx
  40243e:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402445:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  40244c:	0f 80 fd 20 00 00    	jo     0x40454f
  402452:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402459:	4d 85 ff             	test   %r15,%r15
  40245c:	0f 84 05 21 00 00    	je     0x404567
  402462:	49 ff cf             	dec    %r15
  402465:	48 ff c3             	inc    %rbx
  402468:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  40246f:	49 8b 85 d8 00 00 00 	mov    0xd8(%r13),%rax
  402476:	49 89 02             	mov    %rax,(%r10)
  402479:	4d 85 ff             	test   %r15,%r15
  40247c:	0f 84 2d 21 00 00    	je     0x4045af
  402482:	49 ff cf             	dec    %r15
  402485:	48 ff c3             	inc    %rbx
  402488:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  40248f:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  402496:	4d 85 ff             	test   %r15,%r15
  402499:	0f 84 28 21 00 00    	je     0x4045c7
  40249f:	49 ff cf             	dec    %r15
  4024a2:	48 ff c3             	inc    %rbx
  4024a5:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  4024ac:	49 03 85 d8 00 00 00 	add    0xd8(%r13),%rax
  4024b3:	0f 80 26 21 00 00    	jo     0x4045df
  4024b9:	49 89 85 18 01 00 00 	mov    %rax,0x118(%r13)
  4024c0:	4d 85 ff             	test   %r15,%r15
  4024c3:	0f 84 2e 21 00 00    	je     0x4045f7
  4024c9:	49 ff cf             	dec    %r15
  4024cc:	48 ff c3             	inc    %rbx
  4024cf:	49 8b 85 18 01 00 00 	mov    0x118(%r13),%rax
  4024d6:	49 3b 85 20 01 00 00 	cmp    0x120(%r13),%rax
  4024dd:	0f 9e c0             	setle  %al
  4024e0:	48 0f b6 c0          	movzbq %al,%rax
  4024e4:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4024eb:	4d 85 ff             	test   %r15,%r15
  4024ee:	0f 84 1b 21 00 00    	je     0x40460f
  4024f4:	49 ff cf             	dec    %r15
  4024f7:	48 ff c3             	inc    %rbx
  4024fa:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402501:	00 
  402502:	0f 85 05 00 00 00    	jne    0x40250d
  402508:	e9 27 01 00 00       	jmp    0x402634
  40250d:	4d 85 ff             	test   %r15,%r15
  402510:	0f 84 11 21 00 00    	je     0x404627
  402516:	49 ff cf             	dec    %r15
  402519:	48 ff c3             	inc    %rbx
  40251c:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  402523:	00 
  402524:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  40252b:	ba 06 00 00 00       	mov    $0x6,%edx
  402530:	48 39 d0             	cmp    %rdx,%rax
  402533:	0f 85 06 21 00 00    	jne    0x40463f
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
  40257d:	0f 84 ec 20 00 00    	je     0x40466f
  402583:	49 ff cf             	dec    %r15
  402586:	48 ff c3             	inc    %rbx
  402589:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  402590:	49 3b 85 f8 00 00 00 	cmp    0xf8(%r13),%rax
  402597:	0f 94 c0             	sete   %al
  40259a:	48 0f b6 c0          	movzbq %al,%rax
  40259e:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4025a5:	4d 85 ff             	test   %r15,%r15
  4025a8:	0f 84 d9 20 00 00    	je     0x404687
  4025ae:	49 ff cf             	dec    %r15
  4025b1:	48 ff c3             	inc    %rbx
  4025b4:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  4025bb:	00 
  4025bc:	0f 85 d4 fe ff ff    	jne    0x402496
  4025c2:	e9 00 00 00 00       	jmp    0x4025c7
  4025c7:	4d 85 ff             	test   %r15,%r15
  4025ca:	0f 84 cf 20 00 00    	je     0x40469f
  4025d0:	49 ff cf             	dec    %r15
  4025d3:	48 ff c3             	inc    %rbx
  4025d6:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4025dd:	49 3b 85 d8 00 00 00 	cmp    0xd8(%r13),%rax
  4025e4:	0f 94 c0             	sete   %al
  4025e7:	48 0f b6 c0          	movzbq %al,%rax
  4025eb:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4025f2:	4d 85 ff             	test   %r15,%r15
  4025f5:	0f 84 bc 20 00 00    	je     0x4046b7
  4025fb:	49 ff cf             	dec    %r15
  4025fe:	48 ff c3             	inc    %rbx
  402601:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402608:	00 
  402609:	0f 85 05 00 00 00    	jne    0x402614
  40260f:	e9 20 00 00 00       	jmp    0x402634
  402614:	4d 85 ff             	test   %r15,%r15
  402617:	0f 84 b2 20 00 00    	je     0x4046cf
  40261d:	49 ff cf             	dec    %r15
  402620:	48 ff c3             	inc    %rbx
  402623:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  40262a:	49 89 44 24 50       	mov    %rax,0x50(%r12)
  40262f:	e9 77 09 00 00       	jmp    0x402fab
  402634:	4d 85 ff             	test   %r15,%r15
  402637:	0f 84 aa 20 00 00    	je     0x4046e7
  40263d:	49 ff cf             	dec    %r15
  402640:	48 ff c3             	inc    %rbx
  402643:	49 8b 85 40 01 00 00 	mov    0x140(%r13),%rax
  40264a:	49 89 44 24 50       	mov    %rax,0x50(%r12)
  40264f:	e9 57 09 00 00       	jmp    0x402fab
  402654:	4d 85 ff             	test   %r15,%r15
  402657:	0f 84 a2 20 00 00    	je     0x4046ff
  40265d:	49 ff cf             	dec    %r15
  402660:	48 ff c3             	inc    %rbx
  402663:	49 8b 86 a0 00 00 00 	mov    0xa0(%r14),%rax
  40266a:	49 89 85 68 01 00 00 	mov    %rax,0x168(%r13)
  402671:	4d 85 ff             	test   %r15,%r15
  402674:	0f 84 9d 20 00 00    	je     0x404717
  40267a:	49 ff cf             	dec    %r15
  40267d:	48 ff c3             	inc    %rbx
  402680:	49 8b 86 a8 00 00 00 	mov    0xa8(%r14),%rax
  402687:	49 89 85 70 01 00 00 	mov    %rax,0x170(%r13)
  40268e:	4d 85 ff             	test   %r15,%r15
  402691:	0f 84 98 20 00 00    	je     0x40472f
  402697:	49 ff cf             	dec    %r15
  40269a:	48 ff c3             	inc    %rbx
  40269d:	49 8b 86 b0 00 00 00 	mov    0xb0(%r14),%rax
  4026a4:	49 89 85 78 01 00 00 	mov    %rax,0x178(%r13)
  4026ab:	4d 85 ff             	test   %r15,%r15
  4026ae:	0f 84 93 20 00 00    	je     0x404747
  4026b4:	49 ff cf             	dec    %r15
  4026b7:	48 ff c3             	inc    %rbx
  4026ba:	49 8b 86 b8 00 00 00 	mov    0xb8(%r14),%rax
  4026c1:	49 89 85 80 01 00 00 	mov    %rax,0x180(%r13)
  4026c8:	4d 85 ff             	test   %r15,%r15
  4026cb:	0f 84 8e 20 00 00    	je     0x40475f
  4026d1:	49 ff cf             	dec    %r15
  4026d4:	48 ff c3             	inc    %rbx
  4026d7:	49 8b 86 c0 00 00 00 	mov    0xc0(%r14),%rax
  4026de:	49 89 85 88 01 00 00 	mov    %rax,0x188(%r13)
  4026e5:	4d 85 ff             	test   %r15,%r15
  4026e8:	0f 84 89 20 00 00    	je     0x404777
  4026ee:	49 ff cf             	dec    %r15
  4026f1:	48 ff c3             	inc    %rbx
  4026f4:	49 8b 86 c8 00 00 00 	mov    0xc8(%r14),%rax
  4026fb:	49 89 85 90 01 00 00 	mov    %rax,0x190(%r13)
  402702:	4d 85 ff             	test   %r15,%r15
  402705:	0f 84 84 20 00 00    	je     0x40478f
  40270b:	49 ff cf             	dec    %r15
  40270e:	48 ff c3             	inc    %rbx
  402711:	49 8b 86 d0 00 00 00 	mov    0xd0(%r14),%rax
  402718:	49 89 85 98 01 00 00 	mov    %rax,0x198(%r13)
  40271f:	4d 85 ff             	test   %r15,%r15
  402722:	0f 84 7f 20 00 00    	je     0x4047a7
  402728:	49 ff cf             	dec    %r15
  40272b:	48 ff c3             	inc    %rbx
  40272e:	49 8b 86 d8 00 00 00 	mov    0xd8(%r14),%rax
  402735:	49 89 85 a0 01 00 00 	mov    %rax,0x1a0(%r13)
  40273c:	4d 85 ff             	test   %r15,%r15
  40273f:	0f 84 7a 20 00 00    	je     0x4047bf
  402745:	49 ff cf             	dec    %r15
  402748:	48 ff c3             	inc    %rbx
  40274b:	49 8b 85 68 00 00 00 	mov    0x68(%r13),%rax
  402752:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  402759:	0f 94 c0             	sete   %al
  40275c:	48 0f b6 c0          	movzbq %al,%rax
  402760:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  402767:	4d 85 ff             	test   %r15,%r15
  40276a:	0f 84 67 20 00 00    	je     0x4047d7
  402770:	49 ff cf             	dec    %r15
  402773:	48 ff c3             	inc    %rbx
  402776:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  40277d:	00 
  40277e:	0f 85 05 00 00 00    	jne    0x402789
  402784:	e9 14 00 00 00       	jmp    0x40279d
  402789:	4d 85 ff             	test   %r15,%r15
  40278c:	0f 84 5d 20 00 00    	je     0x4047ef
  402792:	49 ff cf             	dec    %r15
  402795:	48 ff c3             	inc    %rbx
  402798:	e9 b0 f2 ff ff       	jmp    0x401a4d
  40279d:	4d 85 ff             	test   %r15,%r15
  4027a0:	0f 84 61 20 00 00    	je     0x404807
  4027a6:	49 ff cf             	dec    %r15
  4027a9:	48 ff c3             	inc    %rbx
  4027ac:	49 8b 85 68 00 00 00 	mov    0x68(%r13),%rax
  4027b3:	49 0f af 85 d0 00 00 	imul   0xd0(%r13),%rax
  4027ba:	00 
  4027bb:	0f 80 5e 20 00 00    	jo     0x40481f
  4027c1:	49 89 85 50 01 00 00 	mov    %rax,0x150(%r13)
  4027c8:	4d 85 ff             	test   %r15,%r15
  4027cb:	0f 84 66 20 00 00    	je     0x404837
  4027d1:	49 ff cf             	dec    %r15
  4027d4:	48 ff c3             	inc    %rbx
  4027d7:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  4027de:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  4027e5:	49 89 02             	mov    %rax,(%r10)
  4027e8:	4d 85 ff             	test   %r15,%r15
  4027eb:	0f 84 8e 20 00 00    	je     0x40487f
  4027f1:	49 ff cf             	dec    %r15
  4027f4:	48 ff c3             	inc    %rbx
  4027f7:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4027fe:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  402805:	0f 80 8c 20 00 00    	jo     0x404897
  40280b:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402812:	4d 85 ff             	test   %r15,%r15
  402815:	0f 84 94 20 00 00    	je     0x4048af
  40281b:	49 ff cf             	dec    %r15
  40281e:	48 ff c3             	inc    %rbx
  402821:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402828:	49 8b 85 50 01 00 00 	mov    0x150(%r13),%rax
  40282f:	49 89 02             	mov    %rax,(%r10)
  402832:	4d 85 ff             	test   %r15,%r15
  402835:	0f 84 bc 20 00 00    	je     0x4048f7
  40283b:	49 ff cf             	dec    %r15
  40283e:	48 ff c3             	inc    %rbx
  402841:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402848:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  40284f:	0f 80 ba 20 00 00    	jo     0x40490f
  402855:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  40285c:	4d 85 ff             	test   %r15,%r15
  40285f:	0f 84 c2 20 00 00    	je     0x404927
  402865:	49 ff cf             	dec    %r15
  402868:	48 ff c3             	inc    %rbx
  40286b:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402872:	49 8b 85 80 01 00 00 	mov    0x180(%r13),%rax
  402879:	49 89 02             	mov    %rax,(%r10)
  40287c:	4d 85 ff             	test   %r15,%r15
  40287f:	0f 84 ea 20 00 00    	je     0x40496f
  402885:	49 ff cf             	dec    %r15
  402888:	48 ff c3             	inc    %rbx
  40288b:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402892:	49 03 85 28 01 00 00 	add    0x128(%r13),%rax
  402899:	0f 80 e8 20 00 00    	jo     0x404987
  40289f:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4028a6:	4d 85 ff             	test   %r15,%r15
  4028a9:	0f 84 f0 20 00 00    	je     0x40499f
  4028af:	49 ff cf             	dec    %r15
  4028b2:	48 ff c3             	inc    %rbx
  4028b5:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  4028bc:	49 8b 85 88 01 00 00 	mov    0x188(%r13),%rax
  4028c3:	49 89 02             	mov    %rax,(%r10)
  4028c6:	4d 85 ff             	test   %r15,%r15
  4028c9:	0f 84 18 21 00 00    	je     0x4049e7
  4028cf:	49 ff cf             	dec    %r15
  4028d2:	48 ff c3             	inc    %rbx
  4028d5:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  4028dc:	49 03 85 30 01 00 00 	add    0x130(%r13),%rax
  4028e3:	0f 80 16 21 00 00    	jo     0x4049ff
  4028e9:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  4028f0:	4d 85 ff             	test   %r15,%r15
  4028f3:	0f 84 1e 21 00 00    	je     0x404a17
  4028f9:	49 ff cf             	dec    %r15
  4028fc:	48 ff c3             	inc    %rbx
  4028ff:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402906:	49 8b 85 90 01 00 00 	mov    0x190(%r13),%rax
  40290d:	49 89 02             	mov    %rax,(%r10)
  402910:	4d 85 ff             	test   %r15,%r15
  402913:	0f 84 46 21 00 00    	je     0x404a5f
  402919:	49 ff cf             	dec    %r15
  40291c:	48 ff c3             	inc    %rbx
  40291f:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402926:	49 03 85 38 01 00 00 	add    0x138(%r13),%rax
  40292d:	0f 80 44 21 00 00    	jo     0x404a77
  402933:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  40293a:	4d 85 ff             	test   %r15,%r15
  40293d:	0f 84 4c 21 00 00    	je     0x404a8f
  402943:	49 ff cf             	dec    %r15
  402946:	48 ff c3             	inc    %rbx
  402949:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402950:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  402957:	49 89 02             	mov    %rax,(%r10)
  40295a:	4d 85 ff             	test   %r15,%r15
  40295d:	0f 84 74 21 00 00    	je     0x404ad7
  402963:	49 ff cf             	dec    %r15
  402966:	48 ff c3             	inc    %rbx
  402969:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  402970:	00 
  402971:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  402978:	ba 06 00 00 00       	mov    $0x6,%edx
  40297d:	48 39 d0             	cmp    %rdx,%rax
  402980:	0f 85 69 21 00 00    	jne    0x404aef
  402986:	4d 8b 9b 00 00 00 00 	mov    0x0(%r11),%r11
  40298d:	49 8b 85 98 01 00 00 	mov    0x198(%r13),%rax
  402994:	49 8b bb 00 00 00 00 	mov    0x0(%r11),%rdi
  40299b:	49 8b b3 08 00 00 00 	mov    0x8(%r11),%rsi
  4029a2:	49 8b 93 10 00 00 00 	mov    0x10(%r11),%rdx
  4029a9:	4d 8b 93 18 00 00 00 	mov    0x18(%r11),%r10
  4029b0:	4d 8b 83 20 00 00 00 	mov    0x20(%r11),%r8
  4029b7:	4d 8b 8b 28 00 00 00 	mov    0x28(%r11),%r9
  4029be:	0f 05                	syscall
  4029c0:	49 89 85 30 00 00 00 	mov    %rax,0x30(%r13)
  4029c7:	4d 85 ff             	test   %r15,%r15
  4029ca:	0f 84 4f 21 00 00    	je     0x404b1f
  4029d0:	49 ff cf             	dec    %r15
  4029d3:	48 ff c3             	inc    %rbx
  4029d6:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  4029dd:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  4029e4:	0f 9d c0             	setge  %al
  4029e7:	48 0f b6 c0          	movzbq %al,%rax
  4029eb:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  4029f2:	4d 85 ff             	test   %r15,%r15
  4029f5:	0f 84 3c 21 00 00    	je     0x404b37
  4029fb:	49 ff cf             	dec    %r15
  4029fe:	48 ff c3             	inc    %rbx
  402a01:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402a08:	00 
  402a09:	0f 85 05 00 00 00    	jne    0x402a14
  402a0f:	e9 20 fc ff ff       	jmp    0x402634
  402a14:	4d 85 ff             	test   %r15,%r15
  402a17:	0f 84 32 21 00 00    	je     0x404b4f
  402a1d:	49 ff cf             	dec    %r15
  402a20:	48 ff c3             	inc    %rbx
  402a23:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  402a2a:	49 89 85 48 01 00 00 	mov    %rax,0x148(%r13)
  402a31:	4d 85 ff             	test   %r15,%r15
  402a34:	0f 84 2d 21 00 00    	je     0x404b67
  402a3a:	49 ff cf             	dec    %r15
  402a3d:	48 ff c3             	inc    %rbx
  402a40:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  402a47:	49 89 85 80 00 00 00 	mov    %rax,0x80(%r13)
  402a4e:	4d 85 ff             	test   %r15,%r15
  402a51:	0f 84 28 21 00 00    	je     0x404b7f
  402a57:	49 ff cf             	dec    %r15
  402a5a:	48 ff c3             	inc    %rbx
  402a5d:	49 8b 85 80 00 00 00 	mov    0x80(%r13),%rax
  402a64:	49 3b 85 68 00 00 00 	cmp    0x68(%r13),%rax
  402a6b:	0f 9c c0             	setl   %al
  402a6e:	48 0f b6 c0          	movzbq %al,%rax
  402a72:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  402a79:	4d 85 ff             	test   %r15,%r15
  402a7c:	0f 84 15 21 00 00    	je     0x404b97
  402a82:	49 ff cf             	dec    %r15
  402a85:	48 ff c3             	inc    %rbx
  402a88:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402a8f:	00 
  402a90:	0f 85 05 00 00 00    	jne    0x402a9b
  402a96:	e9 7d 01 00 00       	jmp    0x402c18
  402a9b:	4d 85 ff             	test   %r15,%r15
  402a9e:	0f 84 0b 21 00 00    	je     0x404baf
  402aa4:	49 ff cf             	dec    %r15
  402aa7:	48 ff c3             	inc    %rbx
  402aaa:	49 8b 85 80 00 00 00 	mov    0x80(%r13),%rax
  402ab1:	49 0f af 85 68 01 00 	imul   0x168(%r13),%rax
  402ab8:	00 
  402ab9:	0f 80 08 21 00 00    	jo     0x404bc7
  402abf:	49 89 85 58 01 00 00 	mov    %rax,0x158(%r13)
  402ac6:	4d 85 ff             	test   %r15,%r15
  402ac9:	0f 84 10 21 00 00    	je     0x404bdf
  402acf:	49 ff cf             	dec    %r15
  402ad2:	48 ff c3             	inc    %rbx
  402ad5:	49 8b 85 58 01 00 00 	mov    0x158(%r13),%rax
  402adc:	49 03 85 70 00 00 00 	add    0x70(%r13),%rax
  402ae3:	0f 80 0e 21 00 00    	jo     0x404bf7
  402ae9:	49 89 85 58 01 00 00 	mov    %rax,0x158(%r13)
  402af0:	4d 85 ff             	test   %r15,%r15
  402af3:	0f 84 16 21 00 00    	je     0x404c0f
  402af9:	49 ff cf             	dec    %r15
  402afc:	48 ff c3             	inc    %rbx
  402aff:	49 8b 85 58 01 00 00 	mov    0x158(%r13),%rax
  402b06:	49 8b 8d 70 01 00 00 	mov    0x170(%r13),%rcx
  402b0d:	48 85 c9             	test   %rcx,%rcx
  402b10:	0f 84 29 21 00 00    	je     0x404c3f
  402b16:	48 83 f9 ff          	cmp    $0xffffffffffffffff,%rcx
  402b1a:	75 13                	jne    0x402b2f
  402b1c:	49 ba 00 00 00 00 00 	movabs $0x8000000000000000,%r10
  402b23:	00 00 80 
  402b26:	4c 39 d0             	cmp    %r10,%rax
  402b29:	0f 84 f8 20 00 00    	je     0x404c27
  402b2f:	48 99                	cqto
  402b31:	48 f7 f9             	idiv   %rcx
  402b34:	49 89 95 58 01 00 00 	mov    %rdx,0x158(%r13)
  402b3b:	4d 85 ff             	test   %r15,%r15
  402b3e:	0f 84 13 21 00 00    	je     0x404c57
  402b44:	49 ff cf             	dec    %r15
  402b47:	48 ff c3             	inc    %rbx
  402b4a:	49 8b 85 58 01 00 00 	mov    0x158(%r13),%rax
  402b51:	49 2b 85 78 01 00 00 	sub    0x178(%r13),%rax
  402b58:	0f 80 11 21 00 00    	jo     0x404c6f
  402b5e:	49 89 85 58 01 00 00 	mov    %rax,0x158(%r13)
  402b65:	4d 85 ff             	test   %r15,%r15
  402b68:	0f 84 19 21 00 00    	je     0x404c87
  402b6e:	49 ff cf             	dec    %r15
  402b71:	48 ff c3             	inc    %rbx
  402b74:	49 8b 85 80 00 00 00 	mov    0x80(%r13),%rax
  402b7b:	49 0f af 85 d0 00 00 	imul   0xd0(%r13),%rax
  402b82:	00 
  402b83:	0f 80 16 21 00 00    	jo     0x404c9f
  402b89:	49 89 85 60 01 00 00 	mov    %rax,0x160(%r13)
  402b90:	4d 85 ff             	test   %r15,%r15
  402b93:	0f 84 1e 21 00 00    	je     0x404cb7
  402b99:	49 ff cf             	dec    %r15
  402b9c:	48 ff c3             	inc    %rbx
  402b9f:	49 8b 85 60 01 00 00 	mov    0x160(%r13),%rax
  402ba6:	49 03 85 48 01 00 00 	add    0x148(%r13),%rax
  402bad:	0f 80 1c 21 00 00    	jo     0x404ccf
  402bb3:	49 89 85 60 01 00 00 	mov    %rax,0x160(%r13)
  402bba:	4d 85 ff             	test   %r15,%r15
  402bbd:	0f 84 24 21 00 00    	je     0x404ce7
  402bc3:	49 ff cf             	dec    %r15
  402bc6:	48 ff c3             	inc    %rbx
  402bc9:	4d 8b 95 60 01 00 00 	mov    0x160(%r13),%r10
  402bd0:	49 8b 85 58 01 00 00 	mov    0x158(%r13),%rax
  402bd7:	49 89 02             	mov    %rax,(%r10)
  402bda:	4d 85 ff             	test   %r15,%r15
  402bdd:	0f 84 4c 21 00 00    	je     0x404d2f
  402be3:	49 ff cf             	dec    %r15
  402be6:	48 ff c3             	inc    %rbx
  402be9:	49 8b 85 80 00 00 00 	mov    0x80(%r13),%rax
  402bf0:	49 03 85 d8 00 00 00 	add    0xd8(%r13),%rax
  402bf7:	0f 80 4a 21 00 00    	jo     0x404d47
  402bfd:	49 89 85 80 00 00 00 	mov    %rax,0x80(%r13)
  402c04:	4d 85 ff             	test   %r15,%r15
  402c07:	0f 84 52 21 00 00    	je     0x404d5f
  402c0d:	49 ff cf             	dec    %r15
  402c10:	48 ff c3             	inc    %rbx
  402c13:	e9 36 fe ff ff       	jmp    0x402a4e
  402c18:	4d 85 ff             	test   %r15,%r15
  402c1b:	0f 84 56 21 00 00    	je     0x404d77
  402c21:	49 ff cf             	dec    %r15
  402c24:	48 ff c3             	inc    %rbx
  402c27:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  402c2e:	49 89 85 80 00 00 00 	mov    %rax,0x80(%r13)
  402c35:	4d 85 ff             	test   %r15,%r15
  402c38:	0f 84 51 21 00 00    	je     0x404d8f
  402c3e:	49 ff cf             	dec    %r15
  402c41:	48 ff c3             	inc    %rbx
  402c44:	49 8b 85 80 00 00 00 	mov    0x80(%r13),%rax
  402c4b:	49 3b 85 68 00 00 00 	cmp    0x68(%r13),%rax
  402c52:	0f 9c c0             	setl   %al
  402c55:	48 0f b6 c0          	movzbq %al,%rax
  402c59:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  402c60:	4d 85 ff             	test   %r15,%r15
  402c63:	0f 84 3e 21 00 00    	je     0x404da7
  402c69:	49 ff cf             	dec    %r15
  402c6c:	48 ff c3             	inc    %rbx
  402c6f:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402c76:	00 
  402c77:	0f 85 05 00 00 00    	jne    0x402c82
  402c7d:	e9 dd 00 00 00       	jmp    0x402d5f
  402c82:	4d 85 ff             	test   %r15,%r15
  402c85:	0f 84 34 21 00 00    	je     0x404dbf
  402c8b:	49 ff cf             	dec    %r15
  402c8e:	48 ff c3             	inc    %rbx
  402c91:	49 8b 85 80 00 00 00 	mov    0x80(%r13),%rax
  402c98:	49 0f af 85 d0 00 00 	imul   0xd0(%r13),%rax
  402c9f:	00 
  402ca0:	0f 80 31 21 00 00    	jo     0x404dd7
  402ca6:	49 89 85 60 01 00 00 	mov    %rax,0x160(%r13)
  402cad:	4d 85 ff             	test   %r15,%r15
  402cb0:	0f 84 39 21 00 00    	je     0x404def
  402cb6:	49 ff cf             	dec    %r15
  402cb9:	48 ff c3             	inc    %rbx
  402cbc:	49 8b 85 60 01 00 00 	mov    0x160(%r13),%rax
  402cc3:	49 03 85 48 01 00 00 	add    0x148(%r13),%rax
  402cca:	0f 80 37 21 00 00    	jo     0x404e07
  402cd0:	49 89 85 60 01 00 00 	mov    %rax,0x160(%r13)
  402cd7:	4d 85 ff             	test   %r15,%r15
  402cda:	0f 84 3f 21 00 00    	je     0x404e1f
  402ce0:	49 ff cf             	dec    %r15
  402ce3:	48 ff c3             	inc    %rbx
  402ce6:	4d 8b 95 60 01 00 00 	mov    0x160(%r13),%r10
  402ced:	49 8b 02             	mov    (%r10),%rax
  402cf0:	49 89 85 58 01 00 00 	mov    %rax,0x158(%r13)
  402cf7:	4d 85 ff             	test   %r15,%r15
  402cfa:	0f 84 67 21 00 00    	je     0x404e67
  402d00:	49 ff cf             	dec    %r15
  402d03:	48 ff c3             	inc    %rbx
  402d06:	49 8b 85 88 00 00 00 	mov    0x88(%r13),%rax
  402d0d:	49 03 85 58 01 00 00 	add    0x158(%r13),%rax
  402d14:	0f 80 65 21 00 00    	jo     0x404e7f
  402d1a:	49 89 85 88 00 00 00 	mov    %rax,0x88(%r13)
  402d21:	4d 85 ff             	test   %r15,%r15
  402d24:	0f 84 6d 21 00 00    	je     0x404e97
  402d2a:	49 ff cf             	dec    %r15
  402d2d:	48 ff c3             	inc    %rbx
  402d30:	49 8b 85 80 00 00 00 	mov    0x80(%r13),%rax
  402d37:	49 03 85 d8 00 00 00 	add    0xd8(%r13),%rax
  402d3e:	0f 80 6b 21 00 00    	jo     0x404eaf
  402d44:	49 89 85 80 00 00 00 	mov    %rax,0x80(%r13)
  402d4b:	4d 85 ff             	test   %r15,%r15
  402d4e:	0f 84 73 21 00 00    	je     0x404ec7
  402d54:	49 ff cf             	dec    %r15
  402d57:	48 ff c3             	inc    %rbx
  402d5a:	e9 d6 fe ff ff       	jmp    0x402c35
  402d5f:	4d 85 ff             	test   %r15,%r15
  402d62:	0f 84 77 21 00 00    	je     0x404edf
  402d68:	49 ff cf             	dec    %r15
  402d6b:	48 ff c3             	inc    %rbx
  402d6e:	4d 8b 95 18 00 00 00 	mov    0x18(%r13),%r10
  402d75:	49 8b 85 48 01 00 00 	mov    0x148(%r13),%rax
  402d7c:	49 89 02             	mov    %rax,(%r10)
  402d7f:	4d 85 ff             	test   %r15,%r15
  402d82:	0f 84 9f 21 00 00    	je     0x404f27
  402d88:	49 ff cf             	dec    %r15
  402d8b:	48 ff c3             	inc    %rbx
  402d8e:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402d95:	49 03 85 d0 00 00 00 	add    0xd0(%r13),%rax
  402d9c:	0f 80 9d 21 00 00    	jo     0x404f3f
  402da2:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402da9:	4d 85 ff             	test   %r15,%r15
  402dac:	0f 84 a5 21 00 00    	je     0x404f57
  402db2:	49 ff cf             	dec    %r15
  402db5:	48 ff c3             	inc    %rbx
  402db8:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402dbf:	49 8b 85 50 01 00 00 	mov    0x150(%r13),%rax
  402dc6:	49 89 02             	mov    %rax,(%r10)
  402dc9:	4d 85 ff             	test   %r15,%r15
  402dcc:	0f 84 cd 21 00 00    	je     0x404f9f
  402dd2:	49 ff cf             	dec    %r15
  402dd5:	48 ff c3             	inc    %rbx
  402dd8:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402ddf:	49 03 85 e0 00 00 00 	add    0xe0(%r13),%rax
  402de6:	0f 80 cb 21 00 00    	jo     0x404fb7
  402dec:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402df3:	4d 85 ff             	test   %r15,%r15
  402df6:	0f 84 d3 21 00 00    	je     0x404fcf
  402dfc:	49 ff cf             	dec    %r15
  402dff:	48 ff c3             	inc    %rbx
  402e02:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402e09:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  402e10:	49 89 02             	mov    %rax,(%r10)
  402e13:	4d 85 ff             	test   %r15,%r15
  402e16:	0f 84 fb 21 00 00    	je     0x405017
  402e1c:	49 ff cf             	dec    %r15
  402e1f:	48 ff c3             	inc    %rbx
  402e22:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402e29:	49 03 85 28 01 00 00 	add    0x128(%r13),%rax
  402e30:	0f 80 f9 21 00 00    	jo     0x40502f
  402e36:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402e3d:	4d 85 ff             	test   %r15,%r15
  402e40:	0f 84 01 22 00 00    	je     0x405047
  402e46:	49 ff cf             	dec    %r15
  402e49:	48 ff c3             	inc    %rbx
  402e4c:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402e53:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  402e5a:	49 89 02             	mov    %rax,(%r10)
  402e5d:	4d 85 ff             	test   %r15,%r15
  402e60:	0f 84 29 22 00 00    	je     0x40508f
  402e66:	49 ff cf             	dec    %r15
  402e69:	48 ff c3             	inc    %rbx
  402e6c:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402e73:	49 03 85 30 01 00 00 	add    0x130(%r13),%rax
  402e7a:	0f 80 27 22 00 00    	jo     0x4050a7
  402e80:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402e87:	4d 85 ff             	test   %r15,%r15
  402e8a:	0f 84 2f 22 00 00    	je     0x4050bf
  402e90:	49 ff cf             	dec    %r15
  402e93:	48 ff c3             	inc    %rbx
  402e96:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402e9d:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  402ea4:	49 89 02             	mov    %rax,(%r10)
  402ea7:	4d 85 ff             	test   %r15,%r15
  402eaa:	0f 84 57 22 00 00    	je     0x405107
  402eb0:	49 ff cf             	dec    %r15
  402eb3:	48 ff c3             	inc    %rbx
  402eb6:	49 8b 85 18 00 00 00 	mov    0x18(%r13),%rax
  402ebd:	49 03 85 38 01 00 00 	add    0x138(%r13),%rax
  402ec4:	0f 80 55 22 00 00    	jo     0x40511f
  402eca:	49 89 85 20 00 00 00 	mov    %rax,0x20(%r13)
  402ed1:	4d 85 ff             	test   %r15,%r15
  402ed4:	0f 84 5d 22 00 00    	je     0x405137
  402eda:	49 ff cf             	dec    %r15
  402edd:	48 ff c3             	inc    %rbx
  402ee0:	4d 8b 95 20 00 00 00 	mov    0x20(%r13),%r10
  402ee7:	49 8b 85 10 00 00 00 	mov    0x10(%r13),%rax
  402eee:	49 89 02             	mov    %rax,(%r10)
  402ef1:	4d 85 ff             	test   %r15,%r15
  402ef4:	0f 84 85 22 00 00    	je     0x40517f
  402efa:	49 ff cf             	dec    %r15
  402efd:	48 ff c3             	inc    %rbx
  402f00:	4d 8b 9c 24 60 00 00 	mov    0x60(%r12),%r11
  402f07:	00 
  402f08:	49 8b 83 08 00 00 00 	mov    0x8(%r11),%rax
  402f0f:	ba 06 00 00 00       	mov    $0x6,%edx
  402f14:	48 39 d0             	cmp    %rdx,%rax
  402f17:	0f 85 7a 22 00 00    	jne    0x405197
  402f1d:	4d 8b 9b 00 00 00 00 	mov    0x0(%r11),%r11
  402f24:	49 8b 85 a0 01 00 00 	mov    0x1a0(%r13),%rax
  402f2b:	49 8b bb 00 00 00 00 	mov    0x0(%r11),%rdi
  402f32:	49 8b b3 08 00 00 00 	mov    0x8(%r11),%rsi
  402f39:	49 8b 93 10 00 00 00 	mov    0x10(%r11),%rdx
  402f40:	4d 8b 93 18 00 00 00 	mov    0x18(%r11),%r10
  402f47:	4d 8b 83 20 00 00 00 	mov    0x20(%r11),%r8
  402f4e:	4d 8b 8b 28 00 00 00 	mov    0x28(%r11),%r9
  402f55:	0f 05                	syscall
  402f57:	49 89 85 30 00 00 00 	mov    %rax,0x30(%r13)
  402f5e:	4d 85 ff             	test   %r15,%r15
  402f61:	0f 84 60 22 00 00    	je     0x4051c7
  402f67:	49 ff cf             	dec    %r15
  402f6a:	48 ff c3             	inc    %rbx
  402f6d:	49 8b 85 30 00 00 00 	mov    0x30(%r13),%rax
  402f74:	49 3b 85 10 00 00 00 	cmp    0x10(%r13),%rax
  402f7b:	0f 94 c0             	sete   %al
  402f7e:	48 0f b6 c0          	movzbq %al,%rax
  402f82:	49 89 85 10 01 00 00 	mov    %rax,0x110(%r13)
  402f89:	4d 85 ff             	test   %r15,%r15
  402f8c:	0f 84 4d 22 00 00    	je     0x4051df
  402f92:	49 ff cf             	dec    %r15
  402f95:	48 ff c3             	inc    %rbx
  402f98:	49 83 bd 10 01 00 00 	cmpq   $0x0,0x110(%r13)
  402f9f:	00 
  402fa0:	0f 85 a7 ea ff ff    	jne    0x401a4d
  402fa6:	e9 89 f6 ff ff       	jmp    0x402634
  402fab:	4d 89 7c 24 10       	mov    %r15,0x10(%r12)
  402fb0:	49 89 5c 24 18       	mov    %rbx,0x18(%r12)
  402fb5:	41 5f                	pop    %r15
  402fb7:	41 5e                	pop    %r14
  402fb9:	41 5d                	pop    %r13
  402fbb:	41 5c                	pop    %r12
  402fbd:	5b                   	pop    %rbx
  402fbe:	c3                   	ret
  402fbf:	b8 00 00 00 00       	mov    $0x0,%eax
  402fc4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402fc9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402fd0:	00 00 
  402fd2:	e9 d4 ff ff ff       	jmp    0x402fab
  402fd7:	b8 01 00 00 00       	mov    $0x1,%eax
  402fdc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402fe1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  402fe8:	00 00 
  402fea:	e9 bc ff ff ff       	jmp    0x402fab
  402fef:	b8 02 00 00 00       	mov    $0x2,%eax
  402ff4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  402ff9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403000:	00 00 
  403002:	e9 a4 ff ff ff       	jmp    0x402fab
  403007:	b8 03 00 00 00       	mov    $0x3,%eax
  40300c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403011:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403018:	00 00 
  40301a:	e9 8c ff ff ff       	jmp    0x402fab
  40301f:	b8 04 00 00 00       	mov    $0x4,%eax
  403024:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403029:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403030:	00 00 
  403032:	e9 74 ff ff ff       	jmp    0x402fab
  403037:	b8 05 00 00 00       	mov    $0x5,%eax
  40303c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403041:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403048:	00 00 
  40304a:	e9 5c ff ff ff       	jmp    0x402fab
  40304f:	b8 06 00 00 00       	mov    $0x6,%eax
  403054:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403059:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403060:	00 00 
  403062:	e9 44 ff ff ff       	jmp    0x402fab
  403067:	b8 07 00 00 00       	mov    $0x7,%eax
  40306c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403071:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403078:	00 00 
  40307a:	e9 2c ff ff ff       	jmp    0x402fab
  40307f:	b8 08 00 00 00       	mov    $0x8,%eax
  403084:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403089:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403090:	00 00 
  403092:	e9 14 ff ff ff       	jmp    0x402fab
  403097:	b8 09 00 00 00       	mov    $0x9,%eax
  40309c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4030a1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4030a8:	00 00 
  4030aa:	e9 fc fe ff ff       	jmp    0x402fab
  4030af:	b8 0a 00 00 00       	mov    $0xa,%eax
  4030b4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4030b9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4030c0:	00 00 
  4030c2:	e9 e4 fe ff ff       	jmp    0x402fab
  4030c7:	b8 0b 00 00 00       	mov    $0xb,%eax
  4030cc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4030d1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4030d8:	00 00 
  4030da:	e9 cc fe ff ff       	jmp    0x402fab
  4030df:	b8 0c 00 00 00       	mov    $0xc,%eax
  4030e4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4030e9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4030f0:	00 00 
  4030f2:	e9 b4 fe ff ff       	jmp    0x402fab
  4030f7:	b8 0d 00 00 00       	mov    $0xd,%eax
  4030fc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403101:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403108:	00 00 
  40310a:	e9 9c fe ff ff       	jmp    0x402fab
  40310f:	b8 0e 00 00 00       	mov    $0xe,%eax
  403114:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403119:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403120:	00 00 
  403122:	e9 84 fe ff ff       	jmp    0x402fab
  403127:	b8 0f 00 00 00       	mov    $0xf,%eax
  40312c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403131:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403138:	00 00 
  40313a:	e9 6c fe ff ff       	jmp    0x402fab
  40313f:	b8 10 00 00 00       	mov    $0x10,%eax
  403144:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403149:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403150:	00 00 
  403152:	e9 54 fe ff ff       	jmp    0x402fab
  403157:	b8 11 00 00 00       	mov    $0x11,%eax
  40315c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403161:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403168:	00 00 
  40316a:	e9 3c fe ff ff       	jmp    0x402fab
  40316f:	b8 12 00 00 00       	mov    $0x12,%eax
  403174:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403179:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403180:	00 00 
  403182:	e9 24 fe ff ff       	jmp    0x402fab
  403187:	b8 13 00 00 00       	mov    $0x13,%eax
  40318c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403191:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403198:	00 00 
  40319a:	e9 0c fe ff ff       	jmp    0x402fab
  40319f:	b8 14 00 00 00       	mov    $0x14,%eax
  4031a4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4031a9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4031b0:	00 00 
  4031b2:	e9 f4 fd ff ff       	jmp    0x402fab
  4031b7:	b8 15 00 00 00       	mov    $0x15,%eax
  4031bc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4031c1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4031c8:	00 00 
  4031ca:	e9 dc fd ff ff       	jmp    0x402fab
  4031cf:	b8 15 00 00 00       	mov    $0x15,%eax
  4031d4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4031d9:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4031e0:	00 00 
  4031e2:	e9 c4 fd ff ff       	jmp    0x402fab
  4031e7:	b8 15 00 00 00       	mov    $0x15,%eax
  4031ec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4031f1:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4031f8:	00 00 
  4031fa:	e9 ac fd ff ff       	jmp    0x402fab
  4031ff:	b8 16 00 00 00       	mov    $0x16,%eax
  403204:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403209:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403210:	00 00 
  403212:	e9 94 fd ff ff       	jmp    0x402fab
  403217:	b8 16 00 00 00       	mov    $0x16,%eax
  40321c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403221:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403228:	00 00 
  40322a:	e9 7c fd ff ff       	jmp    0x402fab
  40322f:	b8 17 00 00 00       	mov    $0x17,%eax
  403234:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403239:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403240:	00 00 
  403242:	e9 64 fd ff ff       	jmp    0x402fab
  403247:	b8 17 00 00 00       	mov    $0x17,%eax
  40324c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403251:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403258:	00 00 
  40325a:	e9 4c fd ff ff       	jmp    0x402fab
  40325f:	b8 17 00 00 00       	mov    $0x17,%eax
  403264:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403269:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403270:	00 00 
  403272:	e9 34 fd ff ff       	jmp    0x402fab
  403277:	b8 18 00 00 00       	mov    $0x18,%eax
  40327c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403281:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403288:	00 00 
  40328a:	e9 1c fd ff ff       	jmp    0x402fab
  40328f:	b8 18 00 00 00       	mov    $0x18,%eax
  403294:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403299:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4032a0:	00 00 
  4032a2:	e9 04 fd ff ff       	jmp    0x402fab
  4032a7:	b8 19 00 00 00       	mov    $0x19,%eax
  4032ac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4032b1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4032b8:	00 00 
  4032ba:	e9 ec fc ff ff       	jmp    0x402fab
  4032bf:	b8 19 00 00 00       	mov    $0x19,%eax
  4032c4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4032c9:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4032d0:	00 00 
  4032d2:	e9 d4 fc ff ff       	jmp    0x402fab
  4032d7:	b8 19 00 00 00       	mov    $0x19,%eax
  4032dc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4032e1:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4032e8:	00 00 
  4032ea:	e9 bc fc ff ff       	jmp    0x402fab
  4032ef:	b8 1a 00 00 00       	mov    $0x1a,%eax
  4032f4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4032f9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403300:	00 00 
  403302:	e9 a4 fc ff ff       	jmp    0x402fab
  403307:	b8 1a 00 00 00       	mov    $0x1a,%eax
  40330c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403311:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403318:	00 00 
  40331a:	e9 8c fc ff ff       	jmp    0x402fab
  40331f:	b8 1b 00 00 00       	mov    $0x1b,%eax
  403324:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403329:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403330:	00 00 
  403332:	e9 74 fc ff ff       	jmp    0x402fab
  403337:	b8 1b 00 00 00       	mov    $0x1b,%eax
  40333c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403341:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403348:	00 00 
  40334a:	e9 5c fc ff ff       	jmp    0x402fab
  40334f:	b8 1b 00 00 00       	mov    $0x1b,%eax
  403354:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403359:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403360:	00 00 
  403362:	e9 44 fc ff ff       	jmp    0x402fab
  403367:	b8 1c 00 00 00       	mov    $0x1c,%eax
  40336c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403371:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403378:	00 00 
  40337a:	e9 2c fc ff ff       	jmp    0x402fab
  40337f:	b8 1d 00 00 00       	mov    $0x1d,%eax
  403384:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403389:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403390:	00 00 
  403392:	e9 14 fc ff ff       	jmp    0x402fab
  403397:	b8 1e 00 00 00       	mov    $0x1e,%eax
  40339c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4033a1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4033a8:	00 00 
  4033aa:	e9 fc fb ff ff       	jmp    0x402fab
  4033af:	b8 1f 00 00 00       	mov    $0x1f,%eax
  4033b4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4033b9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4033c0:	00 00 
  4033c2:	e9 e4 fb ff ff       	jmp    0x402fab
  4033c7:	b8 1f 00 00 00       	mov    $0x1f,%eax
  4033cc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4033d1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4033d8:	00 00 
  4033da:	e9 cc fb ff ff       	jmp    0x402fab
  4033df:	b8 20 00 00 00       	mov    $0x20,%eax
  4033e4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4033e9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4033f0:	00 00 
  4033f2:	e9 b4 fb ff ff       	jmp    0x402fab
  4033f7:	b8 21 00 00 00       	mov    $0x21,%eax
  4033fc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403401:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403408:	00 00 
  40340a:	e9 9c fb ff ff       	jmp    0x402fab
  40340f:	b8 22 00 00 00       	mov    $0x22,%eax
  403414:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403419:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403420:	00 00 
  403422:	e9 84 fb ff ff       	jmp    0x402fab
  403427:	b8 22 00 00 00       	mov    $0x22,%eax
  40342c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403431:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403438:	00 00 
  40343a:	e9 6c fb ff ff       	jmp    0x402fab
  40343f:	b8 23 00 00 00       	mov    $0x23,%eax
  403444:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403449:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403450:	00 00 
  403452:	e9 54 fb ff ff       	jmp    0x402fab
  403457:	b8 23 00 00 00       	mov    $0x23,%eax
  40345c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403461:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403468:	00 00 
  40346a:	e9 3c fb ff ff       	jmp    0x402fab
  40346f:	b8 23 00 00 00       	mov    $0x23,%eax
  403474:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403479:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403480:	00 00 
  403482:	e9 24 fb ff ff       	jmp    0x402fab
  403487:	b8 24 00 00 00       	mov    $0x24,%eax
  40348c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403491:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403498:	00 00 
  40349a:	e9 0c fb ff ff       	jmp    0x402fab
  40349f:	b8 24 00 00 00       	mov    $0x24,%eax
  4034a4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4034a9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4034b0:	00 00 
  4034b2:	e9 f4 fa ff ff       	jmp    0x402fab
  4034b7:	b8 25 00 00 00       	mov    $0x25,%eax
  4034bc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4034c1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4034c8:	00 00 
  4034ca:	e9 dc fa ff ff       	jmp    0x402fab
  4034cf:	b8 25 00 00 00       	mov    $0x25,%eax
  4034d4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4034d9:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4034e0:	00 00 
  4034e2:	e9 c4 fa ff ff       	jmp    0x402fab
  4034e7:	b8 25 00 00 00       	mov    $0x25,%eax
  4034ec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4034f1:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4034f8:	00 00 
  4034fa:	e9 ac fa ff ff       	jmp    0x402fab
  4034ff:	b8 26 00 00 00       	mov    $0x26,%eax
  403504:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403509:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403510:	00 00 
  403512:	e9 94 fa ff ff       	jmp    0x402fab
  403517:	b8 26 00 00 00       	mov    $0x26,%eax
  40351c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403521:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403528:	00 00 
  40352a:	e9 7c fa ff ff       	jmp    0x402fab
  40352f:	b8 26 00 00 00       	mov    $0x26,%eax
  403534:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403539:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403540:	00 00 
  403542:	e9 64 fa ff ff       	jmp    0x402fab
  403547:	b8 27 00 00 00       	mov    $0x27,%eax
  40354c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403551:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403558:	00 00 
  40355a:	e9 4c fa ff ff       	jmp    0x402fab
  40355f:	b8 28 00 00 00       	mov    $0x28,%eax
  403564:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403569:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403570:	00 00 
  403572:	e9 34 fa ff ff       	jmp    0x402fab
  403577:	b8 29 00 00 00       	mov    $0x29,%eax
  40357c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403581:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403588:	00 00 
  40358a:	e9 1c fa ff ff       	jmp    0x402fab
  40358f:	b8 2a 00 00 00       	mov    $0x2a,%eax
  403594:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403599:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4035a0:	00 00 
  4035a2:	e9 04 fa ff ff       	jmp    0x402fab
  4035a7:	b8 2b 00 00 00       	mov    $0x2b,%eax
  4035ac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4035b1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4035b8:	00 00 
  4035ba:	e9 ec f9 ff ff       	jmp    0x402fab
  4035bf:	b8 2c 00 00 00       	mov    $0x2c,%eax
  4035c4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4035c9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4035d0:	00 00 
  4035d2:	e9 d4 f9 ff ff       	jmp    0x402fab
  4035d7:	b8 2d 00 00 00       	mov    $0x2d,%eax
  4035dc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4035e1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4035e8:	00 00 
  4035ea:	e9 bc f9 ff ff       	jmp    0x402fab
  4035ef:	b8 2d 00 00 00       	mov    $0x2d,%eax
  4035f4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4035f9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403600:	00 00 
  403602:	e9 a4 f9 ff ff       	jmp    0x402fab
  403607:	b8 2e 00 00 00       	mov    $0x2e,%eax
  40360c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403611:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403618:	00 00 
  40361a:	e9 8c f9 ff ff       	jmp    0x402fab
  40361f:	b8 2e 00 00 00       	mov    $0x2e,%eax
  403624:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403629:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403630:	00 00 
  403632:	e9 74 f9 ff ff       	jmp    0x402fab
  403637:	b8 2f 00 00 00       	mov    $0x2f,%eax
  40363c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403641:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403648:	00 00 
  40364a:	e9 5c f9 ff ff       	jmp    0x402fab
  40364f:	b8 30 00 00 00       	mov    $0x30,%eax
  403654:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403659:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403660:	00 00 
  403662:	e9 44 f9 ff ff       	jmp    0x402fab
  403667:	b8 31 00 00 00       	mov    $0x31,%eax
  40366c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403671:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403678:	00 00 
  40367a:	e9 2c f9 ff ff       	jmp    0x402fab
  40367f:	b8 31 00 00 00       	mov    $0x31,%eax
  403684:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403689:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403690:	00 00 
  403692:	e9 14 f9 ff ff       	jmp    0x402fab
  403697:	b8 31 00 00 00       	mov    $0x31,%eax
  40369c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4036a1:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4036a8:	00 00 
  4036aa:	e9 fc f8 ff ff       	jmp    0x402fab
  4036af:	b8 32 00 00 00       	mov    $0x32,%eax
  4036b4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4036b9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4036c0:	00 00 
  4036c2:	e9 e4 f8 ff ff       	jmp    0x402fab
  4036c7:	b8 32 00 00 00       	mov    $0x32,%eax
  4036cc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4036d1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4036d8:	00 00 
  4036da:	e9 cc f8 ff ff       	jmp    0x402fab
  4036df:	b8 33 00 00 00       	mov    $0x33,%eax
  4036e4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4036e9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4036f0:	00 00 
  4036f2:	e9 b4 f8 ff ff       	jmp    0x402fab
  4036f7:	b8 33 00 00 00       	mov    $0x33,%eax
  4036fc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403701:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403708:	00 00 
  40370a:	e9 9c f8 ff ff       	jmp    0x402fab
  40370f:	b8 33 00 00 00       	mov    $0x33,%eax
  403714:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403719:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403720:	00 00 
  403722:	e9 84 f8 ff ff       	jmp    0x402fab
  403727:	b8 34 00 00 00       	mov    $0x34,%eax
  40372c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403731:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403738:	00 00 
  40373a:	e9 6c f8 ff ff       	jmp    0x402fab
  40373f:	b8 35 00 00 00       	mov    $0x35,%eax
  403744:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403749:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403750:	00 00 
  403752:	e9 54 f8 ff ff       	jmp    0x402fab
  403757:	b8 36 00 00 00       	mov    $0x36,%eax
  40375c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403761:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403768:	00 00 
  40376a:	e9 3c f8 ff ff       	jmp    0x402fab
  40376f:	b8 37 00 00 00       	mov    $0x37,%eax
  403774:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403779:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403780:	00 00 
  403782:	e9 24 f8 ff ff       	jmp    0x402fab
  403787:	b8 38 00 00 00       	mov    $0x38,%eax
  40378c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403791:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403798:	00 00 
  40379a:	e9 0c f8 ff ff       	jmp    0x402fab
  40379f:	b8 39 00 00 00       	mov    $0x39,%eax
  4037a4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4037a9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4037b0:	00 00 
  4037b2:	e9 f4 f7 ff ff       	jmp    0x402fab
  4037b7:	b8 3a 00 00 00       	mov    $0x3a,%eax
  4037bc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4037c1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4037c8:	00 00 
  4037ca:	e9 dc f7 ff ff       	jmp    0x402fab
  4037cf:	b8 3b 00 00 00       	mov    $0x3b,%eax
  4037d4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4037d9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4037e0:	00 00 
  4037e2:	e9 c4 f7 ff ff       	jmp    0x402fab
  4037e7:	b8 3c 00 00 00       	mov    $0x3c,%eax
  4037ec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4037f1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4037f8:	00 00 
  4037fa:	e9 ac f7 ff ff       	jmp    0x402fab
  4037ff:	b8 3c 00 00 00       	mov    $0x3c,%eax
  403804:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403809:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403810:	00 00 
  403812:	e9 94 f7 ff ff       	jmp    0x402fab
  403817:	b8 3c 00 00 00       	mov    $0x3c,%eax
  40381c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403821:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403828:	00 00 
  40382a:	e9 7c f7 ff ff       	jmp    0x402fab
  40382f:	b8 3d 00 00 00       	mov    $0x3d,%eax
  403834:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403839:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403840:	00 00 
  403842:	e9 64 f7 ff ff       	jmp    0x402fab
  403847:	b8 3d 00 00 00       	mov    $0x3d,%eax
  40384c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403851:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403858:	00 00 
  40385a:	e9 4c f7 ff ff       	jmp    0x402fab
  40385f:	b8 3e 00 00 00       	mov    $0x3e,%eax
  403864:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403869:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403870:	00 00 
  403872:	e9 34 f7 ff ff       	jmp    0x402fab
  403877:	b8 3e 00 00 00       	mov    $0x3e,%eax
  40387c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403881:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403888:	00 00 
  40388a:	e9 1c f7 ff ff       	jmp    0x402fab
  40388f:	b8 3e 00 00 00       	mov    $0x3e,%eax
  403894:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403899:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4038a0:	00 00 
  4038a2:	e9 04 f7 ff ff       	jmp    0x402fab
  4038a7:	b8 3f 00 00 00       	mov    $0x3f,%eax
  4038ac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4038b1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4038b8:	00 00 
  4038ba:	e9 ec f6 ff ff       	jmp    0x402fab
  4038bf:	b8 3f 00 00 00       	mov    $0x3f,%eax
  4038c4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4038c9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4038d0:	00 00 
  4038d2:	e9 d4 f6 ff ff       	jmp    0x402fab
  4038d7:	b8 40 00 00 00       	mov    $0x40,%eax
  4038dc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4038e1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4038e8:	00 00 
  4038ea:	e9 bc f6 ff ff       	jmp    0x402fab
  4038ef:	b8 40 00 00 00       	mov    $0x40,%eax
  4038f4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4038f9:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403900:	00 00 
  403902:	e9 a4 f6 ff ff       	jmp    0x402fab
  403907:	b8 40 00 00 00       	mov    $0x40,%eax
  40390c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403911:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403918:	00 00 
  40391a:	e9 8c f6 ff ff       	jmp    0x402fab
  40391f:	b8 41 00 00 00       	mov    $0x41,%eax
  403924:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403929:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403930:	00 00 
  403932:	e9 74 f6 ff ff       	jmp    0x402fab
  403937:	b8 41 00 00 00       	mov    $0x41,%eax
  40393c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403941:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403948:	00 00 
  40394a:	e9 5c f6 ff ff       	jmp    0x402fab
  40394f:	b8 41 00 00 00       	mov    $0x41,%eax
  403954:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403959:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403960:	00 00 
  403962:	e9 44 f6 ff ff       	jmp    0x402fab
  403967:	b8 42 00 00 00       	mov    $0x42,%eax
  40396c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403971:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403978:	00 00 
  40397a:	e9 2c f6 ff ff       	jmp    0x402fab
  40397f:	b8 43 00 00 00       	mov    $0x43,%eax
  403984:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403989:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403990:	00 00 
  403992:	e9 14 f6 ff ff       	jmp    0x402fab
  403997:	b8 44 00 00 00       	mov    $0x44,%eax
  40399c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4039a1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4039a8:	00 00 
  4039aa:	e9 fc f5 ff ff       	jmp    0x402fab
  4039af:	b8 45 00 00 00       	mov    $0x45,%eax
  4039b4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4039b9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4039c0:	00 00 
  4039c2:	e9 e4 f5 ff ff       	jmp    0x402fab
  4039c7:	b8 46 00 00 00       	mov    $0x46,%eax
  4039cc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4039d1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4039d8:	00 00 
  4039da:	e9 cc f5 ff ff       	jmp    0x402fab
  4039df:	b8 47 00 00 00       	mov    $0x47,%eax
  4039e4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4039e9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4039f0:	00 00 
  4039f2:	e9 b4 f5 ff ff       	jmp    0x402fab
  4039f7:	b8 48 00 00 00       	mov    $0x48,%eax
  4039fc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a01:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403a08:	00 00 
  403a0a:	e9 9c f5 ff ff       	jmp    0x402fab
  403a0f:	b8 48 00 00 00       	mov    $0x48,%eax
  403a14:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a19:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403a20:	00 00 
  403a22:	e9 84 f5 ff ff       	jmp    0x402fab
  403a27:	b8 48 00 00 00       	mov    $0x48,%eax
  403a2c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a31:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403a38:	00 00 
  403a3a:	e9 6c f5 ff ff       	jmp    0x402fab
  403a3f:	b8 49 00 00 00       	mov    $0x49,%eax
  403a44:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a49:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403a50:	00 00 
  403a52:	e9 54 f5 ff ff       	jmp    0x402fab
  403a57:	b8 49 00 00 00       	mov    $0x49,%eax
  403a5c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a61:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403a68:	00 00 
  403a6a:	e9 3c f5 ff ff       	jmp    0x402fab
  403a6f:	b8 4a 00 00 00       	mov    $0x4a,%eax
  403a74:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a79:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403a80:	00 00 
  403a82:	e9 24 f5 ff ff       	jmp    0x402fab
  403a87:	b8 4a 00 00 00       	mov    $0x4a,%eax
  403a8c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403a91:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403a98:	00 00 
  403a9a:	e9 0c f5 ff ff       	jmp    0x402fab
  403a9f:	b8 4a 00 00 00       	mov    $0x4a,%eax
  403aa4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403aa9:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403ab0:	00 00 
  403ab2:	e9 f4 f4 ff ff       	jmp    0x402fab
  403ab7:	b8 4b 00 00 00       	mov    $0x4b,%eax
  403abc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ac1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ac8:	00 00 
  403aca:	e9 dc f4 ff ff       	jmp    0x402fab
  403acf:	b8 4b 00 00 00       	mov    $0x4b,%eax
  403ad4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ad9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403ae0:	00 00 
  403ae2:	e9 c4 f4 ff ff       	jmp    0x402fab
  403ae7:	b8 4c 00 00 00       	mov    $0x4c,%eax
  403aec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403af1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403af8:	00 00 
  403afa:	e9 ac f4 ff ff       	jmp    0x402fab
  403aff:	b8 4c 00 00 00       	mov    $0x4c,%eax
  403b04:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b09:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403b10:	00 00 
  403b12:	e9 94 f4 ff ff       	jmp    0x402fab
  403b17:	b8 4c 00 00 00       	mov    $0x4c,%eax
  403b1c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b21:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403b28:	00 00 
  403b2a:	e9 7c f4 ff ff       	jmp    0x402fab
  403b2f:	b8 4d 00 00 00       	mov    $0x4d,%eax
  403b34:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b39:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403b40:	00 00 
  403b42:	e9 64 f4 ff ff       	jmp    0x402fab
  403b47:	b8 4d 00 00 00       	mov    $0x4d,%eax
  403b4c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b51:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403b58:	00 00 
  403b5a:	e9 4c f4 ff ff       	jmp    0x402fab
  403b5f:	b8 4e 00 00 00       	mov    $0x4e,%eax
  403b64:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b69:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403b70:	00 00 
  403b72:	e9 34 f4 ff ff       	jmp    0x402fab
  403b77:	b8 4e 00 00 00       	mov    $0x4e,%eax
  403b7c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b81:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403b88:	00 00 
  403b8a:	e9 1c f4 ff ff       	jmp    0x402fab
  403b8f:	b8 4e 00 00 00       	mov    $0x4e,%eax
  403b94:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403b99:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403ba0:	00 00 
  403ba2:	e9 04 f4 ff ff       	jmp    0x402fab
  403ba7:	b8 4f 00 00 00       	mov    $0x4f,%eax
  403bac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403bb1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403bb8:	00 00 
  403bba:	e9 ec f3 ff ff       	jmp    0x402fab
  403bbf:	b8 4f 00 00 00       	mov    $0x4f,%eax
  403bc4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403bc9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403bd0:	00 00 
  403bd2:	e9 d4 f3 ff ff       	jmp    0x402fab
  403bd7:	b8 50 00 00 00       	mov    $0x50,%eax
  403bdc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403be1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403be8:	00 00 
  403bea:	e9 bc f3 ff ff       	jmp    0x402fab
  403bef:	b8 50 00 00 00       	mov    $0x50,%eax
  403bf4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403bf9:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403c00:	00 00 
  403c02:	e9 a4 f3 ff ff       	jmp    0x402fab
  403c07:	b8 50 00 00 00       	mov    $0x50,%eax
  403c0c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c11:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403c18:	00 00 
  403c1a:	e9 8c f3 ff ff       	jmp    0x402fab
  403c1f:	b8 51 00 00 00       	mov    $0x51,%eax
  403c24:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c29:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403c30:	00 00 
  403c32:	e9 74 f3 ff ff       	jmp    0x402fab
  403c37:	b8 51 00 00 00       	mov    $0x51,%eax
  403c3c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c41:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403c48:	00 00 
  403c4a:	e9 5c f3 ff ff       	jmp    0x402fab
  403c4f:	b8 52 00 00 00       	mov    $0x52,%eax
  403c54:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c59:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403c60:	00 00 
  403c62:	e9 44 f3 ff ff       	jmp    0x402fab
  403c67:	b8 52 00 00 00       	mov    $0x52,%eax
  403c6c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c71:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403c78:	00 00 
  403c7a:	e9 2c f3 ff ff       	jmp    0x402fab
  403c7f:	b8 52 00 00 00       	mov    $0x52,%eax
  403c84:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403c89:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403c90:	00 00 
  403c92:	e9 14 f3 ff ff       	jmp    0x402fab
  403c97:	b8 53 00 00 00       	mov    $0x53,%eax
  403c9c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ca1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ca8:	00 00 
  403caa:	e9 fc f2 ff ff       	jmp    0x402fab
  403caf:	b8 53 00 00 00       	mov    $0x53,%eax
  403cb4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403cb9:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403cc0:	00 00 
  403cc2:	e9 e4 f2 ff ff       	jmp    0x402fab
  403cc7:	b8 53 00 00 00       	mov    $0x53,%eax
  403ccc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403cd1:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403cd8:	00 00 
  403cda:	e9 cc f2 ff ff       	jmp    0x402fab
  403cdf:	b8 54 00 00 00       	mov    $0x54,%eax
  403ce4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ce9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403cf0:	00 00 
  403cf2:	e9 b4 f2 ff ff       	jmp    0x402fab
  403cf7:	b8 55 00 00 00       	mov    $0x55,%eax
  403cfc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d01:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403d08:	00 00 
  403d0a:	e9 9c f2 ff ff       	jmp    0x402fab
  403d0f:	b8 56 00 00 00       	mov    $0x56,%eax
  403d14:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d19:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403d20:	00 00 
  403d22:	e9 84 f2 ff ff       	jmp    0x402fab
  403d27:	b8 56 00 00 00       	mov    $0x56,%eax
  403d2c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d31:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403d38:	00 00 
  403d3a:	e9 6c f2 ff ff       	jmp    0x402fab
  403d3f:	b8 56 00 00 00       	mov    $0x56,%eax
  403d44:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d49:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403d50:	00 00 
  403d52:	e9 54 f2 ff ff       	jmp    0x402fab
  403d57:	b8 57 00 00 00       	mov    $0x57,%eax
  403d5c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d61:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403d68:	00 00 
  403d6a:	e9 3c f2 ff ff       	jmp    0x402fab
  403d6f:	b8 57 00 00 00       	mov    $0x57,%eax
  403d74:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d79:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403d80:	00 00 
  403d82:	e9 24 f2 ff ff       	jmp    0x402fab
  403d87:	b8 58 00 00 00       	mov    $0x58,%eax
  403d8c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403d91:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403d98:	00 00 
  403d9a:	e9 0c f2 ff ff       	jmp    0x402fab
  403d9f:	b8 58 00 00 00       	mov    $0x58,%eax
  403da4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403da9:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403db0:	00 00 
  403db2:	e9 f4 f1 ff ff       	jmp    0x402fab
  403db7:	b8 58 00 00 00       	mov    $0x58,%eax
  403dbc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403dc1:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403dc8:	00 00 
  403dca:	e9 dc f1 ff ff       	jmp    0x402fab
  403dcf:	b8 59 00 00 00       	mov    $0x59,%eax
  403dd4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403dd9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403de0:	00 00 
  403de2:	e9 c4 f1 ff ff       	jmp    0x402fab
  403de7:	b8 59 00 00 00       	mov    $0x59,%eax
  403dec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403df1:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403df8:	00 00 
  403dfa:	e9 ac f1 ff ff       	jmp    0x402fab
  403dff:	b8 59 00 00 00       	mov    $0x59,%eax
  403e04:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e09:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403e10:	00 00 
  403e12:	e9 94 f1 ff ff       	jmp    0x402fab
  403e17:	b8 5a 00 00 00       	mov    $0x5a,%eax
  403e1c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e21:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403e28:	00 00 
  403e2a:	e9 7c f1 ff ff       	jmp    0x402fab
  403e2f:	b8 5a 00 00 00       	mov    $0x5a,%eax
  403e34:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e39:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403e40:	00 00 
  403e42:	e9 64 f1 ff ff       	jmp    0x402fab
  403e47:	b8 5b 00 00 00       	mov    $0x5b,%eax
  403e4c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e51:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403e58:	00 00 
  403e5a:	e9 4c f1 ff ff       	jmp    0x402fab
  403e5f:	b8 5b 00 00 00       	mov    $0x5b,%eax
  403e64:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e69:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  403e70:	00 00 
  403e72:	e9 34 f1 ff ff       	jmp    0x402fab
  403e77:	b8 5b 00 00 00       	mov    $0x5b,%eax
  403e7c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e81:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  403e88:	00 00 
  403e8a:	e9 1c f1 ff ff       	jmp    0x402fab
  403e8f:	b8 5c 00 00 00       	mov    $0x5c,%eax
  403e94:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403e99:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ea0:	00 00 
  403ea2:	e9 04 f1 ff ff       	jmp    0x402fab
  403ea7:	b8 5d 00 00 00       	mov    $0x5d,%eax
  403eac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403eb1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403eb8:	00 00 
  403eba:	e9 ec f0 ff ff       	jmp    0x402fab
  403ebf:	b8 5e 00 00 00       	mov    $0x5e,%eax
  403ec4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ec9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ed0:	00 00 
  403ed2:	e9 d4 f0 ff ff       	jmp    0x402fab
  403ed7:	b8 5f 00 00 00       	mov    $0x5f,%eax
  403edc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ee1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ee8:	00 00 
  403eea:	e9 bc f0 ff ff       	jmp    0x402fab
  403eef:	b8 60 00 00 00       	mov    $0x60,%eax
  403ef4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403ef9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f00:	00 00 
  403f02:	e9 a4 f0 ff ff       	jmp    0x402fab
  403f07:	b8 61 00 00 00       	mov    $0x61,%eax
  403f0c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f11:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f18:	00 00 
  403f1a:	e9 8c f0 ff ff       	jmp    0x402fab
  403f1f:	b8 62 00 00 00       	mov    $0x62,%eax
  403f24:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f29:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f30:	00 00 
  403f32:	e9 74 f0 ff ff       	jmp    0x402fab
  403f37:	b8 63 00 00 00       	mov    $0x63,%eax
  403f3c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f41:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f48:	00 00 
  403f4a:	e9 5c f0 ff ff       	jmp    0x402fab
  403f4f:	b8 64 00 00 00       	mov    $0x64,%eax
  403f54:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f59:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f60:	00 00 
  403f62:	e9 44 f0 ff ff       	jmp    0x402fab
  403f67:	b8 64 00 00 00       	mov    $0x64,%eax
  403f6c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f71:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403f78:	00 00 
  403f7a:	e9 2c f0 ff ff       	jmp    0x402fab
  403f7f:	b8 65 00 00 00       	mov    $0x65,%eax
  403f84:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403f89:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403f90:	00 00 
  403f92:	e9 14 f0 ff ff       	jmp    0x402fab
  403f97:	b8 66 00 00 00       	mov    $0x66,%eax
  403f9c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403fa1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403fa8:	00 00 
  403faa:	e9 fc ef ff ff       	jmp    0x402fab
  403faf:	b8 67 00 00 00       	mov    $0x67,%eax
  403fb4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403fb9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403fc0:	00 00 
  403fc2:	e9 e4 ef ff ff       	jmp    0x402fab
  403fc7:	b8 67 00 00 00       	mov    $0x67,%eax
  403fcc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403fd1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  403fd8:	00 00 
  403fda:	e9 cc ef ff ff       	jmp    0x402fab
  403fdf:	b8 68 00 00 00       	mov    $0x68,%eax
  403fe4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  403fe9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  403ff0:	00 00 
  403ff2:	e9 b4 ef ff ff       	jmp    0x402fab
  403ff7:	b8 68 00 00 00       	mov    $0x68,%eax
  403ffc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404001:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404008:	00 00 
  40400a:	e9 9c ef ff ff       	jmp    0x402fab
  40400f:	b8 69 00 00 00       	mov    $0x69,%eax
  404014:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404019:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404020:	00 00 
  404022:	e9 84 ef ff ff       	jmp    0x402fab
  404027:	b8 69 00 00 00       	mov    $0x69,%eax
  40402c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404031:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404038:	00 00 
  40403a:	e9 6c ef ff ff       	jmp    0x402fab
  40403f:	b8 6a 00 00 00       	mov    $0x6a,%eax
  404044:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404049:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404050:	00 00 
  404052:	e9 54 ef ff ff       	jmp    0x402fab
  404057:	b8 6b 00 00 00       	mov    $0x6b,%eax
  40405c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404061:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404068:	00 00 
  40406a:	e9 3c ef ff ff       	jmp    0x402fab
  40406f:	b8 6c 00 00 00       	mov    $0x6c,%eax
  404074:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404079:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404080:	00 00 
  404082:	e9 24 ef ff ff       	jmp    0x402fab
  404087:	b8 6c 00 00 00       	mov    $0x6c,%eax
  40408c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404091:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404098:	00 00 
  40409a:	e9 0c ef ff ff       	jmp    0x402fab
  40409f:	b8 6c 00 00 00       	mov    $0x6c,%eax
  4040a4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4040a9:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4040b0:	00 00 
  4040b2:	e9 f4 ee ff ff       	jmp    0x402fab
  4040b7:	b8 6d 00 00 00       	mov    $0x6d,%eax
  4040bc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4040c1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4040c8:	00 00 
  4040ca:	e9 dc ee ff ff       	jmp    0x402fab
  4040cf:	b8 6d 00 00 00       	mov    $0x6d,%eax
  4040d4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4040d9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4040e0:	00 00 
  4040e2:	e9 c4 ee ff ff       	jmp    0x402fab
  4040e7:	b8 6e 00 00 00       	mov    $0x6e,%eax
  4040ec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4040f1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4040f8:	00 00 
  4040fa:	e9 ac ee ff ff       	jmp    0x402fab
  4040ff:	b8 6e 00 00 00       	mov    $0x6e,%eax
  404104:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404109:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404110:	00 00 
  404112:	e9 94 ee ff ff       	jmp    0x402fab
  404117:	b8 6e 00 00 00       	mov    $0x6e,%eax
  40411c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404121:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404128:	00 00 
  40412a:	e9 7c ee ff ff       	jmp    0x402fab
  40412f:	b8 6f 00 00 00       	mov    $0x6f,%eax
  404134:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404139:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404140:	00 00 
  404142:	e9 64 ee ff ff       	jmp    0x402fab
  404147:	b8 6f 00 00 00       	mov    $0x6f,%eax
  40414c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404151:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404158:	00 00 
  40415a:	e9 4c ee ff ff       	jmp    0x402fab
  40415f:	b8 6f 00 00 00       	mov    $0x6f,%eax
  404164:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404169:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404170:	00 00 
  404172:	e9 34 ee ff ff       	jmp    0x402fab
  404177:	b8 70 00 00 00       	mov    $0x70,%eax
  40417c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404181:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404188:	00 00 
  40418a:	e9 1c ee ff ff       	jmp    0x402fab
  40418f:	b8 71 00 00 00       	mov    $0x71,%eax
  404194:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404199:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4041a0:	00 00 
  4041a2:	e9 04 ee ff ff       	jmp    0x402fab
  4041a7:	b8 72 00 00 00       	mov    $0x72,%eax
  4041ac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4041b1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4041b8:	00 00 
  4041ba:	e9 ec ed ff ff       	jmp    0x402fab
  4041bf:	b8 73 00 00 00       	mov    $0x73,%eax
  4041c4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4041c9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4041d0:	00 00 
  4041d2:	e9 d4 ed ff ff       	jmp    0x402fab
  4041d7:	b8 73 00 00 00       	mov    $0x73,%eax
  4041dc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4041e1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4041e8:	00 00 
  4041ea:	e9 bc ed ff ff       	jmp    0x402fab
  4041ef:	b8 74 00 00 00       	mov    $0x74,%eax
  4041f4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4041f9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404200:	00 00 
  404202:	e9 a4 ed ff ff       	jmp    0x402fab
  404207:	b8 75 00 00 00       	mov    $0x75,%eax
  40420c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404211:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404218:	00 00 
  40421a:	e9 8c ed ff ff       	jmp    0x402fab
  40421f:	b8 76 00 00 00       	mov    $0x76,%eax
  404224:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404229:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404230:	00 00 
  404232:	e9 74 ed ff ff       	jmp    0x402fab
  404237:	b8 76 00 00 00       	mov    $0x76,%eax
  40423c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404241:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404248:	00 00 
  40424a:	e9 5c ed ff ff       	jmp    0x402fab
  40424f:	b8 77 00 00 00       	mov    $0x77,%eax
  404254:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404259:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404260:	00 00 
  404262:	e9 44 ed ff ff       	jmp    0x402fab
  404267:	b8 77 00 00 00       	mov    $0x77,%eax
  40426c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404271:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404278:	00 00 
  40427a:	e9 2c ed ff ff       	jmp    0x402fab
  40427f:	b8 77 00 00 00       	mov    $0x77,%eax
  404284:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404289:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404290:	00 00 
  404292:	e9 14 ed ff ff       	jmp    0x402fab
  404297:	b8 78 00 00 00       	mov    $0x78,%eax
  40429c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4042a1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4042a8:	00 00 
  4042aa:	e9 fc ec ff ff       	jmp    0x402fab
  4042af:	b8 78 00 00 00       	mov    $0x78,%eax
  4042b4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4042b9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4042c0:	00 00 
  4042c2:	e9 e4 ec ff ff       	jmp    0x402fab
  4042c7:	b8 79 00 00 00       	mov    $0x79,%eax
  4042cc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4042d1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4042d8:	00 00 
  4042da:	e9 cc ec ff ff       	jmp    0x402fab
  4042df:	b8 79 00 00 00       	mov    $0x79,%eax
  4042e4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4042e9:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4042f0:	00 00 
  4042f2:	e9 b4 ec ff ff       	jmp    0x402fab
  4042f7:	b8 79 00 00 00       	mov    $0x79,%eax
  4042fc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404301:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404308:	00 00 
  40430a:	e9 9c ec ff ff       	jmp    0x402fab
  40430f:	b8 7a 00 00 00       	mov    $0x7a,%eax
  404314:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404319:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404320:	00 00 
  404322:	e9 84 ec ff ff       	jmp    0x402fab
  404327:	b8 7a 00 00 00       	mov    $0x7a,%eax
  40432c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404331:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404338:	00 00 
  40433a:	e9 6c ec ff ff       	jmp    0x402fab
  40433f:	b8 7a 00 00 00       	mov    $0x7a,%eax
  404344:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404349:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404350:	00 00 
  404352:	e9 54 ec ff ff       	jmp    0x402fab
  404357:	b8 7b 00 00 00       	mov    $0x7b,%eax
  40435c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404361:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404368:	00 00 
  40436a:	e9 3c ec ff ff       	jmp    0x402fab
  40436f:	b8 7c 00 00 00       	mov    $0x7c,%eax
  404374:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404379:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404380:	00 00 
  404382:	e9 24 ec ff ff       	jmp    0x402fab
  404387:	b8 7d 00 00 00       	mov    $0x7d,%eax
  40438c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404391:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404398:	00 00 
  40439a:	e9 0c ec ff ff       	jmp    0x402fab
  40439f:	b8 7e 00 00 00       	mov    $0x7e,%eax
  4043a4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4043a9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4043b0:	00 00 
  4043b2:	e9 f4 eb ff ff       	jmp    0x402fab
  4043b7:	b8 7f 00 00 00       	mov    $0x7f,%eax
  4043bc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4043c1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4043c8:	00 00 
  4043ca:	e9 dc eb ff ff       	jmp    0x402fab
  4043cf:	b8 80 00 00 00       	mov    $0x80,%eax
  4043d4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4043d9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4043e0:	00 00 
  4043e2:	e9 c4 eb ff ff       	jmp    0x402fab
  4043e7:	b8 81 00 00 00       	mov    $0x81,%eax
  4043ec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4043f1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4043f8:	00 00 
  4043fa:	e9 ac eb ff ff       	jmp    0x402fab
  4043ff:	b8 81 00 00 00       	mov    $0x81,%eax
  404404:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404409:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404410:	00 00 
  404412:	e9 94 eb ff ff       	jmp    0x402fab
  404417:	b8 82 00 00 00       	mov    $0x82,%eax
  40441c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404421:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404428:	00 00 
  40442a:	e9 7c eb ff ff       	jmp    0x402fab
  40442f:	b8 82 00 00 00       	mov    $0x82,%eax
  404434:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404439:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404440:	00 00 
  404442:	e9 64 eb ff ff       	jmp    0x402fab
  404447:	b8 83 00 00 00       	mov    $0x83,%eax
  40444c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404451:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404458:	00 00 
  40445a:	e9 4c eb ff ff       	jmp    0x402fab
  40445f:	b8 84 00 00 00       	mov    $0x84,%eax
  404464:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404469:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404470:	00 00 
  404472:	e9 34 eb ff ff       	jmp    0x402fab
  404477:	b8 85 00 00 00       	mov    $0x85,%eax
  40447c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404481:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404488:	00 00 
  40448a:	e9 1c eb ff ff       	jmp    0x402fab
  40448f:	b8 85 00 00 00       	mov    $0x85,%eax
  404494:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404499:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4044a0:	00 00 
  4044a2:	e9 04 eb ff ff       	jmp    0x402fab
  4044a7:	b8 85 00 00 00       	mov    $0x85,%eax
  4044ac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4044b1:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4044b8:	00 00 
  4044ba:	e9 ec ea ff ff       	jmp    0x402fab
  4044bf:	b8 86 00 00 00       	mov    $0x86,%eax
  4044c4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4044c9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4044d0:	00 00 
  4044d2:	e9 d4 ea ff ff       	jmp    0x402fab
  4044d7:	b8 86 00 00 00       	mov    $0x86,%eax
  4044dc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4044e1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4044e8:	00 00 
  4044ea:	e9 bc ea ff ff       	jmp    0x402fab
  4044ef:	b8 87 00 00 00       	mov    $0x87,%eax
  4044f4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4044f9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404500:	00 00 
  404502:	e9 a4 ea ff ff       	jmp    0x402fab
  404507:	b8 87 00 00 00       	mov    $0x87,%eax
  40450c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404511:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404518:	00 00 
  40451a:	e9 8c ea ff ff       	jmp    0x402fab
  40451f:	b8 87 00 00 00       	mov    $0x87,%eax
  404524:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404529:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404530:	00 00 
  404532:	e9 74 ea ff ff       	jmp    0x402fab
  404537:	b8 88 00 00 00       	mov    $0x88,%eax
  40453c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404541:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404548:	00 00 
  40454a:	e9 5c ea ff ff       	jmp    0x402fab
  40454f:	b8 88 00 00 00       	mov    $0x88,%eax
  404554:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404559:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404560:	00 00 
  404562:	e9 44 ea ff ff       	jmp    0x402fab
  404567:	b8 89 00 00 00       	mov    $0x89,%eax
  40456c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404571:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404578:	00 00 
  40457a:	e9 2c ea ff ff       	jmp    0x402fab
  40457f:	b8 89 00 00 00       	mov    $0x89,%eax
  404584:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404589:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404590:	00 00 
  404592:	e9 14 ea ff ff       	jmp    0x402fab
  404597:	b8 89 00 00 00       	mov    $0x89,%eax
  40459c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4045a1:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4045a8:	00 00 
  4045aa:	e9 fc e9 ff ff       	jmp    0x402fab
  4045af:	b8 8a 00 00 00       	mov    $0x8a,%eax
  4045b4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4045b9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4045c0:	00 00 
  4045c2:	e9 e4 e9 ff ff       	jmp    0x402fab
  4045c7:	b8 8b 00 00 00       	mov    $0x8b,%eax
  4045cc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4045d1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4045d8:	00 00 
  4045da:	e9 cc e9 ff ff       	jmp    0x402fab
  4045df:	b8 8b 00 00 00       	mov    $0x8b,%eax
  4045e4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4045e9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4045f0:	00 00 
  4045f2:	e9 b4 e9 ff ff       	jmp    0x402fab
  4045f7:	b8 8c 00 00 00       	mov    $0x8c,%eax
  4045fc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404601:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404608:	00 00 
  40460a:	e9 9c e9 ff ff       	jmp    0x402fab
  40460f:	b8 8d 00 00 00       	mov    $0x8d,%eax
  404614:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404619:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404620:	00 00 
  404622:	e9 84 e9 ff ff       	jmp    0x402fab
  404627:	b8 8e 00 00 00       	mov    $0x8e,%eax
  40462c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404631:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404638:	00 00 
  40463a:	e9 6c e9 ff ff       	jmp    0x402fab
  40463f:	b8 8e 00 00 00       	mov    $0x8e,%eax
  404644:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404649:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404650:	00 00 
  404652:	e9 54 e9 ff ff       	jmp    0x402fab
  404657:	b8 8e 00 00 00       	mov    $0x8e,%eax
  40465c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404661:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404668:	00 00 
  40466a:	e9 3c e9 ff ff       	jmp    0x402fab
  40466f:	b8 8f 00 00 00       	mov    $0x8f,%eax
  404674:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404679:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404680:	00 00 
  404682:	e9 24 e9 ff ff       	jmp    0x402fab
  404687:	b8 90 00 00 00       	mov    $0x90,%eax
  40468c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404691:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404698:	00 00 
  40469a:	e9 0c e9 ff ff       	jmp    0x402fab
  40469f:	b8 91 00 00 00       	mov    $0x91,%eax
  4046a4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4046a9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4046b0:	00 00 
  4046b2:	e9 f4 e8 ff ff       	jmp    0x402fab
  4046b7:	b8 92 00 00 00       	mov    $0x92,%eax
  4046bc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4046c1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4046c8:	00 00 
  4046ca:	e9 dc e8 ff ff       	jmp    0x402fab
  4046cf:	b8 93 00 00 00       	mov    $0x93,%eax
  4046d4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4046d9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4046e0:	00 00 
  4046e2:	e9 c4 e8 ff ff       	jmp    0x402fab
  4046e7:	b8 94 00 00 00       	mov    $0x94,%eax
  4046ec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4046f1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4046f8:	00 00 
  4046fa:	e9 ac e8 ff ff       	jmp    0x402fab
  4046ff:	b8 95 00 00 00       	mov    $0x95,%eax
  404704:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404709:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404710:	00 00 
  404712:	e9 94 e8 ff ff       	jmp    0x402fab
  404717:	b8 96 00 00 00       	mov    $0x96,%eax
  40471c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404721:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404728:	00 00 
  40472a:	e9 7c e8 ff ff       	jmp    0x402fab
  40472f:	b8 97 00 00 00       	mov    $0x97,%eax
  404734:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404739:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404740:	00 00 
  404742:	e9 64 e8 ff ff       	jmp    0x402fab
  404747:	b8 98 00 00 00       	mov    $0x98,%eax
  40474c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404751:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404758:	00 00 
  40475a:	e9 4c e8 ff ff       	jmp    0x402fab
  40475f:	b8 99 00 00 00       	mov    $0x99,%eax
  404764:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404769:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404770:	00 00 
  404772:	e9 34 e8 ff ff       	jmp    0x402fab
  404777:	b8 9a 00 00 00       	mov    $0x9a,%eax
  40477c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404781:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404788:	00 00 
  40478a:	e9 1c e8 ff ff       	jmp    0x402fab
  40478f:	b8 9b 00 00 00       	mov    $0x9b,%eax
  404794:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404799:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4047a0:	00 00 
  4047a2:	e9 04 e8 ff ff       	jmp    0x402fab
  4047a7:	b8 9c 00 00 00       	mov    $0x9c,%eax
  4047ac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4047b1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4047b8:	00 00 
  4047ba:	e9 ec e7 ff ff       	jmp    0x402fab
  4047bf:	b8 9d 00 00 00       	mov    $0x9d,%eax
  4047c4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4047c9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4047d0:	00 00 
  4047d2:	e9 d4 e7 ff ff       	jmp    0x402fab
  4047d7:	b8 9e 00 00 00       	mov    $0x9e,%eax
  4047dc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4047e1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4047e8:	00 00 
  4047ea:	e9 bc e7 ff ff       	jmp    0x402fab
  4047ef:	b8 9f 00 00 00       	mov    $0x9f,%eax
  4047f4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4047f9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404800:	00 00 
  404802:	e9 a4 e7 ff ff       	jmp    0x402fab
  404807:	b8 a0 00 00 00       	mov    $0xa0,%eax
  40480c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404811:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404818:	00 00 
  40481a:	e9 8c e7 ff ff       	jmp    0x402fab
  40481f:	b8 a0 00 00 00       	mov    $0xa0,%eax
  404824:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404829:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404830:	00 00 
  404832:	e9 74 e7 ff ff       	jmp    0x402fab
  404837:	b8 a1 00 00 00       	mov    $0xa1,%eax
  40483c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404841:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404848:	00 00 
  40484a:	e9 5c e7 ff ff       	jmp    0x402fab
  40484f:	b8 a1 00 00 00       	mov    $0xa1,%eax
  404854:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404859:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404860:	00 00 
  404862:	e9 44 e7 ff ff       	jmp    0x402fab
  404867:	b8 a1 00 00 00       	mov    $0xa1,%eax
  40486c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404871:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404878:	00 00 
  40487a:	e9 2c e7 ff ff       	jmp    0x402fab
  40487f:	b8 a2 00 00 00       	mov    $0xa2,%eax
  404884:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404889:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404890:	00 00 
  404892:	e9 14 e7 ff ff       	jmp    0x402fab
  404897:	b8 a2 00 00 00       	mov    $0xa2,%eax
  40489c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4048a1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4048a8:	00 00 
  4048aa:	e9 fc e6 ff ff       	jmp    0x402fab
  4048af:	b8 a3 00 00 00       	mov    $0xa3,%eax
  4048b4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4048b9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4048c0:	00 00 
  4048c2:	e9 e4 e6 ff ff       	jmp    0x402fab
  4048c7:	b8 a3 00 00 00       	mov    $0xa3,%eax
  4048cc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4048d1:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4048d8:	00 00 
  4048da:	e9 cc e6 ff ff       	jmp    0x402fab
  4048df:	b8 a3 00 00 00       	mov    $0xa3,%eax
  4048e4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4048e9:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4048f0:	00 00 
  4048f2:	e9 b4 e6 ff ff       	jmp    0x402fab
  4048f7:	b8 a4 00 00 00       	mov    $0xa4,%eax
  4048fc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404901:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404908:	00 00 
  40490a:	e9 9c e6 ff ff       	jmp    0x402fab
  40490f:	b8 a4 00 00 00       	mov    $0xa4,%eax
  404914:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404919:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404920:	00 00 
  404922:	e9 84 e6 ff ff       	jmp    0x402fab
  404927:	b8 a5 00 00 00       	mov    $0xa5,%eax
  40492c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404931:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404938:	00 00 
  40493a:	e9 6c e6 ff ff       	jmp    0x402fab
  40493f:	b8 a5 00 00 00       	mov    $0xa5,%eax
  404944:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404949:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404950:	00 00 
  404952:	e9 54 e6 ff ff       	jmp    0x402fab
  404957:	b8 a5 00 00 00       	mov    $0xa5,%eax
  40495c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404961:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404968:	00 00 
  40496a:	e9 3c e6 ff ff       	jmp    0x402fab
  40496f:	b8 a6 00 00 00       	mov    $0xa6,%eax
  404974:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404979:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404980:	00 00 
  404982:	e9 24 e6 ff ff       	jmp    0x402fab
  404987:	b8 a6 00 00 00       	mov    $0xa6,%eax
  40498c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404991:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404998:	00 00 
  40499a:	e9 0c e6 ff ff       	jmp    0x402fab
  40499f:	b8 a7 00 00 00       	mov    $0xa7,%eax
  4049a4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4049a9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4049b0:	00 00 
  4049b2:	e9 f4 e5 ff ff       	jmp    0x402fab
  4049b7:	b8 a7 00 00 00       	mov    $0xa7,%eax
  4049bc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4049c1:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4049c8:	00 00 
  4049ca:	e9 dc e5 ff ff       	jmp    0x402fab
  4049cf:	b8 a7 00 00 00       	mov    $0xa7,%eax
  4049d4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4049d9:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4049e0:	00 00 
  4049e2:	e9 c4 e5 ff ff       	jmp    0x402fab
  4049e7:	b8 a8 00 00 00       	mov    $0xa8,%eax
  4049ec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4049f1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4049f8:	00 00 
  4049fa:	e9 ac e5 ff ff       	jmp    0x402fab
  4049ff:	b8 a8 00 00 00       	mov    $0xa8,%eax
  404a04:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404a09:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404a10:	00 00 
  404a12:	e9 94 e5 ff ff       	jmp    0x402fab
  404a17:	b8 a9 00 00 00       	mov    $0xa9,%eax
  404a1c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404a21:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404a28:	00 00 
  404a2a:	e9 7c e5 ff ff       	jmp    0x402fab
  404a2f:	b8 a9 00 00 00       	mov    $0xa9,%eax
  404a34:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404a39:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404a40:	00 00 
  404a42:	e9 64 e5 ff ff       	jmp    0x402fab
  404a47:	b8 a9 00 00 00       	mov    $0xa9,%eax
  404a4c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404a51:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404a58:	00 00 
  404a5a:	e9 4c e5 ff ff       	jmp    0x402fab
  404a5f:	b8 aa 00 00 00       	mov    $0xaa,%eax
  404a64:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404a69:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404a70:	00 00 
  404a72:	e9 34 e5 ff ff       	jmp    0x402fab
  404a77:	b8 aa 00 00 00       	mov    $0xaa,%eax
  404a7c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404a81:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404a88:	00 00 
  404a8a:	e9 1c e5 ff ff       	jmp    0x402fab
  404a8f:	b8 ab 00 00 00       	mov    $0xab,%eax
  404a94:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404a99:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404aa0:	00 00 
  404aa2:	e9 04 e5 ff ff       	jmp    0x402fab
  404aa7:	b8 ab 00 00 00       	mov    $0xab,%eax
  404aac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404ab1:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404ab8:	00 00 
  404aba:	e9 ec e4 ff ff       	jmp    0x402fab
  404abf:	b8 ab 00 00 00       	mov    $0xab,%eax
  404ac4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404ac9:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404ad0:	00 00 
  404ad2:	e9 d4 e4 ff ff       	jmp    0x402fab
  404ad7:	b8 ac 00 00 00       	mov    $0xac,%eax
  404adc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404ae1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404ae8:	00 00 
  404aea:	e9 bc e4 ff ff       	jmp    0x402fab
  404aef:	b8 ac 00 00 00       	mov    $0xac,%eax
  404af4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404af9:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404b00:	00 00 
  404b02:	e9 a4 e4 ff ff       	jmp    0x402fab
  404b07:	b8 ac 00 00 00       	mov    $0xac,%eax
  404b0c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404b11:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404b18:	00 00 
  404b1a:	e9 8c e4 ff ff       	jmp    0x402fab
  404b1f:	b8 ad 00 00 00       	mov    $0xad,%eax
  404b24:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404b29:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404b30:	00 00 
  404b32:	e9 74 e4 ff ff       	jmp    0x402fab
  404b37:	b8 ae 00 00 00       	mov    $0xae,%eax
  404b3c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404b41:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404b48:	00 00 
  404b4a:	e9 5c e4 ff ff       	jmp    0x402fab
  404b4f:	b8 af 00 00 00       	mov    $0xaf,%eax
  404b54:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404b59:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404b60:	00 00 
  404b62:	e9 44 e4 ff ff       	jmp    0x402fab
  404b67:	b8 b0 00 00 00       	mov    $0xb0,%eax
  404b6c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404b71:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404b78:	00 00 
  404b7a:	e9 2c e4 ff ff       	jmp    0x402fab
  404b7f:	b8 b1 00 00 00       	mov    $0xb1,%eax
  404b84:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404b89:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404b90:	00 00 
  404b92:	e9 14 e4 ff ff       	jmp    0x402fab
  404b97:	b8 b2 00 00 00       	mov    $0xb2,%eax
  404b9c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404ba1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404ba8:	00 00 
  404baa:	e9 fc e3 ff ff       	jmp    0x402fab
  404baf:	b8 b3 00 00 00       	mov    $0xb3,%eax
  404bb4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404bb9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404bc0:	00 00 
  404bc2:	e9 e4 e3 ff ff       	jmp    0x402fab
  404bc7:	b8 b3 00 00 00       	mov    $0xb3,%eax
  404bcc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404bd1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404bd8:	00 00 
  404bda:	e9 cc e3 ff ff       	jmp    0x402fab
  404bdf:	b8 b4 00 00 00       	mov    $0xb4,%eax
  404be4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404be9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404bf0:	00 00 
  404bf2:	e9 b4 e3 ff ff       	jmp    0x402fab
  404bf7:	b8 b4 00 00 00       	mov    $0xb4,%eax
  404bfc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404c01:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404c08:	00 00 
  404c0a:	e9 9c e3 ff ff       	jmp    0x402fab
  404c0f:	b8 b5 00 00 00       	mov    $0xb5,%eax
  404c14:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404c19:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404c20:	00 00 
  404c22:	e9 84 e3 ff ff       	jmp    0x402fab
  404c27:	b8 b5 00 00 00       	mov    $0xb5,%eax
  404c2c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404c31:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404c38:	00 00 
  404c3a:	e9 6c e3 ff ff       	jmp    0x402fab
  404c3f:	b8 b5 00 00 00       	mov    $0xb5,%eax
  404c44:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404c49:	49 c7 44 24 48 07 00 	movq   $0x7,0x48(%r12)
  404c50:	00 00 
  404c52:	e9 54 e3 ff ff       	jmp    0x402fab
  404c57:	b8 b6 00 00 00       	mov    $0xb6,%eax
  404c5c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404c61:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404c68:	00 00 
  404c6a:	e9 3c e3 ff ff       	jmp    0x402fab
  404c6f:	b8 b6 00 00 00       	mov    $0xb6,%eax
  404c74:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404c79:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404c80:	00 00 
  404c82:	e9 24 e3 ff ff       	jmp    0x402fab
  404c87:	b8 b7 00 00 00       	mov    $0xb7,%eax
  404c8c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404c91:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404c98:	00 00 
  404c9a:	e9 0c e3 ff ff       	jmp    0x402fab
  404c9f:	b8 b7 00 00 00       	mov    $0xb7,%eax
  404ca4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404ca9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404cb0:	00 00 
  404cb2:	e9 f4 e2 ff ff       	jmp    0x402fab
  404cb7:	b8 b8 00 00 00       	mov    $0xb8,%eax
  404cbc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404cc1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404cc8:	00 00 
  404cca:	e9 dc e2 ff ff       	jmp    0x402fab
  404ccf:	b8 b8 00 00 00       	mov    $0xb8,%eax
  404cd4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404cd9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404ce0:	00 00 
  404ce2:	e9 c4 e2 ff ff       	jmp    0x402fab
  404ce7:	b8 b9 00 00 00       	mov    $0xb9,%eax
  404cec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404cf1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404cf8:	00 00 
  404cfa:	e9 ac e2 ff ff       	jmp    0x402fab
  404cff:	b8 b9 00 00 00       	mov    $0xb9,%eax
  404d04:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404d09:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404d10:	00 00 
  404d12:	e9 94 e2 ff ff       	jmp    0x402fab
  404d17:	b8 b9 00 00 00       	mov    $0xb9,%eax
  404d1c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404d21:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404d28:	00 00 
  404d2a:	e9 7c e2 ff ff       	jmp    0x402fab
  404d2f:	b8 ba 00 00 00       	mov    $0xba,%eax
  404d34:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404d39:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404d40:	00 00 
  404d42:	e9 64 e2 ff ff       	jmp    0x402fab
  404d47:	b8 ba 00 00 00       	mov    $0xba,%eax
  404d4c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404d51:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404d58:	00 00 
  404d5a:	e9 4c e2 ff ff       	jmp    0x402fab
  404d5f:	b8 bb 00 00 00       	mov    $0xbb,%eax
  404d64:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404d69:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404d70:	00 00 
  404d72:	e9 34 e2 ff ff       	jmp    0x402fab
  404d77:	b8 bc 00 00 00       	mov    $0xbc,%eax
  404d7c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404d81:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404d88:	00 00 
  404d8a:	e9 1c e2 ff ff       	jmp    0x402fab
  404d8f:	b8 bd 00 00 00       	mov    $0xbd,%eax
  404d94:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404d99:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404da0:	00 00 
  404da2:	e9 04 e2 ff ff       	jmp    0x402fab
  404da7:	b8 be 00 00 00       	mov    $0xbe,%eax
  404dac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404db1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404db8:	00 00 
  404dba:	e9 ec e1 ff ff       	jmp    0x402fab
  404dbf:	b8 bf 00 00 00       	mov    $0xbf,%eax
  404dc4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404dc9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404dd0:	00 00 
  404dd2:	e9 d4 e1 ff ff       	jmp    0x402fab
  404dd7:	b8 bf 00 00 00       	mov    $0xbf,%eax
  404ddc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404de1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404de8:	00 00 
  404dea:	e9 bc e1 ff ff       	jmp    0x402fab
  404def:	b8 c0 00 00 00       	mov    $0xc0,%eax
  404df4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404df9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404e00:	00 00 
  404e02:	e9 a4 e1 ff ff       	jmp    0x402fab
  404e07:	b8 c0 00 00 00       	mov    $0xc0,%eax
  404e0c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404e11:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404e18:	00 00 
  404e1a:	e9 8c e1 ff ff       	jmp    0x402fab
  404e1f:	b8 c1 00 00 00       	mov    $0xc1,%eax
  404e24:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404e29:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404e30:	00 00 
  404e32:	e9 74 e1 ff ff       	jmp    0x402fab
  404e37:	b8 c1 00 00 00       	mov    $0xc1,%eax
  404e3c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404e41:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404e48:	00 00 
  404e4a:	e9 5c e1 ff ff       	jmp    0x402fab
  404e4f:	b8 c1 00 00 00       	mov    $0xc1,%eax
  404e54:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404e59:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404e60:	00 00 
  404e62:	e9 44 e1 ff ff       	jmp    0x402fab
  404e67:	b8 c2 00 00 00       	mov    $0xc2,%eax
  404e6c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404e71:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404e78:	00 00 
  404e7a:	e9 2c e1 ff ff       	jmp    0x402fab
  404e7f:	b8 c2 00 00 00       	mov    $0xc2,%eax
  404e84:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404e89:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404e90:	00 00 
  404e92:	e9 14 e1 ff ff       	jmp    0x402fab
  404e97:	b8 c3 00 00 00       	mov    $0xc3,%eax
  404e9c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404ea1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404ea8:	00 00 
  404eaa:	e9 fc e0 ff ff       	jmp    0x402fab
  404eaf:	b8 c3 00 00 00       	mov    $0xc3,%eax
  404eb4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404eb9:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404ec0:	00 00 
  404ec2:	e9 e4 e0 ff ff       	jmp    0x402fab
  404ec7:	b8 c4 00 00 00       	mov    $0xc4,%eax
  404ecc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404ed1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404ed8:	00 00 
  404eda:	e9 cc e0 ff ff       	jmp    0x402fab
  404edf:	b8 c5 00 00 00       	mov    $0xc5,%eax
  404ee4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404ee9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404ef0:	00 00 
  404ef2:	e9 b4 e0 ff ff       	jmp    0x402fab
  404ef7:	b8 c5 00 00 00       	mov    $0xc5,%eax
  404efc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404f01:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404f08:	00 00 
  404f0a:	e9 9c e0 ff ff       	jmp    0x402fab
  404f0f:	b8 c5 00 00 00       	mov    $0xc5,%eax
  404f14:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404f19:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404f20:	00 00 
  404f22:	e9 84 e0 ff ff       	jmp    0x402fab
  404f27:	b8 c6 00 00 00       	mov    $0xc6,%eax
  404f2c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404f31:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404f38:	00 00 
  404f3a:	e9 6c e0 ff ff       	jmp    0x402fab
  404f3f:	b8 c6 00 00 00       	mov    $0xc6,%eax
  404f44:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404f49:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404f50:	00 00 
  404f52:	e9 54 e0 ff ff       	jmp    0x402fab
  404f57:	b8 c7 00 00 00       	mov    $0xc7,%eax
  404f5c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404f61:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404f68:	00 00 
  404f6a:	e9 3c e0 ff ff       	jmp    0x402fab
  404f6f:	b8 c7 00 00 00       	mov    $0xc7,%eax
  404f74:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404f79:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404f80:	00 00 
  404f82:	e9 24 e0 ff ff       	jmp    0x402fab
  404f87:	b8 c7 00 00 00       	mov    $0xc7,%eax
  404f8c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404f91:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  404f98:	00 00 
  404f9a:	e9 0c e0 ff ff       	jmp    0x402fab
  404f9f:	b8 c8 00 00 00       	mov    $0xc8,%eax
  404fa4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404fa9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404fb0:	00 00 
  404fb2:	e9 f4 df ff ff       	jmp    0x402fab
  404fb7:	b8 c8 00 00 00       	mov    $0xc8,%eax
  404fbc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404fc1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  404fc8:	00 00 
  404fca:	e9 dc df ff ff       	jmp    0x402fab
  404fcf:	b8 c9 00 00 00       	mov    $0xc9,%eax
  404fd4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404fd9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  404fe0:	00 00 
  404fe2:	e9 c4 df ff ff       	jmp    0x402fab
  404fe7:	b8 c9 00 00 00       	mov    $0xc9,%eax
  404fec:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  404ff1:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  404ff8:	00 00 
  404ffa:	e9 ac df ff ff       	jmp    0x402fab
  404fff:	b8 c9 00 00 00       	mov    $0xc9,%eax
  405004:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405009:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  405010:	00 00 
  405012:	e9 94 df ff ff       	jmp    0x402fab
  405017:	b8 ca 00 00 00       	mov    $0xca,%eax
  40501c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405021:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  405028:	00 00 
  40502a:	e9 7c df ff ff       	jmp    0x402fab
  40502f:	b8 ca 00 00 00       	mov    $0xca,%eax
  405034:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405039:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  405040:	00 00 
  405042:	e9 64 df ff ff       	jmp    0x402fab
  405047:	b8 cb 00 00 00       	mov    $0xcb,%eax
  40504c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405051:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  405058:	00 00 
  40505a:	e9 4c df ff ff       	jmp    0x402fab
  40505f:	b8 cb 00 00 00       	mov    $0xcb,%eax
  405064:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405069:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  405070:	00 00 
  405072:	e9 34 df ff ff       	jmp    0x402fab
  405077:	b8 cb 00 00 00       	mov    $0xcb,%eax
  40507c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405081:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  405088:	00 00 
  40508a:	e9 1c df ff ff       	jmp    0x402fab
  40508f:	b8 cc 00 00 00       	mov    $0xcc,%eax
  405094:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405099:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4050a0:	00 00 
  4050a2:	e9 04 df ff ff       	jmp    0x402fab
  4050a7:	b8 cc 00 00 00       	mov    $0xcc,%eax
  4050ac:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4050b1:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  4050b8:	00 00 
  4050ba:	e9 ec de ff ff       	jmp    0x402fab
  4050bf:	b8 cd 00 00 00       	mov    $0xcd,%eax
  4050c4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4050c9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4050d0:	00 00 
  4050d2:	e9 d4 de ff ff       	jmp    0x402fab
  4050d7:	b8 cd 00 00 00       	mov    $0xcd,%eax
  4050dc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4050e1:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4050e8:	00 00 
  4050ea:	e9 bc de ff ff       	jmp    0x402fab
  4050ef:	b8 cd 00 00 00       	mov    $0xcd,%eax
  4050f4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4050f9:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  405100:	00 00 
  405102:	e9 a4 de ff ff       	jmp    0x402fab
  405107:	b8 ce 00 00 00       	mov    $0xce,%eax
  40510c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405111:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  405118:	00 00 
  40511a:	e9 8c de ff ff       	jmp    0x402fab
  40511f:	b8 ce 00 00 00       	mov    $0xce,%eax
  405124:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405129:	49 c7 44 24 48 06 00 	movq   $0x6,0x48(%r12)
  405130:	00 00 
  405132:	e9 74 de ff ff       	jmp    0x402fab
  405137:	b8 cf 00 00 00       	mov    $0xcf,%eax
  40513c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405141:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  405148:	00 00 
  40514a:	e9 5c de ff ff       	jmp    0x402fab
  40514f:	b8 cf 00 00 00       	mov    $0xcf,%eax
  405154:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405159:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  405160:	00 00 
  405162:	e9 44 de ff ff       	jmp    0x402fab
  405167:	b8 cf 00 00 00       	mov    $0xcf,%eax
  40516c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405171:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  405178:	00 00 
  40517a:	e9 2c de ff ff       	jmp    0x402fab
  40517f:	b8 d0 00 00 00       	mov    $0xd0,%eax
  405184:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  405189:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  405190:	00 00 
  405192:	e9 14 de ff ff       	jmp    0x402fab
  405197:	b8 d0 00 00 00       	mov    $0xd0,%eax
  40519c:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4051a1:	49 c7 44 24 48 0a 00 	movq   $0xa,0x48(%r12)
  4051a8:	00 00 
  4051aa:	e9 fc dd ff ff       	jmp    0x402fab
  4051af:	b8 d0 00 00 00       	mov    $0xd0,%eax
  4051b4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4051b9:	49 c7 44 24 48 0b 00 	movq   $0xb,0x48(%r12)
  4051c0:	00 00 
  4051c2:	e9 e4 dd ff ff       	jmp    0x402fab
  4051c7:	b8 d1 00 00 00       	mov    $0xd1,%eax
  4051cc:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4051d1:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4051d8:	00 00 
  4051da:	e9 cc dd ff ff       	jmp    0x402fab
  4051df:	b8 d2 00 00 00       	mov    $0xd2,%eax
  4051e4:	49 89 44 24 40       	mov    %rax,0x40(%r12)
  4051e9:	49 c7 44 24 48 01 00 	movq   $0x1,0x48(%r12)
  4051f0:	00 00 
  4051f2:	e9 b4 dd ff ff       	jmp    0x402fab
