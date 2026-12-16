# 울티마 II 번역 기준

[울티마 I의 검토본](https://github.com/iolo/apple2-ultima1-disassembly/blob/0ac43c20caafe720c4278531f6dcb1587c143f1e/korean/glossary.md)을 따른다. 플레이어는 그대, 왕은 하게체, 상인과 주점 주인은 하오체를 쓴다. 행동 결과는 짧게 쓴다. 이름 뒤에는 쉼표를 두거나 호칭을 앞세운다. 물건 이름과 수량은 붙임표로 잇는다. 관사와 복수형 어미는 생략한다.

| 원문 | 번역 |
|---|---|
| Lord British, Mondain, Minax | 로드 브리티시, 몬데인, 미낙스 |
| Brother Antos, Father Antos | 안토스 수사, 안토스 신부 |
| New San Antonio, Shadow Guard | 뉴 샌안토니오, 그림자 요새 |
| Hit points, food, experience, gold | 생명력, 식량, 경험치, 소지금. 대금 단위는 금 |
| Strength, agility, stamina, charisma, wisdom, intelligence | 힘, 민첩성, 지구력, 매력, 지혜, 지능 |
| Human, elf, dwarf, hobbit | 인간, 엘프, 드워프, 호빗. 이번 판은 Hobbit으로 표기한다. |
| Fighter, cleric, wizard, thief | 전사, 성직자, 마법사, 도적 |
| Light sword, phaser, quick sword, ENILNO | 광선검, 페이저, 쾌검, 에닐노(ENILNO) |
| Chain, plate, reflect, power | 사슬 갑옷, 판금 갑옷, 반사복, 강화복 |
| Ankh, blue tassle, brass button, skull key, tri-lithium | 앙크, 푸른 술(장식), 황동 단추, 해골 열쇠, 트리리튬 |
| Legends, B.C., A.D. | 전설의 시대, 기원전, 서기 |
| Xeno, Yako, Zabo | 제노, 야코, 자보. 좌표 입력은 숫자 한 자리씩이다. |
| Hyperwarp, X | 초공간 도약, 행성 X |

## 입력

메뉴 D는 시범, P는 시작, C는 인물 만들기다. 이름은 영문 12자까지다. M/F, Y/N, ESC와 숫자 선택은 그대로 둔다. 대화의 질문은 등장인물의 대사다. Y 명령은 입력한 글자를 Return까지 표시한다. 한글 입력은 필요 없다.

| 키 | 순서대로 대응하는 명령 |
|---|---|
| A B C D E F G | 공격, 탑승, 주문 사용, 내려가기, 진입, 발사, 줍기 |
| H I J K L M N | 초공간 도약, 횃불 켜기, 점프, 올라가기, 발진, 주문 준비, 시간 정지 |
| O P Q R S T | 금 바치기, 대기, 종료 또는 저장, 무기 선택, 훔치기, 거래 |
| U V W X Y Z | 잠금 해제, 주변 보기, 갑옷 착용, 내리기, 외치기, 상태 |

## 진행과 지명

[Andrew Schultz의 울티마 II 공략](https://gamefaqs.gamespot.com/appleii/582346-ultima-ii-the-revenge-of-the-enchantress/faqs/20699)과 대조했다. PLY/TLK.11의 9-9-9와 행성 X, SPACE/TLK.93의 축복, 뉴 샌안토니오의 반지가 이어진다. $8384 이후 행성 9의 성에서 행동 $81이 $4E36을 설정한다. $7EA7은 100금 단위로 5 이상과 축복을 검사한다. $7E85의 에닐노는 별도 보상이다. 대사에서 제시한 금액과 좌표는 그대로 둔다.

지도의 간판은 지형 위의 글자만 바꿀 예정이다. 한 간판이 여러 줄이면 위에서 아래로 읽는다. AP.41의 MINIS RY, PROPAGA DA, LOBSTE는 훼손된 영문을 문맥으로 읽었다. AP.93의 대각선 OZYMANDIAS와 중앙 약자, 창살처럼 반복된 I와 Q는 원형을 유지한다. 타이틀의 Ultima와 ][ 도안은 보존하고 부제는 번역한다.
