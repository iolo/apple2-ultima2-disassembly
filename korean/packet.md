# 울티마 II 한글판 번역 검토

Review SHA-256 958eb516e1a938488d6b3995f87a717f712243a3db6e96165451fc4ca2b88a5d

666건입니다. 수정할 때는 ID와 새 문구를 함께 적어 주세요. [번역 기준](glossary.md)도 검토 대상입니다.
↵는 줄 첫 칸으로 이동하는 줄바꿈입니다. 표시 없는 줄바꿈은 열을 유지합니다. ♪는 경고음입니다. 공백도 한 칸입니다.
표의 크기는 원본 바이트, 한글 예상 바이트(길이 필드 제외), 가장 긴 줄의 칸 수, 창 너비 순입니다. HGR 한 칸은 7×8입니다.
지도 간판은 글자 타일 하나에 한글 두 칸으로 계산했습니다. 좌표는 왼쪽 위가 (0,0)입니다.

## 조합 미리보기

173가지 조합을 확인했습니다. 같은 유형은 가장 긴 예를 표시합니다. 99와 9999는 너비 시험용입니다. 마지막 네 줄이 대화창에 남습니다.

**CREATE** · 40칸 · 마지막 열 위치 26 · 창 높이 초과 0줄

```
               인물 만들기

                     남은 능력치 점수 : 90

           힘..............99
           민첩성............99
           지구력............99
           매력.............99
           지혜.............99
           지능.............99

             성별 M/F-여자
                 종족-드워프
                 직업-성직자
                 이름-ABCDEFGHIJKL

                이대로 할까요(Y/N)-Y

        종족:          직업:
         1-인간         1-전사
         2-엘프         2-성직자
         3-드워프       3-마법사
         4-호빗         4-도적
```

**menu** · 40칸 · 마지막 열 위치 21 · 창 높이 초과 0줄

```
               울티마 ][

                마녀

                미낙스의

              복수




     키 입력 -

      'D' - 시범 보기

      'P' - 울티마 ][ 시작

      'C' - 새 인물 만들기

     선택:P


     (C)-1982,1989 로드 브리티시
           및 오리진 시스템즈
```

**counter 4502** · 9칸 · 마지막 열 위치 9 · 창 높이 초과 0줄

```
생명력  9999
```

**counter 4523** · 9칸 · 마지막 열 위치 9 · 창 높이 초과 0줄

```
식량   9999
```

**counter 4545** · 9칸 · 마지막 열 위치 9 · 창 높이 초과 0줄

```
경험치  9999
```

**counter 455F** · 9칸 · 마지막 열 위치 9 · 창 높이 초과 0줄

```
소지금  9999
```

**flight 893E** · 9칸 · 마지막 열 위치 7 · 창 높이 초과 0줄

```
연료=  99
```

**flight 894E** · 9칸 · 마지막 열 위치 7 · 창 높이 초과 0줄

```
제노=  99
```

**flight 895E** · 9칸 · 마지막 열 위치 7 · 창 높이 초과 0줄

```
야코=  99
```

**flight 896E** · 9칸 · 마지막 열 위치 7 · 창 높이 초과 0줄

```
자보=  99
```

**warp** · 30칸 · 마지막 열 위치 0 · 창 높이 초과 0줄

```
초공간 도약 목적지:
제노=9 야코=9 자보=9
초공간 도약 준비!

```

**level** · 37칸 · 마지막 열 위치 16 · 창 높이 초과 0줄

```
레벨 99 남자 드워프 성직자
```

**equipment** · 38칸 · 마지막 열 위치 33 · 창 높이 초과 0줄

```
 갑옷: 맨몸                     열쇠-99
```

**attributes** · 38칸 · 마지막 열 위치 37 · 창 높이 초과 0줄

```
        힘-99       민첩성-99       지혜-99
```

**inventory** · 38칸 · 마지막 열 위치 32 · 창 높이 초과 0줄

```
            단검-99 철퇴-99 도끼-99 활-99
 검-99 대검-99 광선검-99 페이저-99 쾌검-99
```

**items** · 38칸 · 마지막 열 위치 30 · 창 높이 초과 0줄

```
 마법봉-99             내려갈 사다리-99
```

**death** · 30칸 · 마지막 열 위치 0 · 창 높이 초과 0줄

```
ABCDEFGHIJKL 사망!

```

**sleep** · 30칸 · 마지막 열 위치 24 · 창 높이 초과 0줄

```
명령: ZZZZZZZZZZZZZZZZZZZZ
```

**king** · 30칸 · 마지막 열 위치 16 · 창 높이 초과 0줄

```
어서 오게, 내 아이야 ABCDEFGHIJKL
먼저 조공 50금을 바치게!
그 보답으로 생명력 +0300
```

**food** · 30칸 · 마지막 열 위치 0 · 창 높이 초과 0줄

```
식량 100개의 값은 9999
금이오. 사겠소? (Y/N) 예,
양파 빼고 포장해 주시오!

```

**horse** · 30칸 · 마지막 열 위치 9 · 창 높이 초과 0줄

```
탈것 가게에 잘 오셨소!
말 한 필에 9999
금이오. 사겠소? (Y/N) Y
힘차게 달리시오!
```

**battle** · 30칸 · 마지막 열 위치 18 · 창 높이 초과 0줄

```

처치--소지금+99--경험치+99
```

**cleric** · 30칸 · 마지막 열 위치 11 · 창 높이 초과 0줄

```
어서 오시오, 형제 ABCDEFGHIJKL
1-빛, 2-하행 사다리, 3-상행 사다리
4-벽 통과, 5-지상 귀환, 6-기도
무엇을 찾으시오? 6
```

**wizard** · 30칸 · 마지막 열 위치 12 · 창 높이 초과 0줄

```
ABCDEFGHIJKL, 만나서 반갑소!
1-빛, 2-하행 사다리, 3-상행 사다리
4-마법 화살, 5-순간이동, 6-즉사
하나 둘 셋...? 6
```

**spell** · 30칸 · 마지막 열 위치 7 · 창 높이 초과 0줄

```
주문 내려갈 사다리 5개에 9999
사겠소, 벗이여? (Y/N) 예,
5개 사겠소!
```

**ready** · 30칸 · 마지막 열 위치 10 · 창 높이 초과 1줄

```
무기 선택:
1-단검, 2-철퇴, 3-도끼, 4-활
5-검, 6-대검, 7-광선검, 8-페이저
9-쾌검. 어느 것? 7
광선검 준비 완료.
```

**magic** · 30칸 · 마지막 열 위치 16 · 창 높이 초과 0줄

```
준비할 주문 번호 2
주문 준비 => 내려갈 사다리
```

**cast** · 30칸 · 마지막 열 위치 14 · 창 높이 초과 0줄

```
주문-내려갈 사다리-실패!
```

**shop** · 30칸 · 마지막 열 위치 12 · 창 높이 초과 3줄

```
       무기 가게
1-단검, 2-철퇴, 3-도끼, 4-활
5-검, 6-대검, 7-광선검, 8-페이저
어느 걸 보시겠소? 7
아, 좋소! 광선검
그대에겐 단돈 9999!
어떻소? (Y/N) Y
```

**orbit** · 30칸 · 마지막 열 위치 0 · 창 높이 초과 0줄

```
선회 중인 궤도: 행성 X.

```

**wear** · 30칸 · 마지막 열 위치 8 · 창 높이 초과 2줄

```
갑옷 선택:
1-천옷, 2-가죽, 3-사슬
4-판금, 5-반사복, 6-강화복
어느 것? 2
가죽 갑옷 <-이 갑옷을 입기엔
힘이 부족하다!
```

**wizard shop** · 30칸 · 마지막 열 위치 8 · 창 높이 초과 0줄

```
주문 내려갈 사다리 5개에 9999
사 주시겠소? (Y/N) 예
안녕히 가시오!
```

**victory** · 30칸 · 마지막 열 위치 15 · 창 높이 초과 2줄

```


그대는 우주를 구하고
울티마 ][를 끝마쳤다!
이제 울티마 III에서
사악한 엑소더스를 무찔러라!
```

## 그림과 지도

원본을 흑백으로 표시했습니다. 한글 글꼴을 적용하기 전입니다. 움직이는 용과 작품 로고, 로마 숫자는 보존합니다. II의 하단 부제와 PIC.CAS, PIC.TWN의 글씨는 번역합니다. PIC.RUS는 시범에서 불러오지 않습니다. 마지막 장면은 AP.30과 END의 출력입니다.

[II](art/II.png) · `214111fbf5818746ac7ba29a3bb6b76a723aee0532efc24b45c4b917b538caed`

![II](art/II.png)

[UL](art/UL.png) · `8b2c8cb6385c07e0b9ca88c506cf138db96ddd4aa4213645a53866e860b13b75`

[FL](art/FL.png) · `22d81dca4b441d94a861d738340d5dd0c01f22fc208b9c6d4b3f2227730487bf`

[WII](art/WII.png) · `991feced61faa8cc4c97cb48ddcc22ab81d40700cf0d4669e707e507e13c6d82`

[PIC.CAS](art/PIC.CAS.png) · `4272babd12a348fbe527ef28a456d26d31dc74cd5ea12f9221603a16e4283d6d`

![PIC.CAS](art/PIC.CAS.png)

[PIC.DNG](art/PIC.DNG.png) · `a1d4f3b296e4ced5cdc7f56b3c12b0f1c88ce6a008b6753c49f820593a36aa4a`

[PIC.MIN](art/PIC.MIN.png) · `ac0d2dabdca060de86c850feab7f0dd1ee54902046a2767f72b6447eba2b102b`

[PIC.OUT](art/PIC.OUT.png) · `8eb4482655c5908670eab09eed1614f5d9ccd2bf6ac1fffe1e5c819591b8eaa3`

[PIC.RUS](art/PIC.RUS.png) · `0ca9bfc9322d5c15af060cd94344772b8f61a1272736b421b2e0650db342ae54`

[PIC.SPA](art/PIC.SPA.png) · `c92df80f1f9c3601218e276f01e394f8d7194e69df3b4e2bbbd488786e26ee9c`

[PIC.TWN](art/PIC.TWN.png) · `e0f88ed8b3b8a1a0cd01403150270ac8561f218785e388774c3a276aa79ba994`

![PIC.TWN](art/PIC.TWN.png)

[dragon](art/dragon.png) · `8bc34d38e02ee868be726aa60565bb74096458acd5b6d94e0966cb5386727eb6`

[PLY-M-AP.03](art/PLY-M-AP.03.png) · `f90dfbc9f981c4b95a94940c393f5103ac4a2261ae6145cd46e9e59bbe24b8a9`

[PLY-M-AP.11](art/PLY-M-AP.11.png) · `1c9ce2389840bf64ffa167b16aef395b570f0d11d44ecedb6a7dd2ff8ba87d3a`

[PLY-M-AP.21](art/PLY-M-AP.21.png) · `7f2f5b71677a2cb8c5cd050bc74e41a355430638423915ab2ee033415ceb92e9`

[PLY-M-AP.22](art/PLY-M-AP.22.png) · `c3bc87efe6719c7e517f1a74af20f85c312ae0458f704a62fad9d3f06c7e89a1`

[PLY-M-AP.23](art/PLY-M-AP.23.png) · `209efe83354679a75c053070ae367d58b3166d77ccd220023a06cb37fba47039`

[PLY-M-AP.31](art/PLY-M-AP.31.png) · `9e08117a2a595232e350cea55c4ee6c59ac7474124a8204aaab39611cb5787b5`

[PLY-M-AP.32](art/PLY-M-AP.32.png) · `0e63764f5500fc5f994f618bd30ec4cd580771337b6ca4aabb12daa24f32e478`

[PLY-M-AP.33](art/PLY-M-AP.33.png) · `3d80ff40018d7fab3245abc93b9409839dc2333d0535bbd59bbf0eb60af8a867`

[PLY-M-AP.41](art/PLY-M-AP.41.png) · `2f872d2f076955b85a24ad62b672e69121a4b274924f739aa0ec0dfe4c34fd49`

[SPACE-M-AP.32](art/SPACE-M-AP.32.png) · `ccb632c385c76d9de443a0e310179bb13dc4b5520a09bcb2d8d7386bd2a1463f`

[SPACE-M-AP.41](art/SPACE-M-AP.41.png) · `cf92dc0f29686d2b7606d18d089304fec0e46194559264ed5c49fa4b0007bcd3`

[SPACE-M-AP.61](art/SPACE-M-AP.61.png) · `8eaed2c6a40dde2c6c061787f074cfa0713e7624758658f033d2625d8a52825c`

[SPACE-M-AP.71](art/SPACE-M-AP.71.png) · `21fc02c3d459b880cd9f261f3223e14d26f88048b32fd7ba4e10a94cc17a3e50`

[SPACE-M-AP.81](art/SPACE-M-AP.81.png) · `510dc579e504283bf0bcf2ab08ffdfedff074eafc9219c217d29cf419de6bfaf`

[SPACE-M-AP.82](art/SPACE-M-AP.82.png) · `6f778695baf42a02abc9798902564e16daa1ec9831bea1feb5d5ea289390f724`

[SPACE-M-AP.92](art/SPACE-M-AP.92.png) · `2a2fe682c57e5a16fd40554c60026b35b3834b3f646d3f66704e02206999883b`

[SPACE-M-AP.93](art/SPACE-M-AP.93.png) · `91eb7a50a8b2bff5c3b2a173318734af3bea0e162285fc454d7fc289d29a8eb0`

## 문구별 대조

같은 문구라도 호출 위치에 따라 ID가 다릅니다. TLK 번호는 1부터 시작합니다. 지도 ID의 끝은 x-y입니다. 두 STARS.OBJ는 같은 번역을 사용합니다.

### MI.HELLO

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>MI.HELLO/602C<br>title_text · HGR 0..39 x 0..23</td><td><pre>Ultima ][↵<br></pre></td><td><pre>울티마 ][↵<br></pre></td><td>11 / 10 / 6 / 40</td></tr>
<tr><td>MI.HELLO/605D<br>title_text · HGR 0..39 x 0..23</td><td><pre>Play Ultima ][↵<br></pre></td><td><pre>울티마 ][ 시작↵<br></pre></td><td>16 / 15 / 9 / 40</td></tr>
<tr><td>MI.HELLO/60B5<br>title_text · HGR 0..39 x 0..23</td><td><pre>Origin Systems</pre></td><td><pre>오리진 시스템즈가</pre></td><td>15 / 17 / 9 / 40</td></tr>
<tr><td>MI.HELLO/60CE<br>title_text · HGR 0..39 x 0..23</td><td><pre>proudly presents↵<br></pre></td><td><pre>자랑스럽게 선보입니다↵<br></pre></td><td>18 / 22 / 11 / 40</td></tr>
<tr><td>MI.HELLO/6102<br>title_text · HGR 0..39 x 0..23</td><td><pre>Part ][</pre></td><td><pre>제2편</pre></td><td>8 / 5 / 3 / 40</td></tr>
<tr><td>MI.HELLO/6114<br>title_text · HGR 0..39 x 0..23</td><td><pre>of the #1 best-selling</pre></td><td><pre>판매 1위에 빛나는</pre></td><td>23 / 17 / 10 / 40</td></tr>
<tr><td>MI.HELLO/6135<br>title_text · HGR 0..39 x 0..23</td><td><pre>fantasy role-playing game</pre></td><td><pre>판타지 롤플레잉 게임</pre></td><td>26 / 20 / 11 / 40</td></tr>
<tr><td>MI.HELLO/6159<br>title_text · HGR 0..39 x 0..23</td><td><pre>by Lord British↵<br></pre></td><td><pre>로드 브리티시 작품↵<br></pre></td><td>17 / 19 / 10 / 40</td></tr>
<tr><td>MI.HELLO/6252<br>title_text · HGR 0..39 x 0..23</td><td><pre>Ultima ][<br><br></pre></td><td><pre>울티마 ][<br><br></pre></td><td>12 / 11 / 6 / 40</td></tr>
<tr><td>MI.HELLO/6265<br>title_text · HGR 0..39 x 0..23</td><td><pre>Revenge<br><br></pre></td><td><pre>마녀<br><br></pre></td><td>10 / 6 / 2 / 40</td></tr>
<tr><td>MI.HELLO/6276<br>title_text · HGR 0..39 x 0..23</td><td><pre>of  the<br><br></pre></td><td><pre>미낙스의<br><br></pre></td><td>10 / 10 / 4 / 40</td></tr>
<tr><td>MI.HELLO/6287<br>title_text · HGR 0..39 x 0..23</td><td><pre>Enchantress</pre></td><td><pre>복수</pre></td><td>12 / 4 / 2 / 40</td></tr>
<tr><td>MI.HELLO/629E<br>title_text · HGR 0..39 x 0..23</td><td><pre><br>(C)-1982,1989 by Lord British</pre></td><td><pre><br>(C)-1982,1989 로드 브리티시</pre></td><td>31 / 28 / 21 / 40</td></tr>
<tr><td>MI.HELLO/62C4<br>title_text · HGR 0..39 x 0..23</td><td><pre><br>and Origin Systems</pre></td><td><pre><br>및 오리진 시스템즈</pre></td><td>20 / 19 / 10 / 40</td></tr>
<tr><td>MI.HELLO/62E3<br>title_text · HGR 0..39 x 0..23</td><td><pre><br>Type -</pre></td><td><pre><br>키 입력 -</pre></td><td>8 / 10 / 6 / 40</td></tr>
<tr><td>MI.HELLO/62F2<br>title_text · HGR 0..39 x 0..23</td><td><pre><br><br>&#x27;D&#x27; - For a Demonstration</pre></td><td><pre><br><br>&#x27;D&#x27; - 시범 보기</pre></td><td>28 / 17 / 11 / 40</td></tr>
<tr><td>MI.HELLO/6315<br>title_text · HGR 0..39 x 0..23</td><td><pre><br><br>&#x27;P&#x27; - Play a game of Ultima ][</pre></td><td><pre><br><br>&#x27;P&#x27; - 울티마 ][ 시작</pre></td><td>33 / 22 / 15 / 40</td></tr>
<tr><td>MI.HELLO/633D<br>title_text · HGR 0..39 x 0..23</td><td><pre><br><br>&#x27;C&#x27; - Create a new character</pre></td><td><pre><br><br>&#x27;C&#x27; - 새 인물 만들기</pre></td><td>31 / 22 / 14 / 40</td></tr>
<tr><td>MI.HELLO/6363<br>title_text · HGR 0..39 x 0..23</td><td><pre><br><br>Choice:</pre></td><td><pre><br><br>선택:</pre></td><td>10 / 7 / 3 / 40</td></tr>
<tr><td>MI.HELLO/63F8<br>title_text · HGR 0..39 x 0..23</td><td><pre>Ultima ][↵<br></pre></td><td><pre>울티마 ][↵<br></pre></td><td>11 / 10 / 6 / 40</td></tr>
<tr><td>MI.HELLO/6438<br>title_text · HGR 0..39 x 0..23</td><td><pre>        Battle Strange Creatures↵<br>      Across the Face of the Earth↵<br></pre></td><td><pre>               지구 곳곳을 누비며↵<br>              기이한 생물들과 싸워라↵<br></pre></td><td>69 / 71 / 26 / 40</td></tr>
<tr><td>MI.HELLO/64BF<br>title_text · HGR 0..39 x 0..23</td><td><pre>   Search for Clues in Careless Words↵<br>        Spoken at the Local Pub↵<br></pre></td><td><pre>             동네 주점에서 무심코 흘린↵<br>            말 한마디에서 단서를 찾아라↵<br></pre></td><td>71 / 79 / 27 / 40</td></tr>
<tr><td>MI.HELLO/6548<br>title_text · HGR 0..39 x 0..23</td><td><pre>        Plead with Medieval Kings↵<br>             for Assistance↵<br></pre></td><td><pre>              중세의 왕들을 찾아가↵<br>                도움을 청하라↵<br></pre></td><td>63 / 65 / 25 / 40</td></tr>
<tr><td>MI.HELLO/65C9<br>title_text · HGR 0..39 x 0..23</td><td><pre>   Traverse Deep Dark Deadly Dungeons↵<br>       and Tall Terrifying Towers↵<br></pre></td><td><pre>           죽음이 도사린 깊고 어두운 던전과↵<br>           하늘 높이 솟은 공포의 탑을 지나↵<br></pre></td><td>73 / 87 / 29 / 40</td></tr>
<tr><td>MI.HELLO/6654<br>title_text · HGR 0..39 x 0..23</td><td><pre>      Travel Throughout the Galaxy↵<br>   to the Planets of Our Solar System↵<br></pre></td><td><pre>               은하계를 가로질러↵<br>             태양계의 행성들을 여행하라↵<br></pre></td><td>74 / 73 / 27 / 40</td></tr>
<tr><td>MI.HELLO/66E0<br>title_text · HGR 0..39 x 0..23</td><td><pre>   And Conquer Time Itself to Battle↵<br>        Minax the Enchantress!↵<br></pre></td><td><pre>              그리고 시간마저 정복해↵<br>              마녀 미낙스와 맞서라!↵<br></pre></td><td>69 / 73 / 26 / 40</td></tr>
</table>

### CREATE

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>CREATE/6017<br>print_form · HGR 0..39 x 0..23</td><td><pre>Save unavailable - press ESC</pre></td><td><pre>저장 불가 - ESC를 누르시오</pre></td><td>29 / 26 / 17 / 40</td></tr>
<tr><td>CREATE/605B<br>print_form · HGR 0..39 x 0..23</td><td><pre>           Player Generation</pre></td><td><pre>               인물 만들기</pre></td><td>29 / 26 / 21 / 40</td></tr>
<tr><td>CREATE/607B<br>print_form · HGR 0..39 x 0..23</td><td><pre>↵<br><br>     Points left to distribute : </pre></td><td><pre>↵<br><br>                     남은 능력치 점수 : </pre></td><td>36 / 42 / 33 / 40</td></tr>
<tr><td>CREATE/60B2<br>print_form · HGR 0..39 x 0..23</td><td><pre>↵<br><br>           Strength.......↵<br>           Agility........↵<br>           Stamina........↵<br>           Charisma.......↵<br>           Wisdom.........↵<br>           Intelligence...↵<br><br>                M/F-↵<br>               Race-↵<br>               Type-↵<br>               Name-↵<br><br>          Satisfactory (Y/N)-↵<br><br>        RACES:         TYPES:↵<br>         1-Human        1-Fighter↵<br>         2-Elf          2-Cleric↵<br>         3-Dwarf        3-Wizard↵<br>         4-Hobbit       4-Thief</pre></td><td><pre>↵<br><br>           힘..............↵<br>           민첩성............↵<br>           지구력............↵<br>           매력.............↵<br>           지혜.............↵<br>           지능.............↵<br><br>             성별 M/F-↵<br>                 종족-↵<br>                 직업-↵<br>                 이름-↵<br><br>                이대로 할까요(Y/N)-↵<br><br>        종족:          직업:↵<br>         1-인간         1-전사↵<br>         2-엘프         2-성직자↵<br>         3-드워프       3-마법사↵<br>         4-호빗         4-도적</pre></td><td>443 / 464 / 29 / 40</td></tr>
<tr><td>CREATE/62E1<br>print_form · HGR 0..39 x 0..23</td><td><pre>MALE</pre></td><td><pre>남자</pre></td><td>5 / 4 / 2 / 40</td></tr>
<tr><td>CREATE/6308<br>print_form · HGR 0..39 x 0..23</td><td><pre>FEMALE</pre></td><td><pre>여자</pre></td><td>7 / 4 / 2 / 40</td></tr>
<tr><td>CREATE/633B<br>print_form · HGR 0..39 x 0..23</td><td><pre>HUMAN</pre></td><td><pre>인간</pre></td><td>6 / 4 / 2 / 40</td></tr>
<tr><td>CREATE/6363<br>print_form · HGR 0..39 x 0..23</td><td><pre>ELF</pre></td><td><pre>엘프</pre></td><td>4 / 4 / 2 / 40</td></tr>
<tr><td>CREATE/6389<br>print_form · HGR 0..39 x 0..23</td><td><pre>DWARF</pre></td><td><pre>드워프</pre></td><td>6 / 6 / 3 / 40</td></tr>
<tr><td>CREATE/63B4<br>print_form · HGR 0..39 x 0..23</td><td><pre>HOBBIT</pre></td><td><pre>호빗</pre></td><td>7 / 4 / 2 / 40</td></tr>
<tr><td>CREATE/63F0<br>print_form · HGR 0..39 x 0..23</td><td><pre>FIGHTER</pre></td><td><pre>전사</pre></td><td>8 / 4 / 2 / 40</td></tr>
<tr><td>CREATE/641A<br>print_form · HGR 0..39 x 0..23</td><td><pre>CLERIC</pre></td><td><pre>성직자</pre></td><td>7 / 6 / 3 / 40</td></tr>
<tr><td>CREATE/6443<br>print_form · HGR 0..39 x 0..23</td><td><pre>WIZARD</pre></td><td><pre>마법사</pre></td><td>7 / 6 / 3 / 40</td></tr>
<tr><td>CREATE/646F<br>print_form · HGR 0..39 x 0..23</td><td><pre>THIEF</pre></td><td><pre>도적</pre></td><td>6 / 4 / 2 / 40</td></tr>
<tr><td>CREATE/652B<br>print_form · HGR 0..39 x 0..23</td><td><pre>To play Ultima II</pre></td><td><pre>울티마 II를 하려면</pre></td><td>18 / 18 / 11 / 40</td></tr>
<tr><td>CREATE/6547<br>print_form · HGR 0..39 x 0..23</td><td><pre>press ESC for menu   </pre></td><td><pre>ESC로 메뉴에 돌아가시오</pre></td><td>22 / 23 / 14 / 40</td></tr>
</table>

### STD.SUBS.OBJ

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>STD.SUBS.OBJ/40D6<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Male</pre></td><td><pre>남자</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/40DF<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Female</pre></td><td><pre>여자</pre></td><td>7 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/4502<br>print_inline · HGR counters 31..39 x 20..23</td><td><pre>H.P. </pre></td><td><pre>생명력  </pre></td><td>6 / 8 / 5 / 9</td></tr>
<tr><td>STD.SUBS.OBJ/4523<br>print_inline · HGR counters 31..39 x 20..23</td><td><pre><br>Food </pre></td><td><pre><br>식량   </pre></td><td>7 / 8 / 5 / 9</td></tr>
<tr><td>STD.SUBS.OBJ/4545<br>print_inline · HGR counters 31..39 x 20..23</td><td><pre><br>Exp. </pre></td><td><pre><br>경험치  </pre></td><td>7 / 9 / 5 / 9</td></tr>
<tr><td>STD.SUBS.OBJ/455F<br>print_inline · HGR counters 31..39 x 20..23</td><td><pre><br>Gold </pre></td><td><pre><br>소지금  </pre></td><td>7 / 9 / 5 / 9</td></tr>
<tr><td>STD.SUBS.OBJ/item-13<br>item · HGR caller $20-25</td><td><pre>Hands</pre></td><td><pre>맨손</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-14<br>item · HGR caller $20-25</td><td><pre>Dagger</pre></td><td><pre>단검</pre></td><td>7 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-15<br>item · HGR caller $20-25</td><td><pre>Mace</pre></td><td><pre>철퇴</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-16<br>item · HGR caller $20-25</td><td><pre>Axe</pre></td><td><pre>도끼</pre></td><td>4 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-17<br>item · HGR caller $20-25</td><td><pre>Bow</pre></td><td><pre>활</pre></td><td>4 / 2 / 1 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-18<br>item · HGR caller $20-25</td><td><pre>Sword</pre></td><td><pre>검</pre></td><td>6 / 2 / 1 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-19<br>item · HGR caller $20-25</td><td><pre>Great Sword</pre></td><td><pre>대검</pre></td><td>12 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-1A<br>item · HGR caller $20-25</td><td><pre>Light Sword</pre></td><td><pre>광선검</pre></td><td>12 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-1B<br>item · HGR caller $20-25</td><td><pre>Phaser</pre></td><td><pre>페이저</pre></td><td>7 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-1C<br>item · HGR caller $20-25</td><td><pre>Quick Sword</pre></td><td><pre>쾌검</pre></td><td>12 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-1D<br>item · HGR caller $20-25</td><td><pre>Skin</pre></td><td><pre>맨몸</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-1E<br>item · HGR caller $20-25</td><td><pre>Cloth</pre></td><td><pre>천옷</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-1F<br>item · HGR caller $20-25</td><td><pre>Leather</pre></td><td><pre>가죽 갑옷</pre></td><td>8 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-20<br>item · HGR caller $20-25</td><td><pre>Chain</pre></td><td><pre>사슬 갑옷</pre></td><td>6 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-21<br>item · HGR caller $20-25</td><td><pre>Plate</pre></td><td><pre>판금 갑옷</pre></td><td>6 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-22<br>item · HGR caller $20-25</td><td><pre>Reflect</pre></td><td><pre>반사복</pre></td><td>8 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-23<br>item · HGR caller $20-25</td><td><pre>Power</pre></td><td><pre>강화복</pre></td><td>6 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-24<br>item · HGR caller $20-25</td><td><pre>None</pre></td><td><pre>없음</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-25<br>item · HGR caller $20-25</td><td><pre>Light</pre></td><td><pre>빛</pre></td><td>6 / 2 / 1 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-26<br>item · HGR caller $20-25</td><td><pre>Down Ladder</pre></td><td><pre>내려갈 사다리</pre></td><td>12 / 13 / 7 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-27<br>item · HGR caller $20-25</td><td><pre>Up Ladder</pre></td><td><pre>올라갈 사다리</pre></td><td>10 / 13 / 7 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-28<br>item · HGR caller $20-25</td><td><pre>Passwall</pre></td><td><pre>벽 통과</pre></td><td>9 / 7 / 4 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-29<br>item · HGR caller $20-25</td><td><pre>Surface</pre></td><td><pre>지상 귀환</pre></td><td>8 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-2A<br>item · HGR caller $20-25</td><td><pre>Prayer</pre></td><td><pre>기도</pre></td><td>7 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-2B<br>item · HGR caller $20-25</td><td><pre>Magic Missile</pre></td><td><pre>마법 화살</pre></td><td>14 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-2C<br>item · HGR caller $20-25</td><td><pre>Blink</pre></td><td><pre>순간이동</pre></td><td>6 / 8 / 4 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-2D<br>item · HGR caller $20-25</td><td><pre>Kill</pre></td><td><pre>즉사</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-2E<br>item · HGR caller $20-25</td><td><pre>Ring</pre></td><td><pre>반지</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-2F<br>item · HGR caller $20-25</td><td><pre>Wand</pre></td><td><pre>마법봉</pre></td><td>5 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-30<br>item · HGR caller $20-25</td><td><pre>Staff</pre></td><td><pre>지팡이</pre></td><td>6 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-31<br>item · HGR caller $20-25</td><td><pre>Boot</pre></td><td><pre>장화</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-32<br>item · HGR caller $20-25</td><td><pre>Cloak</pre></td><td><pre>망토</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-33<br>item · HGR caller $20-25</td><td><pre>Helm</pre></td><td><pre>투구</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-34<br>item · HGR caller $20-25</td><td><pre>Gem</pre></td><td><pre>보석</pre></td><td>4 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-35<br>item · HGR caller $20-25</td><td><pre>Ankh</pre></td><td><pre>앙크</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-36<br>item · HGR caller $20-25</td><td><pre>Red Gem</pre></td><td><pre>붉은 보석</pre></td><td>8 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-37<br>item · HGR caller $20-25</td><td><pre>Skull Key</pre></td><td><pre>해골 열쇠</pre></td><td>10 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-38<br>item · HGR caller $20-25</td><td><pre>Green Gem</pre></td><td><pre>초록 보석</pre></td><td>10 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-39<br>item · HGR caller $20-25</td><td><pre>Brass Button</pre></td><td><pre>황동 단추</pre></td><td>13 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-3A<br>item · HGR caller $20-25</td><td><pre>Blue Tassle</pre></td><td><pre>푸른 술</pre></td><td>12 / 7 / 4 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-3B<br>item · HGR caller $20-25</td><td><pre>Strange Coin</pre></td><td><pre>기묘한 동전</pre></td><td>13 / 11 / 6 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-3C<br>item · HGR caller $20-25</td><td><pre>Green Idol</pre></td><td><pre>초록 우상</pre></td><td>11 / 9 / 5 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-3D<br>item · HGR caller $20-25</td><td><pre>Tri-Lithium</pre></td><td><pre>트리리튬</pre></td><td>12 / 8 / 4 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-3E<br>item · HGR caller $20-25</td><td><pre>Strength</pre></td><td><pre>힘</pre></td><td>9 / 2 / 1 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-3F<br>item · HGR caller $20-25</td><td><pre>Agility</pre></td><td><pre>민첩성</pre></td><td>8 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-40<br>item · HGR caller $20-25</td><td><pre>Stamina</pre></td><td><pre>지구력</pre></td><td>8 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-41<br>item · HGR caller $20-25</td><td><pre>Charisma</pre></td><td><pre>매력</pre></td><td>9 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-42<br>item · HGR caller $20-25</td><td><pre>Wisdom</pre></td><td><pre>지혜</pre></td><td>7 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-43<br>item · HGR caller $20-25</td><td><pre>Intelligence</pre></td><td><pre>지능</pre></td><td>13 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-44<br>item · HGR caller $20-25</td><td><pre>Human</pre></td><td><pre>인간</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-45<br>item · HGR caller $20-25</td><td><pre>Elf</pre></td><td><pre>엘프</pre></td><td>4 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-46<br>item · HGR caller $20-25</td><td><pre>Dwarf</pre></td><td><pre>드워프</pre></td><td>6 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-47<br>item · HGR caller $20-25</td><td><pre>Hobbit</pre></td><td><pre>호빗</pre></td><td>7 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-48<br>item · HGR caller $20-25</td><td><pre>Fighter</pre></td><td><pre>전사</pre></td><td>8 / 4 / 2 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-49<br>item · HGR caller $20-25</td><td><pre>Cleric</pre></td><td><pre>성직자</pre></td><td>7 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-4A<br>item · HGR caller $20-25</td><td><pre>Wizard</pre></td><td><pre>마법사</pre></td><td>7 / 6 / 3 / 30</td></tr>
<tr><td>STD.SUBS.OBJ/item-4B<br>item · HGR caller $20-25</td><td><pre>Thief</pre></td><td><pre>도적</pre></td><td>6 / 4 / 2 / 30</td></tr>
</table>

### BIOS.SUBS

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>BIOS.SUBS/9BF3<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>(Insert Player Disk)</pre></td><td><pre>(플레이어 디스크 삽입)</pre></td><td>21 / 22 / 13 / 30</td></tr>
<tr><td>BIOS.SUBS/9C31<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>(Insert Galactic Disk)</pre></td><td><pre>(은하 디스크 삽입)</pre></td><td>23 / 18 / 11 / 30</td></tr>
<tr><td>BIOS.SUBS/9DB8<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Ztats</pre></td><td><pre>상태</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>BIOS.SUBS/9E15<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>A Level </pre></td><td><pre>레벨 </pre></td><td>9 / 5 / 3 / 38</td></tr>
<tr><td>BIOS.SUBS/9E4B<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>↵<br>↵<br> WEAPON: </pre></td><td><pre>↵<br>↵<br> 무기: </pre></td><td>12 / 9 / 5 / 38</td></tr>
<tr><td>BIOS.SUBS/9E67<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>Torches-</pre></td><td><pre>횃불-</pre></td><td>9 / 5 / 3 / 38</td></tr>
<tr><td>BIOS.SUBS/9E79<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>↵<br> ARMOUR: </pre></td><td><pre>↵<br> 갑옷: </pre></td><td>11 / 8 / 5 / 38</td></tr>
<tr><td>BIOS.SUBS/9E94<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>Keys-</pre></td><td><pre>열쇠-</pre></td><td>6 / 5 / 3 / 38</td></tr>
<tr><td>BIOS.SUBS/9EA3<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>↵<br>  SPELL: </pre></td><td><pre>↵<br> 주문: </pre></td><td>11 / 8 / 5 / 38</td></tr>
<tr><td>BIOS.SUBS/9EBE<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>Tools-</pre></td><td><pre>도구-</pre></td><td>7 / 5 / 3 / 38</td></tr>
<tr><td>BIOS.SUBS/9ECE<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>↵<br>↵<br> Strength-     Agility-     Wisdom-↵<br> Charisma-     Stamina-     Intel.-</pre></td><td><pre>↵<br>↵<br>        힘-         민첩성-         지혜-↵<br>       매력-         지구력-         지능-</pre></td><td>74 / 86 / 35 / 38</td></tr>
<tr><td>BIOS.SUBS/9F3E<br>print_inline · HGR status 1..38 x 1..18</td><td><pre> Weapons: </pre></td><td><pre> 무기: </pre></td><td>11 / 7 / 5 / 38</td></tr>
<tr><td>BIOS.SUBS/9F54<br>print_inline · HGR status 1..38 x 1..18</td><td><pre> Armour: </pre></td><td><pre> 갑옷: </pre></td><td>10 / 7 / 5 / 38</td></tr>
<tr><td>BIOS.SUBS/9F8C<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>s-</pre></td><td><pre>-</pre></td><td>3 / 1 / 1 / 38</td></tr>
<tr><td>BIOS.SUBS/A007<br>print_inline · HGR status 1..38 x 1..18</td><td><pre> Items &amp; Spells </pre></td><td><pre>  소지품과 주문  </pre></td><td>17 / 17 / 11 / 38</td></tr>
<tr><td>BIOS.SUBS/A048<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>s-</pre></td><td><pre>-</pre></td><td>3 / 1 / 1 / 38</td></tr>
<tr><td>BIOS.SUBS/A07A<br>print_inline · HGR status 1..38 x 1..18</td><td><pre>s-</pre></td><td><pre>-</pre></td><td>3 / 1 / 1 / 38</td></tr>
</table>

### ULTIMA.II.OBJ

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>ULTIMA.II.OBJ/5025<br>print_inline · HGR 0..39 x 0..23</td><td><pre>No character on disk</pre></td><td><pre>디스크에 인물이 없다</pre></td><td>21 / 20 / 11 / 40</td></tr>
<tr><td>ULTIMA.II.OBJ/50B8<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Cmd: </pre></td><td><pre>명령: </pre></td><td>6 / 6 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/50E0<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Z</pre></td><td><pre>Z</pre></td><td>2 / 1 / 1 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5126<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Pass</pre></td><td><pre>대기</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5165<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Pass</pre></td><td><pre>대기</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5176<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>North</pre></td><td><pre>북쪽</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5196<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>South</pre></td><td><pre>남쪽</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/51B6<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>West</pre></td><td><pre>서쪽</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/51D5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>East</pre></td><td><pre>동쪽</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5204<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>--Invalid move!♪</pre></td><td><pre>--갈 수 없다!♪</pre></td><td>17 / 14 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5440<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> IS DEAD!↵<br></pre></td><td><pre> 사망!↵<br></pre></td><td>11 / 7 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5580<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Legs paralyzed!↵<br></pre></td><td><pre>다리가 마비됐다!↵<br></pre></td><td>17 / 17 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/55A9<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Saved by magical boots!↵<br></pre></td><td><pre>마법 장화 덕에 살았다!↵<br></pre></td><td>25 / 23 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/55CE<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Arms paralyzed!↵<br></pre></td><td><pre>팔이 마비됐다!↵<br></pre></td><td>17 / 15 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/55F7<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Saved by magical cloak!↵<br></pre></td><td><pre>마법 망토 덕에 살았다!↵<br></pre></td><td>25 / 23 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/561C<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>MAGIC MISSILE!↵<br></pre></td><td><pre>마법 화살!↵<br></pre></td><td>16 / 11 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5648<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>SLEEP SPELL!↵<br></pre></td><td><pre>수면 주문!↵<br></pre></td><td>14 / 11 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/566E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Saved by Idol!↵<br></pre></td><td><pre>우상 덕에 살았다!↵<br></pre></td><td>16 / 18 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/568A<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Minax cries: DIE FOOL!↵<br></pre></td><td><pre>미낙스의 외침: 죽어라, 바보야!↵<br></pre></td><td>24 / 31 / 18 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/56E5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A thief stole something!↵<br></pre></td><td><pre>도적이 뭔가 훔쳐 갔다!↵<br></pre></td><td>26 / 23 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/58BC<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>IT&#x27;S DARK!↵<br></pre></td><td><pre>깜깜하다!↵<br></pre></td><td>12 / 10 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/58D2<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Torch burned out!♪↵<br></pre></td><td><pre>횃불이 다 탔다!♪↵<br></pre></td><td>20 / 17 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/59C5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Your torch is blown out!♪↵<br></pre></td><td><pre>바람에 횃불이 꺼졌다!♪↵<br></pre></td><td>27 / 23 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/59EA<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A gremlin stole some food!♪↵<br></pre></td><td><pre>그렘린이 식량을 훔쳐 갔다!♪↵<br></pre></td><td>29 / 28 / 15 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5A1D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>You feel a strong magic!♪↵<br></pre></td><td><pre>강한 마력이 느껴진다!♪↵<br></pre></td><td>27 / 23 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5B6C<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Welcome to the Pub!↵<br>1-Buy, 2-Tip --- </pre></td><td><pre>주점에 잘 오셨소!↵<br>1-술 사기, 2-팁 주기 --- </pre></td><td>38 / 43 / 19 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5BAE<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Here, have a strong one!↵<br></pre></td><td><pre>자, 독한 걸로 한잔하시오!↵<br></pre></td><td>26 / 26 / 15 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5BD5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Tip how much? </pre></td><td><pre>팁을 얼마나 주겠소? </pre></td><td>15 / 20 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5C06<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>The barkeep says:↵<br></pre></td><td><pre>주점 주인이 말한다:↵<br></pre></td><td>19 / 20 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5D0E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>The food here costs </pre></td><td><pre>식량 100개의 값은 </pre></td><td>21 / 18 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5D32<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>per 100. Want one? </pre></td><td><pre>↵<br>금이오. 사겠소? (Y/N) </pre></td><td>21 / 23 / 16 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5D56<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>NO</pre></td><td><pre>아니요</pre></td><td>3 / 6 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5D5F<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>YES,↵<br>No onions and to go please!↵<br></pre></td><td><pre>예,↵<br>양파 빼고 포장해 주시오!↵<br></pre></td><td>34 / 29 / 14 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5D92<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Thank you, come again!</pre></td><td><pre>고맙소, 또 오시오!</pre></td><td>23 / 18 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5DB9<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> you are not a Cleric!</pre></td><td><pre>, 그대는 성직자가 아니오!</pre></td><td>23 / 25 / 15 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5DD6<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Welcome </pre></td><td><pre>어서 오시오, </pre></td><td>9 / 13 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5DE9<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Brother </pre></td><td><pre>형제 </pre></td><td>9 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5DF8<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Sister </pre></td><td><pre>자매 </pre></td><td>8 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5E06<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>1-Light, 2-L.D., 3-L.U.,↵<br>4-Pass 5-Surface, 6-Prayer.↵<br>Thy interest? </pre></td><td><pre>↵<br>1-빛, 2-하행 사다리, 3-상행 사다리↵<br>4-벽 통과, 5-지상 귀환, 6-기도↵<br>무엇을 찾으시오? </pre></td><td>69 / 84 / 23 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5E5A<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Follow the Light, friend!</pre></td><td><pre>빛을 따르시오, 벗이여!</pre></td><td>26 / 22 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5E7C<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Five </pre></td><td><pre>주문 </pre></td><td>6 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5E8D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>s for </pre></td><td><pre> 5개에 </pre></td><td>7 / 7 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5EA3<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Yes, friend? </pre></td><td><pre>↵<br>사겠소, 벗이여? (Y/N) </pre></td><td>15 / 23 / 16 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5EC1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>NO↵<br>I&#x27;m sorry. Good day!</pre></td><td><pre>아니요↵<br>미안하오. 잘 가시오!</pre></td><td>24 / 27 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5EDF<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Yes,↵<br>I will take 5!</pre></td><td><pre>예,↵<br>5개 사겠소!</pre></td><td>20 / 15 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5F13<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>, you are not a wizard!</pre></td><td><pre>, 그대는 마법사가 아니오!</pre></td><td>24 / 25 / 15 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5F31<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> muserref oldum!↵<br>1-Light, 2-L.D., 3-L.U.,↵<br>4-M.M., 5-Blink, 6-Kill,↵<br>Bir iki uc...? </pre></td><td><pre>, 만나서 반갑소!↵<br>1-빛, 2-하행 사다리, 3-상행 사다리↵<br>4-마법 화살, 5-순간이동, 6-즉사↵<br>하나 둘 셋...? </pre></td><td>83 / 99 / 23 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5F93<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Ugurla olsun!</pre></td><td><pre>↵<br>행운을 비오!</pre></td><td>15 / 13 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5FB1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Five </pre></td><td><pre>주문 </pre></td><td>6 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5FC2<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>s for </pre></td><td><pre> 5개에 </pre></td><td>7 / 7 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5FD8<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Lutfen evet? </pre></td><td><pre>↵<br>사 주시겠소? (Y/N) </pre></td><td>15 / 20 / 14 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/5FF6<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>NO!</pre></td><td><pre>아니요!</pre></td><td>4 / 7 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6000<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>YES↵<br></pre></td><td><pre>예↵<br></pre></td><td>5 / 3 / 1 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6018<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Gule gule!</pre></td><td><pre>안녕히 가시오!</pre></td><td>11 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6029<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Time and travel made me wise,↵<br>Precious gold, a clue it buys!How much will you pay *100?</pre></td><td><pre>오랜 여정에 지혜를 얻었지.↵<br>금으로 단서를 사시오! 얼마요(*100)? </pre></td><td>88 / 63 / 24 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6269<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>      Ye Armour Shoppe:↵<br>1-Cloth, 2-Leather, 3-Chain,↵<br>4-Plate, 5-Reflect, 6-Power,↵<br>Your interest? </pre></td><td><pre>       갑옷 가게↵<br>1-천옷, 2-가죽, 3-사슬↵<br>4-판금, 5-반사복, 6-강화복↵<br>어느 걸 보시겠소? </pre></td><td>98 / 85 / 18 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/62DA<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Thanks for coming by...</pre></td><td><pre>들러 줘서 고맙소...</pre></td><td>24 / 19 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/62FA<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Ah! Yes! </pre></td><td><pre>아! 좋소! </pre></td><td>10 / 10 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/630F<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>For you, only </pre></td><td><pre>↵<br>그대에겐 단돈 </pre></td><td>16 / 15 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/632F<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>!↵<br>How &#x27;bout it? </pre></td><td><pre>! ↵<br>어떻소? (Y/N) </pre></td><td>17 / 17 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/635B<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Oh, well.</pre></td><td><pre>뭐, 할 수 없지.</pre></td><td>10 / 15 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/636E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>SOLD!</pre></td><td><pre>팔렸소!</pre></td><td>6 / 7 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6387<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>   Ye Weapons Shoppe:↵<br>1-Da, 2-Ma, 3-Ax, 4-Bo,↵<br>5-Sw, 6-Gr, 7-Li, 8-Ph.↵<br>Your interest? </pre></td><td><pre>       무기 가게↵<br>1-단검, 2-철퇴, 3-도끼, 4-활↵<br>5-검, 6-대검, 7-광선검, 8-페이저↵<br>어느 걸 보시겠소? </pre></td><td>86 / 97 / 23 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/63EC<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Thanks for coming by...</pre></td><td><pre>들러 줘서 고맙소...</pre></td><td>24 / 19 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/640C<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Ah, yes! A</pre></td><td><pre>아, 좋소!</pre></td><td>11 / 9 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6432<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>For you, only </pre></td><td><pre>↵<br>그대에겐 단돈 </pre></td><td>16 / 15 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6451<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>!↵<br>How &#x27;bout it? </pre></td><td><pre>! ↵<br>어떻소? (Y/N) </pre></td><td>17 / 17 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/647D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Oh, well.</pre></td><td><pre>뭐, 할 수 없지.</pre></td><td>10 / 15 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6490<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>SOLD!</pre></td><td><pre>팔렸소!</pre></td><td>6 / 7 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/64A9<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Welcome, to the Transport↵<br>Shoppe! I sell you horse </pre></td><td><pre>탈것 가게에 잘 오셨소!↵<br>말 한 필에 </pre></td><td>52 / 34 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/64EC<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>gold, deal, ok? --- </pre></td><td><pre>↵<br>금이오. 사겠소? (Y/N) </pre></td><td>22 / 23 / 16 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/651E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>O.K. bye then...</pre></td><td><pre>↵<br>알겠소. 잘 가시오...</pre></td><td>18 / 21 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6539<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Ride swiftly!</pre></td><td><pre>↵<br>힘차게 달리시오!</pre></td><td>15 / 17 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/65A1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>YOU DON&#x27;T HAVE THAT MUCH!♪</pre></td><td><pre>그만큼 가진 게 없다!♪</pre></td><td>27 / 21 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6714<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>♪-Illegal command!</pre></td><td><pre>♪-잘못된 명령!</pre></td><td>19 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/67F9<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>♪Pass</pre></td><td><pre>♪대기</pre></td><td>6 / 5 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/681B<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>North</pre></td><td><pre>북쪽</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6827<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>South</pre></td><td><pre>남쪽</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6833<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>East</pre></td><td><pre>동쪽</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/683E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>West</pre></td><td><pre>서쪽</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6A42<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Ring protects from field!</pre></td><td><pre>↵<br>반지가 역장을 막았다!</pre></td><td>27 / 22 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6A66<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>FIELD CAUSES 1000 DAMAGE!</pre></td><td><pre>↵<br>역장에 1000 피해를 입었다!</pre></td><td>27 / 27 / 17 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6AA6<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>--Paralyzed!↵<br></pre></td><td><pre>--마비됐다!↵<br></pre></td><td>14 / 12 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6CB5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Cmd: </pre></td><td><pre>명령: </pre></td><td>6 / 6 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6CC2<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Z</pre></td><td><pre>Z</pre></td><td>2 / 1 / 1 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6CD5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Cmd: </pre></td><td><pre>명령: </pre></td><td>6 / 6 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6CF9<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Pass</pre></td><td><pre>대기</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6D2D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Advance</pre></td><td><pre>전진</pre></td><td>8 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6D3E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>-Blocked!♪</pre></td><td><pre>-막혔다!♪</pre></td><td>11 / 9 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6D78<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>ARGH! A TRAP!↵<br></pre></td><td><pre>↵<br>으악! 함정이다!↵<br></pre></td><td>16 / 17 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6DB4<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Escaped! By use of Tools!</pre></td><td><pre>도구로 빠져나왔다!</pre></td><td>26 / 18 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6DDF<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Turn left</pre></td><td><pre>왼쪽으로 돌기</pre></td><td>10 / 13 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6E05<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Turn right</pre></td><td><pre>오른쪽으로 돌기</pre></td><td>11 / 15 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6E2C<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Retreat</pre></td><td><pre>후퇴</pre></td><td>8 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6E3D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>-Blocked!♪</pre></td><td><pre>-막혔다!♪</pre></td><td>11 / 9 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6E63<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Pass</pre></td><td><pre>대기</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6F6E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Attack--</pre></td><td><pre>공격--</pre></td><td>9 / 6 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6F88<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>PARALYZED!♪</pre></td><td><pre>마비됐다!♪</pre></td><td>12 / 10 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/6FBE<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>--HIT!!!</pre></td><td><pre>--명중!!!</pre></td><td>9 / 9 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/702F<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>SHE&#x27;S GONE!!!</pre></td><td><pre>↵<br>그녀가 사라졌다!!!</pre></td><td>15 / 19 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7111<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Killed--Gold+</pre></td><td><pre>↵<br>처치--소지금+</pre></td><td>15 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7148<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>--Exp.+</pre></td><td><pre>--경험치+</pre></td><td>8 / 9 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7178<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>--Miss</pre></td><td><pre>--빗나갔다</pre></td><td>7 / 10 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/71D3<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>HIT!</pre></td><td><pre>명중!</pre></td><td>5 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7221<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Killed--Gold+</pre></td><td><pre>↵<br>처치--소지금+</pre></td><td>15 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7258<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>--Exp.+</pre></td><td><pre>--경험치+</pre></td><td>8 / 9 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7283<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Miss</pre></td><td><pre>빗나갔다</pre></td><td>5 / 8 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/728E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Board</pre></td><td><pre>탑승</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/729E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>♪Think again, </pre></td><td><pre>↵<br>♪다시 생각하라, </pre></td><td>16 / 17 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/72DA<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> what?♪</pre></td><td><pre> 무엇에?♪</pre></td><td>8 / 9 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/72F1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> Horse</pre></td><td><pre> 말</pre></td><td>7 / 3 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/730D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> Ship↵<br>THE CREW OF THIS SHIP↵<br>WILL NOT LET YOU BOARD!♪</pre></td><td><pre> 배↵<br>선원들이 그대를↵<br>태워 주지 않는다!♪</pre></td><td>53 / 38 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7348<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> Frigate</pre></td><td><pre> 호위함</pre></td><td>9 / 7 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7365<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> Plane↵<br>Strange you can&#x27;t get in!♪</pre></td><td><pre> 비행기↵<br>이상하게도 탈 수 없다!♪</pre></td><td>34 / 31 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/738D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> Plane</pre></td><td><pre> 비행기</pre></td><td>7 / 7 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/73A4<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> Rocket</pre></td><td><pre> 로켓</pre></td><td>8 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/73B4<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A metallic voice commands:↵<br>YOU MUST HAVE AN ANKH!♪</pre></td><td><pre>! 금속성 목소리의 명령:↵<br>앙크가 있어야 한다!♪</pre></td><td>51 / 44 / 14 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/73FA<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Cast-</pre></td><td><pre>주문-</pre></td><td>6 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7415<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Need wand or staff!</pre></td><td><pre>↵<br>마법봉이나 지팡이가 필요하다!</pre></td><td>21 / 30 / 16 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7441<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>No spell!</pre></td><td><pre>↵<br>주문이 없다!</pre></td><td>11 / 13 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/746D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>-Failed!</pre></td><td><pre>-실패!</pre></td><td>9 / 6 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/74CA<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>-Failed!</pre></td><td><pre>-실패!</pre></td><td>9 / 6 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/75A8<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Descend</pre></td><td><pre>내려가기</pre></td><td>8 / 8 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/75BE<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> what?♪</pre></td><td><pre> 어디로?♪</pre></td><td>8 / 9 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/75E1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Enter</pre></td><td><pre>진입</pre></td><td>6 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/75EF<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> what?</pre></td><td><pre> 어디로?</pre></td><td>7 / 8 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7602<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>-Only on foot!♪</pre></td><td><pre>-걸어야 한다!♪</pre></td><td>16 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7646<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> what?</pre></td><td><pre> 어디로?</pre></td><td>7 / 8 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7653<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> village</pre></td><td><pre> 마을</pre></td><td>9 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7686<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> town</pre></td><td><pre> 도시</pre></td><td>6 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/76B6<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> tower</pre></td><td><pre> 탑</pre></td><td>7 / 3 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/76F5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> castle</pre></td><td><pre> 성</pre></td><td>8 / 3 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7727<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> dungeon</pre></td><td><pre> 던전</pre></td><td>9 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7766<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>-The sign reads:↵<br></pre></td><td><pre>-표지판 문구:↵<br></pre></td><td>18 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7789<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>ANOS: 2112 A.D.</pre></td><td><pre>연대: 서기 2112년</pre></td><td>16 / 17 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/779F<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>ANOS: LEGENDS!</pre></td><td><pre>연대: 전설의 시대!</pre></td><td>15 / 18 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/77B4<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>ANOS: 9,000,000 B.C.</pre></td><td><pre>연대: 기원전 9,000,000년</pre></td><td>21 / 24 / 18 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/77CF<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>ANOS: 1423 B.C.</pre></td><td><pre>연대: 기원전 1423년</pre></td><td>16 / 19 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/77E5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>ANOS: 1990 A.D.</pre></td><td><pre>연대: 서기 1990년</pre></td><td>16 / 17 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/77FB<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Fire</pre></td><td><pre>발사</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7809<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> what?♪</pre></td><td><pre> 무엇을?♪</pre></td><td>8 / 9 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7817<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> direct-</pre></td><td><pre> 방향-</pre></td><td>9 / 6 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7869<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Get</pre></td><td><pre>줍기</pre></td><td>4 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7884<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> what?</pre></td><td><pre> 무엇을?</pre></td><td>7 / 8 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7891<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> weapon</pre></td><td><pre> 무기</pre></td><td>8 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/78B5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> - Empty!</pre></td><td><pre> - 비었다!</pre></td><td>10 / 10 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/78C5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> armour</pre></td><td><pre> 갑옷</pre></td><td>8 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/78EF<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> what?</pre></td><td><pre> 무엇을?</pre></td><td>7 / 8 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/78FC<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> chest!↵<br>It contains</pre></td><td><pre> 상자!↵<br>내용물:</pre></td><td>20 / 14 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7931<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> gold!</pre></td><td><pre> 금!</pre></td><td>7 / 4 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7968<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> a</pre></td><td><pre> 한 자루,</pre></td><td>3 / 9 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7971<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> tri-lithium!</pre></td><td><pre> 트리리튬!</pre></td><td>14 / 10 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7990<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Hyper WHAT?</pre></td><td><pre>초공간 뭐라고?</pre></td><td>12 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/79A2<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Ignite torch</pre></td><td><pre>횃불 켜기</pre></td><td>13 / 9 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/79C1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>None owned!♪</pre></td><td><pre>↵<br>가진 게 없다!♪</pre></td><td>14 / 15 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/79E7<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Jump...WHEE...</pre></td><td><pre>점프...야호...</pre></td><td>15 / 14 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/79FC<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Klimb</pre></td><td><pre>올라가기</pre></td><td>6 / 8 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7A10<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> what?</pre></td><td><pre> 어디로?</pre></td><td>7 / 8 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7A31<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>to Level </pre></td><td><pre>↵<br>층: </pre></td><td>11 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7AB1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Launch what?</pre></td><td><pre>무엇을 발진시킬까?</pre></td><td>13 / 18 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7AC4<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Launch rocket!</pre></td><td><pre>로켓 발진!</pre></td><td>15 / 10 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7ADB<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>A metallic voice says:↵<br>SHIP INCAPABLE OF LAUNCH!</pre></td><td><pre>↵<br>금속성 목소리:↵<br>이 우주선은 발진할 수 없다!</pre></td><td>50 / 43 / 16 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7B13<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>PREPARE FOR LAUNCH!↵<br></pre></td><td><pre>↵<br>발진 준비!↵<br></pre></td><td>22 / 12 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7B7D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>(Press any key)</pre></td><td><pre>(아무 키나 누르시오)</pre></td><td>16 / 20 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7BEB<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Launch plane!</pre></td><td><pre>비행기 이륙!</pre></td><td>14 / 12 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7C01<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Funny, this plane is↵<br>missing a brass button!♪</pre></td><td><pre>↵<br>이상하다. 이 비행기엔↵<br>황동 단추가 없다!♪</pre></td><td>47 / 41 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7C3E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Cmd: </pre></td><td><pre>↵<br>명령: </pre></td><td>7 / 7 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7CA7<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>North↵<br>Cmd: </pre></td><td><pre>북쪽↵<br>명령: </pre></td><td>12 / 11 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7CC1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>South↵<br>Cmd: </pre></td><td><pre>남쪽↵<br>명령: </pre></td><td>12 / 11 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7CDB<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>East↵<br>Cmd: </pre></td><td><pre>동쪽↵<br>명령: </pre></td><td>11 / 11 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7CF4<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>West↵<br>Cmd: </pre></td><td><pre>서쪽↵<br>명령: </pre></td><td>11 / 11 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7D14<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Land plane.</pre></td><td><pre>비행기 착륙.</pre></td><td>12 / 12 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7D26<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Land--NOT HERE!!!!!!↵<br>Cmd: </pre></td><td><pre>착륙--여기는 안 된다!↵<br>명령: </pre></td><td>27 / 28 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7D47<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Magic spell ready #</pre></td><td><pre>준비할 주문 번호 </pre></td><td>20 / 17 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7D64<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Spell ready =&gt; </pre></td><td><pre>주문 준비 =&gt; </pre></td><td>16 / 13 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7D83<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Negate time</pre></td><td><pre>시간 정지</pre></td><td>12 / 9 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7D97<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> How?↵<br>You&#x27;re not Einstein</pre></td><td><pre> 어떻게?↵<br>그대가 아인슈타인도 아닌데</pre></td><td>26 / 35 / 14 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7DC2<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>You rub a coin....</pre></td><td><pre>↵<br>동전을 문지른다....</pre></td><td>20 / 20 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7DE0<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Offer gold direct-</pre></td><td><pre>금 바칠 방향-</pre></td><td>19 / 13 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7E07<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Offer to whom?</pre></td><td><pre>누구에게 바칠까?</pre></td><td>15 / 16 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7E1C<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>How much (*100) ? </pre></td><td><pre>얼마나 (*100)? </pre></td><td>19 / 15 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7E56<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Thank you very much!</pre></td><td><pre>정말 고맙소!</pre></td><td>21 / 12 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7E8B<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>ENILNO IS YOURS!</pre></td><td><pre>에닐노(ENILNO)는 그대 것이오!</pre></td><td>17 / 29 / 20 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7EB2<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Earn the Ring!</pre></td><td><pre>반지를 받을 자격을 얻어 오시오!</pre></td><td>15 / 31 / 18 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7EC7<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>THE RING IS YOURS!</pre></td><td><pre>반지는 그대 것이오!</pre></td><td>19 / 19 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7EF7<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>HERE TAKE THIS!</pre></td><td><pre>자, 받으시오!</pre></td><td>16 / 13 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7F2F<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>ALAKAZAM!</pre></td><td><pre>알라카잠!</pre></td><td>10 / 9 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7F3F<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Pass</pre></td><td><pre>대기</pre></td><td>5 / 4 / 2 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7F4A<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Quit or save game.</pre></td><td><pre>종료 또는 저장.</pre></td><td>19 / 15 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7F65<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Only outdoors!♪</pre></td><td><pre>↵<br>야외에서만 가능하다!♪</pre></td><td>17 / 22 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7F81<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Only on Earth!♪</pre></td><td><pre>↵<br>지구에서만 가능하다!♪</pre></td><td>17 / 22 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7F9E<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>Only on foot!♪</pre></td><td><pre>↵<br>걸을 때만 가능하다!♪</pre></td><td>16 / 21 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7FB4<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>One moment please!</pre></td><td><pre>↵<br>잠시 기다리시오!</pre></td><td>20 / 17 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/7FD1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Ready weapon:↵<br>1-Da, 2-Ma, 3-Ax, 4-Bo,↵<br>5-Sw, 6-Gr, 7-Li, 8-Ph,↵<br>9-Qu. Which? </pre></td><td><pre>무기 선택:↵<br>1-단검, 2-철퇴, 3-도끼, 4-활↵<br>5-검, 6-대검, 7-광선검, 8-페이저↵<br>9-쾌검. 어느 것? </pre></td><td>76 / 90 / 23 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8036<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> not owned!♪</pre></td><td><pre> 없음!♪</pre></td><td>13 / 7 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8053<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> &lt;-Thou art not ↵<br>agile enough to wield!</pre></td><td><pre> &lt;-이 무기를 쓰기엔↵<br>민첩성이 부족하다!</pre></td><td>40 / 38 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8081<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> ready.</pre></td><td><pre> 준비 완료.</pre></td><td>8 / 11 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8094<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Steal direct-</pre></td><td><pre>훔칠 방향-</pre></td><td>14 / 10 / 6 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/80DC<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>No luck!</pre></td><td><pre>운이 없었다!</pre></td><td>9 / 12 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8133<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>STEAL FOOD!</pre></td><td><pre>식량을 훔쳤다!</pre></td><td>12 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8150<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>STEAL ARMOUR!</pre></td><td><pre>갑옷을 훔쳤다!</pre></td><td>14 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8176<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>STEAL WEAPONS!</pre></td><td><pre>무기를 훔쳤다!</pre></td><td>15 / 14 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/819D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Transact-</pre></td><td><pre>거래-</pre></td><td>10 / 5 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/81E1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Funny, no response!</pre></td><td><pre>이상하다. 대답이 없다!</pre></td><td>20 / 22 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8216<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A guard orders:↵<br>Pay your taxes!</pre></td><td><pre>경비병의 명령:↵<br>세금을 내라!</pre></td><td>32 / 27 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8240<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A jester sings:↵<br>HO HO HO!</pre></td><td><pre>광대의 노래:↵<br>호 호 호!</pre></td><td>26 / 22 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8270<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A merchant inquires:↵<br>Will you buy my apples?</pre></td><td><pre>상인이 묻는다:↵<br>사과 좀 사시겠소?</pre></td><td>45 / 32 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/82A3<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Richard Garriott moans:↵<br>John Miles is FIRED!</pre></td><td><pre>리처드 개리엇이 신음한다:↵<br>존 마일스는 해고야!</pre></td><td>45 / 45 / 14 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/82DA<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A fighter says:↵<br>UGH! ME TOUGH!</pre></td><td><pre>전사가 말한다:↵<br>으악! 나 세다!</pre></td><td>31 / 29 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8303<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A cleric says:↵<br>Believe!</pre></td><td><pre>성직자가 말한다:↵<br>믿으시오!</pre></td><td>24 / 26 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8325<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A wizard says:↵<br>Hex-e-poo-hex-on-you!</pre></td><td><pre>마법사가 말한다:↵<br>저주야 저주야 네게 붙어라!</pre></td><td>37 / 43 / 15 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8354<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>A thief says:↵<br>Psst, wanna buy a watch?</pre></td><td><pre>도적이 속삭인다:↵<br>이봐, 시계 하나 살래?</pre></td><td>39 / 38 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/83B6<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Welcome, my child </pre></td><td><pre>어서 오게, 내 아이야 </pre></td><td>19 / 21 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/83CF<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>First my 50 GP tribute!↵<br></pre></td><td><pre>↵<br>먼저 조공 50금을 바치게!↵<br></pre></td><td>26 / 26 / 15 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/83F7<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>And for it I raise thee </pre></td><td><pre>그 보답으로 생명력 +</pre></td><td>25 / 20 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8440<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Unlock direction-</pre></td><td><pre>잠금 해제 방향-</pre></td><td>18 / 15 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/845C<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>No door there!♪</pre></td><td><pre>↵<br>거기엔 문이 없다!♪</pre></td><td>17 / 19 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/848A<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>No keys that fit!♪</pre></td><td><pre>↵<br>맞는 열쇠가 없다!♪</pre></td><td>20 / 19 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/84C1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>View what?</pre></td><td><pre>무엇을 볼까?</pre></td><td>11 / 12 / 7 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/84D2<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>View↵<br>With magical helm!</pre></td><td><pre>주변 보기↵<br>마법 투구를 쓴다!</pre></td><td>24 / 27 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8532<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Wear armour:↵<br>1-Cloth, 2-Leather, 3-Chain,↵<br>4-Plate, 5-Reflect, 6-Power,↵<br>Which? </pre></td><td><pre>갑옷 선택:↵<br>1-천옷, 2-가죽, 3-사슬↵<br>4-판금, 5-반사복, 6-강화복↵<br>어느 것? </pre></td><td>79 / 70 / 18 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/85A2<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> Not owned!</pre></td><td><pre> 없음!</pre></td><td>12 / 6 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/85BE<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> &lt;-Thou art not↵<br>strong enough to wear!</pre></td><td><pre> &lt;-이 갑옷을 입기엔↵<br>힘이 부족하다!</pre></td><td>39 / 34 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/85EB<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> worn.</pre></td><td><pre> 착용.</pre></td><td>7 / 6 / 4 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/85FD<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>X-it</pre></td><td><pre>내리기</pre></td><td>5 / 6 / 3 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/860B<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> what?♪</pre></td><td><pre> 어디서?♪</pre></td><td>8 / 9 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8634<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>-Not here!♪</pre></td><td><pre>-여기는 안 된다!♪</pre></td><td>12 / 17 / 10 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/8659<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Yell what?↵<br></pre></td><td><pre>뭐라고 외칠까?↵<br></pre></td><td>12 / 15 / 8 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-1<br>pub · HGR log 0..29 x 20..23</td><td><pre>Caugh...</pre></td><td><pre>콜록...</pre></td><td>9 / 7 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-2<br>pub · HGR log 0..29 x 20..23</td><td><pre>Isn&#x27;t this a great game?</pre></td><td><pre>참 멋진 게임 아니오?</pre></td><td>25 / 20 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-3<br>pub · HGR log 0..29 x 20..23</td><td><pre>Hhmmmm...</pre></td><td><pre>흐음...</pre></td><td>10 / 7 / 5 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-4<br>pub · HGR log 0..29 x 20..23</td><td><pre>Some fighters wear magic helms!</pre></td><td><pre>마법 투구를 쓴 전사도 있소!</pre></td><td>32 / 27 / 16 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-5<br>pub · HGR log 0..29 x 20..23</td><td><pre>Aviators use skull keys!</pre></td><td><pre>비행사는 해골 열쇠를 쓰오!</pre></td><td>25 / 26 / 15 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-6<br>pub · HGR log 0..29 x 20..23</td><td><pre>Saylors wear blue tassles!</pre></td><td><pre>뱃사람은 푸른 술을 달고 다니오!</pre></td><td>27 / 31 / 18 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-7<br>pub · HGR log 0..29 x 20..23</td><td><pre>Mages carry wands or staffs!</pre></td><td><pre>마법사는 마법봉이나 지팡이를 지녔소!</pre></td><td>29 / 36 / 20 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-8<br>pub · HGR log 0..29 x 20..23</td><td><pre>Guards carry keys!</pre></td><td><pre>경비병은 열쇠를 갖고 있소!</pre></td><td>19 / 26 / 15 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-9<br>pub · HGR log 0..29 x 20..23</td><td><pre>Ankhs open space!</pre></td><td><pre>앙크가 우주를 열어 주오!</pre></td><td>18 / 24 / 14 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/pub-10<br>pub · HGR log 0..29 x 20..23</td><td><pre>Planes need brass buttons!</pre></td><td><pre>비행기엔 황동 단추가 필요하오!</pre></td><td>27 / 30 / 17 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-1<br>clue · HGR log 0..29 x 20..23</td><td><pre>Ask me no questions,↵<br>I&#x27;ll tell you no lies.</pre></td><td><pre>묻지 않으면↵<br>거짓도 말하지 않지.</pre></td><td>44 / 31 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-2<br>clue · HGR log 0..29 x 20..23</td><td><pre>The queen is the king↵<br>and the king is a spy.</pre></td><td><pre>왕비가 곧 왕이고↵<br>왕은 첩자라네.</pre></td><td>45 / 31 / 9 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-3<br>clue · HGR log 0..29 x 20..23</td><td><pre>The evil men do↵<br>is a horrible thing...</pre></td><td><pre>인간이 저지르는 악은↵<br>참으로 끔찍하지...</pre></td><td>39 / 39 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-4<br>clue · HGR log 0..29 x 20..23</td><td><pre>But dispelling means↵<br>that you must have the Ring.</pre></td><td><pre>허나 그걸 풀려면↵<br>반드시 반지가 있어야 해.</pre></td><td>50 / 41 / 14 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-5<br>clue · HGR log 0..29 x 20..23</td><td><pre>Just where it is,↵<br>I cannot say...</pre></td><td><pre>반지가 어디 있는지는↵<br>말해 줄 수 없네만...</pre></td><td>34 / 41 / 13 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-6<br>clue · HGR log 0..29 x 20..23</td><td><pre>But I&#x27;ll tell you right now,↵<br>there is no other way.</pre></td><td><pre>지금 이 말만은 해 주지.↵<br>다른 길은 없다네.</pre></td><td>52 / 41 / 14 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-7<br>clue · HGR log 0..29 x 20..23</td><td><pre>Now I hear in a town↵<br>where the water runs free...</pre></td><td><pre>듣자 하니 물이↵<br>자유로이 흐르는 도시에...</pre></td><td>50 / 40 / 15 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-8<br>clue · HGR log 0..29 x 20..23</td><td><pre>There is an old man↵<br>living under a tree.</pre></td><td><pre>나무 아래 사는↵<br>노인이 하나 있다네.</pre></td><td>41 / 34 / 11 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-9<br>clue · HGR log 0..29 x 20..23</td><td><pre>He has not a name,↵<br>but he does have a clue...</pre></td><td><pre>이름은 없지만↵<br>단서는 갖고 있지...</pre></td><td>46 / 33 / 12 / 30</td></tr>
<tr><td>ULTIMA.II.OBJ/clue-10<br>clue · HGR log 0..29 x 20..23</td><td><pre>Mayhaps if you find him,↵<br>he&#x27;ll tell it to you!</pre></td><td><pre>그를 찾아낸다면↵<br>알려 줄지도 모르지!</pre></td><td>47 / 35 / 11 / 30</td></tr>
</table>

### PLY/STARS.OBJ

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/STARS.OBJ/893E<br>print_inline · HGR counters 31..39 x 20..23</td><td><pre>Fuel=</pre></td><td><pre>연료=  </pre></td><td>6 / 7 / 5 / 9</td></tr>
<tr><td>PLY/STARS.OBJ/894E<br>print_inline · HGR counters 31..39 x 20..23</td><td><pre>Xeno=</pre></td><td><pre>제노=  </pre></td><td>6 / 7 / 5 / 9</td></tr>
<tr><td>PLY/STARS.OBJ/895E<br>print_inline · HGR counters 31..39 x 20..23</td><td><pre>Yako=</pre></td><td><pre>야코=  </pre></td><td>6 / 7 / 5 / 9</td></tr>
<tr><td>PLY/STARS.OBJ/896E<br>print_inline · HGR counters 31..39 x 20..23</td><td><pre>Zabo=</pre></td><td><pre>자보=  </pre></td><td>6 / 7 / 5 / 9</td></tr>
<tr><td>PLY/STARS.OBJ/898B<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>YOU HAVE EXPLODED!↵<br>↵<br></pre></td><td><pre>↵<br>폭발했다!↵<br>↵<br></pre></td><td>22 / 12 / 5 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/89AA<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Cmd: </pre></td><td><pre>명령: </pre></td><td>6 / 6 / 4 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/89F8<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Left↵<br></pre></td><td><pre>왼쪽↵<br></pre></td><td>6 / 5 / 2 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8A11<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Right↵<br></pre></td><td><pre>오른쪽↵<br></pre></td><td>7 / 7 / 3 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8A2B<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Climb↵<br></pre></td><td><pre>상승↵<br></pre></td><td>7 / 5 / 2 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8A45<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Dive↵<br></pre></td><td><pre>급강하↵<br></pre></td><td>6 / 7 / 3 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8C94<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>HYPERWARP ENGAGED!↵<br></pre></td><td><pre>초공간 도약 개시!↵<br></pre></td><td>20 / 18 / 10 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8CF1<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Ship off course!↵<br></pre></td><td><pre>항로를 벗어났다!↵<br></pre></td><td>18 / 17 / 9 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8D27<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>NO FUEL!♪↵<br></pre></td><td><pre>연료가 없다!♪↵<br></pre></td><td>11 / 14 / 7 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8D4D<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Hyperwarp to:↵<br>Xeno=</pre></td><td><pre>초공간 도약 목적지:↵<br>제노=</pre></td><td>20 / 25 / 11 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8D6A<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> Yako=</pre></td><td><pre> 야코=</pre></td><td>7 / 6 / 4 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8D7A<br>print_inline · HGR log 0..29 x 20..23</td><td><pre> Zabo=</pre></td><td><pre> 자보=</pre></td><td>7 / 6 / 4 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8D8A<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>PREPARE FOR HYPERWARP!↵<br></pre></td><td><pre>↵<br>초공간 도약 준비!↵<br></pre></td><td>25 / 19 / 10 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8E6B<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>↵<br>YOU HIT THE SUN!↵<br></pre></td><td><pre>↵<br>↵<br>태양에 충돌했다!↵<br></pre></td><td>20 / 19 / 9 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8EA5<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>You are in deep space.↵<br></pre></td><td><pre>깊은 우주에 있다.↵<br></pre></td><td>24 / 18 / 10 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8ECC<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>You are orbiting </pre></td><td><pre>선회 중인 궤도: </pre></td><td>18 / 16 / 10 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F0B<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Earth.↵<br></pre></td><td><pre>지구.↵<br></pre></td><td>8 / 6 / 3 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F19<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Mercury.↵<br></pre></td><td><pre>수성.↵<br></pre></td><td>10 / 6 / 3 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F29<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Venus.↵<br></pre></td><td><pre>금성.↵<br></pre></td><td>8 / 6 / 3 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F37<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Mars.↵<br></pre></td><td><pre>화성.↵<br></pre></td><td>7 / 6 / 3 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F44<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Jupiter.↵<br></pre></td><td><pre>목성.↵<br></pre></td><td>10 / 6 / 3 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F54<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Saturn.↵<br></pre></td><td><pre>토성.↵<br></pre></td><td>9 / 6 / 3 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F63<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Uranus.↵<br></pre></td><td><pre>천왕성.↵<br></pre></td><td>9 / 8 / 4 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F72<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Neptune.↵<br></pre></td><td><pre>해왕성.↵<br></pre></td><td>10 / 8 / 4 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F82<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Pluto.↵<br></pre></td><td><pre>명왕성.↵<br></pre></td><td>8 / 8 / 4 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8F90<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>X.↵<br></pre></td><td><pre>행성 X.↵<br></pre></td><td>4 / 8 / 5 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8FA8<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>Landing requested!↵<br></pre></td><td><pre>착륙 요청!↵<br></pre></td><td>20 / 11 / 6 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8FC9<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>REQUEST DENIED!↵<br></pre></td><td><pre>요청 거부!↵<br></pre></td><td>17 / 11 / 6 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/8FE6<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>(Insert Player Disk)↵<br></pre></td><td><pre>(플레이어 디스크 삽입)↵<br></pre></td><td>22 / 23 / 13 / 30</td></tr>
<tr><td>PLY/STARS.OBJ/9026<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>(Insert Galactic Disk)↵<br></pre></td><td><pre>(은하 디스크 삽입)↵<br></pre></td><td>24 / 19 / 11 / 30</td></tr>
</table>

### PLY/END

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/END/8900<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>↵<br>     MINAX IS DEAD!!↵<br>ALL HER WORKS SHALL DIE!↵<br></pre></td><td><pre>↵<br>↵<br>     미낙스가 죽었다!!↵<br>그녀가 이룬 모든 것이 사라지리라!↵<br></pre></td><td>49 / 59 / 19 / 30</td></tr>
<tr><td>PLY/END/896B<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>YOU FEEL A STRANGE FORCE!</pre></td><td><pre>↵<br>기묘한 힘이 느껴진다!</pre></td><td>27 / 22 / 12 / 30</td></tr>
<tr><td>PLY/END/899A<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>↵<br>↵<br>You have saved the universe,↵<br>and completed Ultima ][! Seek↵<br>now to conquer wicked EXODUS,↵<br></pre></td><td><pre>↵<br>↵<br>그대는 우주를 구하고↵<br>울티마 ][를 끝마쳤다!↵<br>이제 울티마 III에서↵<br></pre></td><td>92 / 65 / 13 / 30</td></tr>
<tr><td>PLY/END/89F9<br>print_inline · HGR log 0..29 x 20..23</td><td><pre>found in Ultima III!</pre></td><td><pre>사악한 엑소더스를 무찔러라!</pre></td><td>21 / 27 / 15 / 30</td></tr>
</table>

### PLY/M/AP.03

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/M/AP.03/26-0<br>sign · 14x16 per AP cell</td><td><pre>SHADOW GUARD</pre></td><td><pre>그림자 요새</pre></td><td>12 / 11 / 6 / 24</td></tr>
<tr><td>PLY/M/AP.03/52-0<br>sign · 14x16 per AP cell</td><td><pre>CHAMBER ONE</pre></td><td><pre>제1실</pre></td><td>11 / 5 / 3 / 22</td></tr>
<tr><td>PLY/M/AP.03/15-29<br>sign · 14x16 per AP cell</td><td><pre>TIME</pre></td><td><pre>시간</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.03/23-29<br>sign · 14x16 per AP cell</td><td><pre>ZONE</pre></td><td><pre>지대</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.03/40-29<br>sign · 14x16 per AP cell</td><td><pre>MUSEUM</pre></td><td><pre>박물관</pre></td><td>6 / 6 / 3 / 12</td></tr>
<tr><td>PLY/M/AP.03/35-34<br>sign · 14x16 per AP cell</td><td><pre>TORTURE  CHAMBER</pre></td><td><pre>고문실</pre></td><td>16 / 6 / 3 / 32</td></tr>
<tr><td>PLY/M/AP.03/16-36<br>sign · 14x16 per AP cell</td><td><pre>APOTHECARY</pre></td><td><pre>약방</pre></td><td>10 / 4 / 2 / 20</td></tr>
<tr><td>PLY/M/AP.03/20-46<br>sign · 14x16 per AP cell</td><td><pre>THIEVES</pre></td><td><pre>도적</pre></td><td>7 / 4 / 2 / 14</td></tr>
<tr><td>PLY/M/AP.03/38-46<br>sign · 14x16 per AP cell</td><td><pre>MORGUE</pre></td><td><pre>시체 안치소</pre></td><td>6 / 11 / 6 / 12</td></tr>
<tr><td>PLY/M/AP.03/21-48<br>sign · 14x16 per AP cell</td><td><pre>GUILD</pre></td><td><pre>길드</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>PLY/M/AP.03/55-62<br>sign · 14x16 per AP cell</td><td><pre>DEVIL</pre></td><td><pre>악마</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>PLY/M/AP.03/1-63<br>sign · 14x16 per AP cell</td><td><pre>CHAMBER TWO</pre></td><td><pre>제2실</pre></td><td>11 / 5 / 3 / 22</td></tr>
<tr><td>PLY/M/AP.03/54-63<br>sign · 14x16 per AP cell</td><td><pre>WORSHIP</pre></td><td><pre>숭배</pre></td><td>7 / 4 / 2 / 14</td></tr>
</table>

### PLY/M/AP.11

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/M/AP.11/13-17<br>sign · 14x16 per AP cell</td><td><pre>ORACLE</pre></td><td><pre>신탁</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>PLY/M/AP.11/45-17<br>sign · 14x16 per AP cell</td><td><pre>THE DELI</pre></td><td><pre>식료품점</pre></td><td>8 / 8 / 4 / 16</td></tr>
<tr><td>PLY/M/AP.11/28-35<br>sign · 14x16 per AP cell</td><td><pre>BARADINS</pre></td><td><pre>바라딘의</pre></td><td>8 / 8 / 4 / 16</td></tr>
<tr><td>PLY/M/AP.11/30-36<br>sign · 14x16 per AP cell</td><td><pre>TOWN</pre></td><td><pre>마을</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.11/14-46<br>sign · 14x16 per AP cell</td><td><pre>MAGES</pre></td><td><pre>마법사</pre></td><td>5 / 6 / 3 / 10</td></tr>
<tr><td>PLY/M/AP.11/45-47<br>sign · 14x16 per AP cell</td><td><pre>CLERGY</pre></td><td><pre>성직자</pre></td><td>6 / 6 / 3 / 12</td></tr>
<tr><td>PLY/M/AP.11/14-50<br>sign · 14x16 per AP cell</td><td><pre>MAGIC</pre></td><td><pre>마법</pre></td><td>5 / 4 / 2 / 10</td></tr>
</table>

### PLY/M/AP.21

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/M/AP.21/26-6<br>sign · 14x16 per AP cell</td><td><pre>GORKY</pre></td><td><pre>고리키</pre></td><td>5 / 6 / 3 / 10</td></tr>
<tr><td>PLY/M/AP.21/45-15<br>sign · 14x16 per AP cell</td><td><pre>ALFREDS</pre></td><td><pre>앨프리드의</pre></td><td>7 / 10 / 5 / 14</td></tr>
<tr><td>PLY/M/AP.21/43-17<br>sign · 14x16 per AP cell</td><td><pre>FISH N CHIPS</pre></td><td><pre>생선과 감자튀김</pre></td><td>12 / 15 / 8 / 24</td></tr>
<tr><td>PLY/M/AP.21/27-37<br>sign · 14x16 per AP cell</td><td><pre>LE JESTER</pre></td><td><pre>광대</pre></td><td>9 / 4 / 2 / 18</td></tr>
<tr><td>PLY/M/AP.21/13-47<br>sign · 14x16 per AP cell</td><td><pre>WIZARDRY</pre></td><td><pre>마법술</pre></td><td>8 / 6 / 3 / 16</td></tr>
<tr><td>PLY/M/AP.21/43-47<br>sign · 14x16 per AP cell</td><td><pre>HOLY SPELLS</pre></td><td><pre>신성 주문</pre></td><td>11 / 9 / 5 / 22</td></tr>
</table>

### PLY/M/AP.22

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/M/AP.22/9-11<br>sign · 14x16 per AP cell</td><td><pre>WEAPONS</pre></td><td><pre>무기점</pre></td><td>7 / 6 / 3 / 14</td></tr>
<tr><td>PLY/M/AP.22/46-13<br>sign · 14x16 per AP cell</td><td><pre>THE ARMOURY</pre></td><td><pre>갑옷점</pre></td><td>11 / 6 / 3 / 22</td></tr>
<tr><td>PLY/M/AP.22/7-50<br>sign · 14x16 per AP cell</td><td><pre>PUB DE VARG</pre></td><td><pre>바르그 주점</pre></td><td>11 / 11 / 6 / 22</td></tr>
<tr><td>PLY/M/AP.22/47-52<br>sign · 14x16 per AP cell</td><td><pre>TRANSPORT</pre></td><td><pre>탈것 가게</pre></td><td>9 / 9 / 5 / 18</td></tr>
<tr><td>PLY/M/AP.22/24-63<br>sign · 14x16 per AP cell</td><td><pre>TOWNE</pre></td><td><pre>도시</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>PLY/M/AP.22/35-63<br>sign · 14x16 per AP cell</td><td><pre>LINDA</pre></td><td><pre>린다</pre></td><td>5 / 4 / 2 / 10</td></tr>
</table>

### PLY/M/AP.23

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/M/AP.23/16-10<br>sign · 14x16 per AP cell</td><td><pre>VAULT</pre></td><td><pre>금고</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>PLY/M/AP.23/26-10<br>sign · 14x16 per AP cell</td><td><pre>LORD BRITISH</pre></td><td><pre>로드 브리티시</pre></td><td>12 / 13 / 7 / 24</td></tr>
<tr><td>PLY/M/AP.23/42-10<br>sign · 14x16 per AP cell</td><td><pre>KITCHEN</pre></td><td><pre>주방</pre></td><td>7 / 4 / 2 / 14</td></tr>
<tr><td>PLY/M/AP.23/44-29<br>sign · 14x16 per AP cell</td><td><pre>MESS HALL</pre></td><td><pre>식당</pre></td><td>9 / 4 / 2 / 18</td></tr>
<tr><td>PLY/M/AP.23/14-34<br>sign · 14x16 per AP cell</td><td><pre>PRISON</pre></td><td><pre>감옥</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>PLY/M/AP.23/43-34<br>sign · 14x16 per AP cell</td><td><pre>THE CHAPEL</pre></td><td><pre>예배당</pre></td><td>10 / 6 / 3 / 20</td></tr>
</table>

### PLY/M/AP.31

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/M/AP.31/1-0<br>sign · 14x16 per AP cell</td><td><pre>THINGS ARE NOT AS THEY SEEM</pre></td><td><pre>보이는 게 다가 아니다</pre></td><td>27 / 21 / 12 / 54</td></tr>
<tr><td>PLY/M/AP.31/37-0<br>sign · 14x16 per AP cell</td><td><pre>SAIL OUT THE NORTH CHANNEL</pre></td><td><pre>북쪽 수로로 배를 몰아 나가라</pre></td><td>26 / 28 / 16 / 52</td></tr>
<tr><td>PLY/M/AP.31/50-13<br>sign · 14x16 per AP cell</td><td><pre>REST</pre></td><td><pre>화장</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.31/13-14<br>sign · 14x16 per AP cell</td><td><pre>SEER</pre></td><td><pre>예언자</pre></td><td>4 / 6 / 3 / 8</td></tr>
<tr><td>PLY/M/AP.31/50-14<br>sign · 14x16 per AP cell</td><td><pre>ROOM</pre></td><td><pre>실</pre></td><td>4 / 2 / 1 / 8</td></tr>
<tr><td>PLY/M/AP.31/50-20<br>sign · 14x16 per AP cell</td><td><pre>TAKE  OUT</pre></td><td><pre>포장 판매</pre></td><td>9 / 9 / 5 / 18</td></tr>
<tr><td>PLY/M/AP.31/44-26<br>sign · 14x16 per AP cell</td><td><pre>MC</pre></td><td><pre>맥</pre></td><td>2 / 2 / 1 / 4</td></tr>
<tr><td>PLY/M/AP.31/51-26<br>sign · 14x16 per AP cell</td><td><pre>DONALLS</pre></td><td><pre>도널스</pre></td><td>7 / 6 / 3 / 14</td></tr>
<tr><td>PLY/M/AP.31/7-30<br>sign · 14x16 per AP cell</td><td><pre>PORT BONIFICE</pre></td><td><pre>보니피스 항</pre></td><td>13 / 11 / 6 / 26</td></tr>
<tr><td>PLY/M/AP.31/14-45<br>sign · 14x16 per AP cell</td><td><pre>CHAD</pre></td><td><pre>채드</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.31/43-45<br>sign · 14x16 per AP cell</td><td><pre>WEDS WHILE U WAIT</pre></td><td><pre>기다리면 즉석 결혼</pre></td><td>17 / 18 / 10 / 34</td></tr>
<tr><td>PLY/M/AP.31/14-49<br>sign · 14x16 per AP cell</td><td><pre>MADS</pre></td><td><pre>매즈</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.31/43-55<br>sign · 14x16 per AP cell</td><td><pre>X ROAD</pre></td><td><pre>십자로</pre></td><td>6 / 6 / 3 / 12</td></tr>
<tr><td>PLY/M/AP.31/54-55<br>sign · 14x16 per AP cell</td><td><pre>CHAPEL</pre></td><td><pre>예배당</pre></td><td>6 / 6 / 3 / 12</td></tr>
<tr><td>PLY/M/AP.31/25-57<br>sign · 14x16 per AP cell</td><td><pre>PORT  BONIFICE</pre></td><td><pre>보니피스 항</pre></td><td>14 / 11 / 6 / 28</td></tr>
</table>

### PLY/M/AP.32

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/M/AP.32/23-0<br>sign · 14x16 per AP cell</td><td><pre>ATREE</pre></td><td><pre>나무 한 그루</pre></td><td>5 / 12 / 7 / 10</td></tr>
<tr><td>PLY/M/AP.32/37-2<br>sign · 14x16 per AP cell</td><td><pre>THE</pre></td><td><pre>갑옷</pre></td><td>3 / 4 / 2 / 6</td></tr>
<tr><td>PLY/M/AP.32/35-4<br>sign · 14x16 per AP cell</td><td><pre>ARMOURY</pre></td><td><pre>가게</pre></td><td>7 / 4 / 2 / 14</td></tr>
<tr><td>PLY/M/AP.32/1-13<br>sign · 14x16 per AP cell</td><td><pre>AIR PORT</pre></td><td><pre>공항</pre></td><td>8 / 4 / 2 / 16</td></tr>
<tr><td>PLY/M/AP.32/36-15<br>sign · 14x16 per AP cell</td><td><pre>IOLO</pre></td><td><pre>이올로</pre></td><td>4 / 6 / 3 / 8</td></tr>
<tr><td>PLY/M/AP.32/54-18<br>sign · 14x16 per AP cell</td><td><pre>PRISON</pre></td><td><pre>감옥</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>PLY/M/AP.32/36-19<br>sign · 14x16 per AP cell</td><td><pre>GWEN</pre></td><td><pre>그웬</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.32/5-21<br>sign · 14x16 per AP cell</td><td><pre>DEATH</pre></td><td><pre>죽음</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>PLY/M/AP.32/7-23<br>sign · 14x16 per AP cell</td><td><pre>N</pre></td><td><pre>과</pre></td><td>1 / 2 / 1 / 2</td></tr>
<tr><td>PLY/M/AP.32/4-25<br>sign · 14x16 per AP cell</td><td><pre>DESTROY</pre></td><td><pre>파괴</pre></td><td>7 / 4 / 2 / 14</td></tr>
<tr><td>PLY/M/AP.32/41-26<br>sign · 14x16 per AP cell</td><td><pre>THE POOL</pre></td><td><pre>수영장</pre></td><td>8 / 6 / 3 / 16</td></tr>
<tr><td>PLY/M/AP.32/5-38<br>sign · 14x16 per AP cell</td><td><pre>SWASHBUCKLERS</pre></td><td><pre>검객들</pre></td><td>13 / 6 / 3 / 26</td></tr>
<tr><td>PLY/M/AP.32/41-38<br>sign · 14x16 per AP cell</td><td><pre>SWIM AT OWN RISK</pre></td><td><pre>수영은 본인 책임</pre></td><td>16 / 16 / 9 / 32</td></tr>
<tr><td>PLY/M/AP.32/5-40<br>sign · 14x16 per AP cell</td><td><pre>PUB AND PIZZA</pre></td><td><pre>맥주와 피자</pre></td><td>13 / 11 / 6 / 26</td></tr>
<tr><td>PLY/M/AP.32/52-47<br>sign · 14x16 per AP cell</td><td><pre>TRANSPORT</pre></td><td><pre>탈것 가게</pre></td><td>9 / 9 / 5 / 18</td></tr>
<tr><td>PLY/M/AP.32/38-55<br>sign · 14x16 per AP cell</td><td><pre>CUSTOMS</pre></td><td><pre>세관</pre></td><td>7 / 4 / 2 / 14</td></tr>
<tr><td>PLY/M/AP.32/12-58<br>sign · 14x16 per AP cell</td><td><pre>DESK</pre></td><td><pre>접수대</pre></td><td>4 / 6 / 3 / 8</td></tr>
<tr><td>PLY/M/AP.32/53-59<br>sign · 14x16 per AP cell</td><td><pre>STABLES</pre></td><td><pre>마구간</pre></td><td>7 / 6 / 3 / 14</td></tr>
<tr><td>PLY/M/AP.32/7-60<br>sign · 14x16 per AP cell</td><td><pre>THE HOTEL</pre></td><td><pre>호텔</pre></td><td>9 / 4 / 2 / 18</td></tr>
<tr><td>PLY/M/AP.32/22-63<br>sign · 14x16 per AP cell</td><td><pre>NEW SAN</pre></td><td><pre>뉴 샌</pre></td><td>7 / 5 / 3 / 14</td></tr>
<tr><td>PLY/M/AP.32/35-63<br>sign · 14x16 per AP cell</td><td><pre>ANTONIO</pre></td><td><pre>안토니오</pre></td><td>7 / 8 / 4 / 14</td></tr>
</table>

### PLY/M/AP.33

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/M/AP.33/16-10<br>sign · 14x16 per AP cell</td><td><pre>VAULT</pre></td><td><pre>금고</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>PLY/M/AP.33/26-10<br>sign · 14x16 per AP cell</td><td><pre>LORD BRITISH</pre></td><td><pre>로드 브리티시</pre></td><td>12 / 13 / 7 / 24</td></tr>
<tr><td>PLY/M/AP.33/42-10<br>sign · 14x16 per AP cell</td><td><pre>KITCHEN</pre></td><td><pre>주방</pre></td><td>7 / 4 / 2 / 14</td></tr>
<tr><td>PLY/M/AP.33/44-29<br>sign · 14x16 per AP cell</td><td><pre>MESS HALL</pre></td><td><pre>식당</pre></td><td>9 / 4 / 2 / 18</td></tr>
<tr><td>PLY/M/AP.33/14-34<br>sign · 14x16 per AP cell</td><td><pre>PRISON</pre></td><td><pre>감옥</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>PLY/M/AP.33/43-34<br>sign · 14x16 per AP cell</td><td><pre>THE CHAPEL</pre></td><td><pre>예배당</pre></td><td>10 / 6 / 3 / 20</td></tr>
</table>

### PLY/M/AP.41

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/M/AP.41/1-0<br>sign · 14x16 per AP cell</td><td><pre>CCCP  DEFENCE</pre></td><td><pre>소련 방위</pre></td><td>13 / 9 / 5 / 26</td></tr>
<tr><td>PLY/M/AP.41/17-0<br>sign · 14x16 per AP cell</td><td><pre>DA KGB</pre></td><td><pre>KGB 만세</pre></td><td>6 / 8 / 6 / 12</td></tr>
<tr><td>PLY/M/AP.41/30-0<br>sign · 14x16 per AP cell</td><td><pre>CCCP TEST LAUNCH</pre></td><td><pre>소련 시험 발사</pre></td><td>16 / 14 / 8 / 32</td></tr>
<tr><td>PLY/M/AP.41/48-0<br>sign · 14x16 per AP cell</td><td><pre>EXIT</pre></td><td><pre>출구</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.41/57-0<br>sign · 14x16 per AP cell</td><td><pre>HERE</pre></td><td><pre>여기</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.41/34-8<br>sign · 14x16 per AP cell</td><td><pre>CONTROL</pre></td><td><pre>관제실</pre></td><td>7 / 6 / 3 / 14</td></tr>
<tr><td>PLY/M/AP.41/53-15<br>sign · 14x16 per AP cell</td><td><pre>MINIS RY</pre></td><td><pre>정부</pre></td><td>8 / 4 / 2 / 16</td></tr>
<tr><td>PLY/M/AP.41/25-17<br>sign · 14x16 per AP cell</td><td><pre>PIRATES COVE</pre></td><td><pre>해적 만</pre></td><td>12 / 7 / 4 / 24</td></tr>
<tr><td>PLY/M/AP.41/56-17<br>sign · 14x16 per AP cell</td><td><pre>OF</pre></td><td><pre>의</pre></td><td>2 / 2 / 1 / 4</td></tr>
<tr><td>PLY/M/AP.41/52-19<br>sign · 14x16 per AP cell</td><td><pre>PROPAGA DA</pre></td><td><pre>선전부</pre></td><td>10 / 6 / 3 / 20</td></tr>
<tr><td>PLY/M/AP.41/6-20<br>sign · 14x16 per AP cell</td><td><pre>SEER</pre></td><td><pre>예언자</pre></td><td>4 / 6 / 3 / 8</td></tr>
<tr><td>PLY/M/AP.41/5-22<br>sign · 14x16 per AP cell</td><td><pre>IS OUT</pre></td><td><pre>외출 중</pre></td><td>6 / 7 / 4 / 12</td></tr>
<tr><td>PLY/M/AP.41/47-30<br>sign · 14x16 per AP cell</td><td><pre>RED  LOBSTE</pre></td><td><pre>레드 랍스터</pre></td><td>11 / 11 / 6 / 22</td></tr>
<tr><td>PLY/M/AP.41/12-37<br>sign · 14x16 per AP cell</td><td><pre>TASS</pre></td><td><pre>타스 통신</pre></td><td>4 / 9 / 5 / 8</td></tr>
<tr><td>PLY/M/AP.41/12-41<br>sign · 14x16 per AP cell</td><td><pre>CCCP</pre></td><td><pre>소련</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>PLY/M/AP.41/29-42<br>sign · 14x16 per AP cell</td><td><pre>DA RED</pre></td><td><pre>붉은</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>PLY/M/AP.41/29-47<br>sign · 14x16 per AP cell</td><td><pre>SKWARE</pre></td><td><pre>광장</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>PLY/M/AP.41/10-53<br>sign · 14x16 per AP cell</td><td><pre>RED</pre></td><td><pre>붉은</pre></td><td>3 / 4 / 2 / 6</td></tr>
<tr><td>PLY/M/AP.41/9-57<br>sign · 14x16 per AP cell</td><td><pre>MAGIC</pre></td><td><pre>마법</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>PLY/M/AP.41/46-57<br>sign · 14x16 per AP cell</td><td><pre>CATOLIK</pre></td><td><pre>가톨릭</pre></td><td>7 / 6 / 3 / 14</td></tr>
<tr><td>PLY/M/AP.41/22-63<br>sign · 14x16 per AP cell</td><td><pre>PIRATES</pre></td><td><pre>해적</pre></td><td>7 / 4 / 2 / 14</td></tr>
<tr><td>PLY/M/AP.41/35-63<br>sign · 14x16 per AP cell</td><td><pre>HARBOUR</pre></td><td><pre>항구</pre></td><td>7 / 4 / 2 / 14</td></tr>
</table>

### PLY/TLK.03

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/TLK.03/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>The She-Creature begs:↵<br>Take me I&#x27;m yours!</pre></td><td><pre>괴물 여인이 애원한다:↵<br>날 데려가요. 난 당신 거예요!</pre></td><td>42 / 50 / 17 / 30</td></tr>
<tr><td>PLY/TLK.03/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Homer the Salesman asks:↵<br>Ya want some life insurance?</pre></td><td><pre>외판원 호머가 묻는다:↵<br>생명 보험 하나 드실래요?</pre></td><td>54 / 46 / 14 / 30</td></tr>
<tr><td>PLY/TLK.03/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>David Alpert whimpers:↵<br>I&#x27;ve done a bad thing...</pre></td><td><pre>데이비드 앨퍼트가 흐느낀다:↵<br>나쁜 짓을 저질렀어...</pre></td><td>48 / 49 / 15 / 30</td></tr>
<tr><td>PLY/TLK.03/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>Minax cries: A coward dies a↵<br>thousand deaths, a hero only↵<br>one. Either way, YOU LOSE!!!</pre></td><td><pre>미낙스가 외친다: 겁쟁이는 천 번,↵<br>영웅은 단 한 번 죽는다.↵<br>어느 쪽이든 넌 졌어!!!</pre></td><td>87 / 79 / 19 / 30</td></tr>
</table>

### PLY/TLK.11

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/TLK.11/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>An astronaut claims:↵<br>There is a planet &#x27;X&#x27;!</pre></td><td><pre>우주 비행사가 주장한다:↵<br>&#x27;X&#x27;라는 행성이 있어!</pre></td><td>44 / 44 / 13 / 30</td></tr>
<tr><td>PLY/TLK.11/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>An astronaut claims:↵<br>Father Antos lives on &#x27;X&#x27;</pre></td><td><pre>우주 비행사가 주장한다:↵<br>안토스 신부님은 &#x27;X&#x27;에 사셔.</pre></td><td>47 / 51 / 17 / 30</td></tr>
<tr><td>PLY/TLK.11/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>The druid: Anol nathrac uth↵<br>das bessod dien doch dientes!</pre></td><td><pre>드루이드가 읊는다: 아놀 나스락 우스↵<br>다스 베소드 디엔 도흐 디엔테스!</pre></td><td>58 / 67 / 20 / 30</td></tr>
<tr><td>PLY/TLK.11/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>The Phylosopher theorizes:↵<br>She&#x27;s GOT to be at 9-9-9!</pre></td><td><pre>철학자가 추론한다:↵<br>그녀는 분명 9-9-9에 있어!</pre></td><td>53 / 44 / 17 / 30</td></tr>
</table>

### PLY/TLK.21

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/TLK.21/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Grendel the Bum says: Masters↵<br>of riddle are masters indeed!</pre></td><td><pre>부랑자 그렌델이 말한다:↵<br>수수께끼의 달인이 진짜 달인이지!</pre></td><td>60 / 56 / 18 / 30</td></tr>
<tr><td>PLY/TLK.21/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Andy Greenberg complains:↵<br>What? No software?!?</pre></td><td><pre>앤디 그린버그가 투덜댄다:↵<br>뭐? 소프트웨어가 없다고?!?</pre></td><td>47 / 52 / 16 / 30</td></tr>
<tr><td>PLY/TLK.21/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>Robert Woodhead exclaims:↵<br>Copy protect! Copy protect!</pre></td><td><pre>로버트 우드헤드가 외친다:↵<br>복사 방지! 복사 방지!</pre></td><td>54 / 47 / 14 / 30</td></tr>
<tr><td>PLY/TLK.21/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>The chaste nubile nymph asks:↵<br>Visit the Hotel California?</pre></td><td><pre>정숙한 혼기의 님프가 묻는다:↵<br>호텔 캘리포니아에 가 보실래요?</pre></td><td>58 / 59 / 17 / 30</td></tr>
</table>

### PLY/TLK.22

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/TLK.22/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Ithilian the Wench calls:↵<br>Make me an offer sailor!</pre></td><td><pre>술집 아가씨 이실리안이 부른다:↵<br>뱃사람 양반, 얼마 줄 거예요?</pre></td><td>51 / 59 / 17 / 30</td></tr>
<tr><td>PLY/TLK.22/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>John Mayer orders:↵<br>TAKE OUT THE TRASH!!!</pre></td><td><pre>존 메이어가 명령한다:↵<br>쓰레기 좀 내다 버려!!!</pre></td><td>41 / 44 / 14 / 30</td></tr>
<tr><td>PLY/TLK.22/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>Gerry Mayer proclaims:↵<br>We know small computers!</pre></td><td><pre>게리 메이어가 선언한다:↵<br>소형 컴퓨터라면 우리가 잘 알지!</pre></td><td>48 / 55 / 18 / 30</td></tr>
<tr><td>PLY/TLK.22/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>Keith says: No thanks,↵<br>trying to cut down.</pre></td><td><pre>키스가 말한다: 됐어요,↵<br>좀 줄이려는 중이라서요.</pre></td><td>43 / 46 / 13 / 30</td></tr>
</table>

### PLY/TLK.23

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/TLK.23/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Brother Antos ordains:↵<br>Search the stars for my kin!</pre></td><td><pre>안토스 수사가 명한다:↵<br>별들 사이에서 내 혈육을 찾으시오!</pre></td><td>52 / 55 / 19 / 30</td></tr>
<tr><td>PLY/TLK.23/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Bishop Bob preaches:↵<br>Confess to Brother Antos!</pre></td><td><pre>밥 주교의 설교:↵<br>안토스 수사에게 고해하시오!</pre></td><td>47 / 43 / 15 / 30</td></tr>
<tr><td>PLY/TLK.23/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>Andre the French chef burps:↵<br>I drink therefore, I am!</pre></td><td><pre>프랑스 요리사 앙드레가 트림한다:↵<br>나는 마신다, 고로 존재한다!</pre></td><td>54 / 60 / 18 / 30</td></tr>
<tr><td>PLY/TLK.23/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>Commander Decker screams:↵<br>Is it soup yet?!!</pre></td><td><pre>데커 사령관이 소리친다:↵<br>수프 아직 멀었나?!!</pre></td><td>44 / 43 / 13 / 30</td></tr>
<tr><td>PLY/TLK.23/5<br>talk · HGR log 0..29 x 20..23</td><td><pre>The wandering bard asks: Do↵<br>you know the way to San Jose?</pre></td><td><pre>떠돌이 음유시인이 묻는다:↵<br>새너제이로 가는 길을 아시오?</pre></td><td>58 / 54 / 16 / 30</td></tr>
</table>

### PLY/TLK.31

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/TLK.31/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Lady Sherrie cries:↵<br>Gag me with a spoon!</pre></td><td><pre>셰리 부인이 외친다:↵<br>어머, 토할 것 같아!</pre></td><td>41 / 39 / 12 / 30</td></tr>
<tr><td>PLY/TLK.31/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Ronall Mc Donall sings:↵<br>Try our new Ride-Through!</pre></td><td><pre>로널 맥도널이 노래한다:↵<br>이젠 말 탄 채로 주문하세요!</pre></td><td>50 / 51 / 16 / 30</td></tr>
<tr><td>PLY/TLK.31/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>The Sightless Sage says: Find↵<br>the Father Earn the Ring!</pre></td><td><pre>눈먼 현자가 말한다: 신부님을 찾아↵<br>반지를 받을 자격을 얻어라!</pre></td><td>56 / 60 / 19 / 30</td></tr>
<tr><td>PLY/TLK.31/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>Lady Mary Ellen pleads:↵<br>Beat me kick me tell me lies!</pre></td><td><pre>메리 엘런 부인이 애원한다:↵<br>때려 줘, 차 줘, 거짓말해 줘!</pre></td><td>54 / 55 / 18 / 30</td></tr>
</table>

### PLY/TLK.32

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/TLK.32/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Sentri the Swashbuckler warns:Beware, I&#x27;ve a quick blade!</pre></td><td><pre>검객 센트리의 경고: 조심해, 내 칼은 빠르다고!</pre></td><td>58 / 45 / 27 / 30</td></tr>
<tr><td>PLY/TLK.32/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>An old man mumbles:↵<br>I&#x27;m an old man.</pre></td><td><pre>노인이 중얼거린다:↵<br>난 늙은이야.</pre></td><td>36 / 31 / 10 / 30</td></tr>
<tr><td>PLY/TLK.32/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>The Flopy Fighter brags:↵<br>I own one of everything!</pre></td><td><pre>플로피 전사가 자랑한다:↵<br>난 뭐든 하나씩은 갖고 있지!</pre></td><td>50 / 51 / 16 / 30</td></tr>
<tr><td>PLY/TLK.32/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>A clerk states: Welcome↵<br>to the Hotel California!</pre></td><td><pre>접수원이 인사한다:↵<br>호텔 캘리포니아에 잘 오셨습니다!</pre></td><td>49 / 51 / 18 / 30</td></tr>
</table>

### PLY/TLK.33

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/TLK.33/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Brother Antos inquires:↵<br>Have you found my father?</pre></td><td><pre>안토스 수사가 묻는다:↵<br>내 아버지를 찾으셨소?</pre></td><td>50 / 43 / 12 / 30</td></tr>
<tr><td>PLY/TLK.33/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Sister Sledge sings:↵<br>We are family!</pre></td><td><pre>슬레지 수녀가 노래한다:↵<br>우리는 한 가족!</pre></td><td>36 / 39 / 13 / 30</td></tr>
<tr><td>PLY/TLK.33/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>Andre the French chef says:↵<br>Hic, wan som colduck, hic?</pre></td><td><pre>프랑스 요리사 앙드레가 말한다:↵<br>딸꾹, 콜드덕 한잔할래, 딸꾹?</pre></td><td>55 / 59 / 17 / 30</td></tr>
<tr><td>PLY/TLK.33/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>The merchant orders:↵<br>Give the King a tribute!</pre></td><td><pre>상인이 명한다:↵<br>왕께 조공을 바치시오!</pre></td><td>46 / 36 / 12 / 30</td></tr>
<tr><td>PLY/TLK.33/5<br>talk · HGR log 0..29 x 20..23</td><td><pre>The subdued balron whimpers:↵<br>Lithium packs the 16TH level!</pre></td><td><pre>기죽은 발론이 칭얼댄다:↵<br>16층은 리튬으로 가득해!</pre></td><td>59 / 47 / 14 / 30</td></tr>
</table>

### PLY/TLK.41

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PLY/TLK.41/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Warren Beatty asks:↵<br>Have you seen Diane Keaton?</pre></td><td><pre>워런 비티가 묻는다:↵<br>다이앤 키턴 보셨어요?</pre></td><td>48 / 41 / 12 / 30</td></tr>
<tr><td>PLY/TLK.41/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Chuckles the Bumble cries:↵<br>Can I look yet, is it over?</pre></td><td><pre>덜렁이 처클스가 외친다:↵<br>이제 봐도 돼? 끝났어?</pre></td><td>55 / 45 / 13 / 30</td></tr>
<tr><td>PLY/TLK.41/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>The village idiot suggests:↵<br>Offer the hotel clerk gold!</pre></td><td><pre>마을 바보가 귀띔한다:↵<br>호텔 접수원에게 금을 바쳐 봐!</pre></td><td>56 / 51 / 17 / 30</td></tr>
<tr><td>PLY/TLK.41/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>Red the Pirate boasts: I&#x27;ve a↵<br>broken Ultima ]I[, want one?</pre></td><td><pre>해적 레드가 자랑한다: 내겐 망가진↵<br>울티마 ]I[가 있지. 하나 줄까?</pre></td><td>59 / 63 / 19 / 30</td></tr>
</table>

### SPACE/M/AP.32

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/M/AP.32/9-7<br>sign · 14x16 per AP cell</td><td><pre>WEAPONS</pre></td><td><pre>무기점</pre></td><td>7 / 6 / 3 / 14</td></tr>
<tr><td>SPACE/M/AP.32/48-7<br>sign · 14x16 per AP cell</td><td><pre>ARMOURY</pre></td><td><pre>갑옷점</pre></td><td>7 / 6 / 3 / 14</td></tr>
<tr><td>SPACE/M/AP.32/9-56<br>sign · 14x16 per AP cell</td><td><pre>THE PUB</pre></td><td><pre>주점</pre></td><td>7 / 4 / 2 / 14</td></tr>
<tr><td>SPACE/M/AP.32/47-56<br>sign · 14x16 per AP cell</td><td><pre>TRANSPORT</pre></td><td><pre>탈것 가게</pre></td><td>9 / 9 / 5 / 18</td></tr>
<tr><td>SPACE/M/AP.32/24-63<br>sign · 14x16 per AP cell</td><td><pre>TOWNE</pre></td><td><pre>도시</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>SPACE/M/AP.32/35-63<br>sign · 14x16 per AP cell</td><td><pre>MARY</pre></td><td><pre>메리</pre></td><td>4 / 4 / 2 / 8</td></tr>
</table>

### SPACE/M/AP.41

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/M/AP.41/42-3<br>sign · 14x16 per AP cell</td><td><pre>EAT PREPPIES</pre></td><td><pre>프레피를 먹자</pre></td><td>12 / 13 / 7 / 24</td></tr>
<tr><td>SPACE/M/AP.41/42-5<br>sign · 14x16 per AP cell</td><td><pre>IZOD BURGERS</pre></td><td><pre>아이조드 버거</pre></td><td>12 / 13 / 7 / 24</td></tr>
<tr><td>SPACE/M/AP.41/6-10<br>sign · 14x16 per AP cell</td><td><pre>SEER</pre></td><td><pre>예언자</pre></td><td>4 / 6 / 3 / 8</td></tr>
<tr><td>SPACE/M/AP.41/38-41<br>sign · 14x16 per AP cell</td><td><pre>YACHTS</pre></td><td><pre>요트</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>SPACE/M/AP.41/6-53<br>sign · 14x16 per AP cell</td><td><pre>MAGIC</pre></td><td><pre>마법</pre></td><td>5 / 4 / 2 / 10</td></tr>
</table>

### SPACE/M/AP.61

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/M/AP.61/3-2<br>sign · 14x16 per AP cell</td><td><pre>MONKEY</pre></td><td><pre>몽키</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>SPACE/M/AP.61/18-2<br>sign · 14x16 per AP cell</td><td><pre>MORE</pre></td><td><pre>더 많은</pre></td><td>4 / 7 / 4 / 8</td></tr>
<tr><td>SPACE/M/AP.61/4-4<br>sign · 14x16 per AP cell</td><td><pre>WARD</pre></td><td><pre>워드</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>SPACE/M/AP.61/18-4<br>sign · 14x16 per AP cell</td><td><pre>SEARS</pre></td><td><pre>시어스</pre></td><td>5 / 6 / 3 / 10</td></tr>
<tr><td>SPACE/M/AP.61/40-11<br>sign · 14x16 per AP cell</td><td><pre>TO GO</pre></td><td><pre>포장 판매</pre></td><td>5 / 9 / 5 / 10</td></tr>
<tr><td>SPACE/M/AP.61/10-12<br>sign · 14x16 per AP cell</td><td><pre>SEAR</pre></td><td><pre>시어</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>SPACE/M/AP.61/3-14<br>sign · 14x16 per AP cell</td><td><pre>SEARS</pre></td><td><pre>시어스</pre></td><td>5 / 6 / 3 / 10</td></tr>
<tr><td>SPACE/M/AP.61/39-19<br>sign · 14x16 per AP cell</td><td><pre>JACK IN DE BOX</pre></td><td><pre>잭 인 더 박스</pre></td><td>14 / 13 / 8 / 28</td></tr>
<tr><td>SPACE/M/AP.61/11-26<br>sign · 14x16 per AP cell</td><td><pre>BIG</pre></td><td><pre>대형</pre></td><td>3 / 4 / 2 / 6</td></tr>
<tr><td>SPACE/M/AP.61/11-28<br>sign · 14x16 per AP cell</td><td><pre>TOP</pre></td><td><pre>천막</pre></td><td>3 / 4 / 2 / 6</td></tr>
<tr><td>SPACE/M/AP.61/25-42<br>sign · 14x16 per AP cell</td><td><pre>VISIT</pre></td><td><pre>오세요</pre></td><td>5 / 6 / 3 / 10</td></tr>
<tr><td>SPACE/M/AP.61/34-42<br>sign · 14x16 per AP cell</td><td><pre>FOOLS</pre></td><td><pre>바보들의</pre></td><td>5 / 8 / 4 / 10</td></tr>
<tr><td>SPACE/M/AP.61/29-45<br>sign · 14x16 per AP cell</td><td><pre>ISLAND</pre></td><td><pre>섬</pre></td><td>6 / 2 / 1 / 12</td></tr>
<tr><td>SPACE/M/AP.61/6-47<br>sign · 14x16 per AP cell</td><td><pre>MAGIC IS FUN</pre></td><td><pre>마법은 재밌다</pre></td><td>12 / 13 / 7 / 24</td></tr>
<tr><td>SPACE/M/AP.61/52-51<br>sign · 14x16 per AP cell</td><td><pre>DRUID</pre></td><td><pre>드루이드</pre></td><td>5 / 8 / 4 / 10</td></tr>
<tr><td>SPACE/M/AP.61/52-53<br>sign · 14x16 per AP cell</td><td><pre>MAGIC</pre></td><td><pre>마법</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>SPACE/M/AP.61/2-56<br>sign · 14x16 per AP cell</td><td><pre>DARE THE SWAMP</pre></td><td><pre>늪에 도전하라</pre></td><td>14 / 13 / 7 / 28</td></tr>
<tr><td>SPACE/M/AP.61/4-57<br>sign · 14x16 per AP cell</td><td><pre>IF YOU DARE</pre></td><td><pre>용기가 있다면</pre></td><td>11 / 13 / 7 / 22</td></tr>
<tr><td>SPACE/M/AP.61/27-59<br>sign · 14x16 per AP cell</td><td><pre>NEW JESTER</pre></td><td><pre>뉴 제스터</pre></td><td>10 / 9 / 5 / 20</td></tr>
</table>

### SPACE/M/AP.71

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/M/AP.71/5-4<br>sign · 14x16 per AP cell</td><td><pre>CABIN EIGHT</pre></td><td><pre>8호 오두막</pre></td><td>11 / 10 / 6 / 22</td></tr>
<tr><td>SPACE/M/AP.71/26-5<br>sign · 14x16 per AP cell</td><td><pre>CAMP</pre></td><td><pre>모닥</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>SPACE/M/AP.71/34-5<br>sign · 14x16 per AP cell</td><td><pre>FIRE</pre></td><td><pre>불</pre></td><td>4 / 2 / 1 / 8</td></tr>
<tr><td>SPACE/M/AP.71/11-9<br>sign · 14x16 per AP cell</td><td><pre>SEER</pre></td><td><pre>예언자</pre></td><td>4 / 6 / 3 / 8</td></tr>
<tr><td>SPACE/M/AP.71/46-10<br>sign · 14x16 per AP cell</td><td><pre>COOK</pre></td><td><pre>요리사</pre></td><td>4 / 6 / 3 / 8</td></tr>
<tr><td>SPACE/M/AP.71/6-16<br>sign · 14x16 per AP cell</td><td><pre>CABIN SIX</pre></td><td><pre>6호 오두막</pre></td><td>9 / 10 / 6 / 18</td></tr>
<tr><td>SPACE/M/AP.71/46-19<br>sign · 14x16 per AP cell</td><td><pre>MESS</pre></td><td><pre>식사</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>SPACE/M/AP.71/55-19<br>sign · 14x16 per AP cell</td><td><pre>HALL</pre></td><td><pre>장소</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>SPACE/M/AP.71/5-26<br>sign · 14x16 per AP cell</td><td><pre>CABIN  FOUR</pre></td><td><pre>4호 오두막</pre></td><td>11 / 10 / 6 / 22</td></tr>
<tr><td>SPACE/M/AP.71/25-35<br>sign · 14x16 per AP cell</td><td><pre>CRAFTS</pre></td><td><pre>공예</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>SPACE/M/AP.71/5-37<br>sign · 14x16 per AP cell</td><td><pre>CABIN THREE</pre></td><td><pre>3호 오두막</pre></td><td>11 / 10 / 6 / 22</td></tr>
<tr><td>SPACE/M/AP.71/6-41<br>sign · 14x16 per AP cell</td><td><pre>CABIN TWO</pre></td><td><pre>2호 오두막</pre></td><td>9 / 10 / 6 / 18</td></tr>
<tr><td>SPACE/M/AP.71/41-43<br>sign · 14x16 per AP cell</td><td><pre>POOR DEBBIES POOL</pre></td><td><pre>가엾은 데비의 수영장</pre></td><td>17 / 20 / 11 / 34</td></tr>
<tr><td>SPACE/M/AP.71/8-47<br>sign · 14x16 per AP cell</td><td><pre>CAMP</pre></td><td><pre>캠프</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>SPACE/M/AP.71/8-49<br>sign · 14x16 per AP cell</td><td><pre>MAGIC</pre></td><td><pre>마법</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>SPACE/M/AP.71/23-49<br>sign · 14x16 per AP cell</td><td><pre>CABIN NINE</pre></td><td><pre>9호 오두막</pre></td><td>10 / 10 / 6 / 20</td></tr>
<tr><td>SPACE/M/AP.71/48-51<br>sign · 14x16 per AP cell</td><td><pre>GOOD MAGIC</pre></td><td><pre>좋은 마법</pre></td><td>10 / 9 / 5 / 20</td></tr>
<tr><td>SPACE/M/AP.71/6-55<br>sign · 14x16 per AP cell</td><td><pre>CABIN ONE</pre></td><td><pre>1호 오두막</pre></td><td>9 / 10 / 6 / 18</td></tr>
<tr><td>SPACE/M/AP.71/28-57<br>sign · 14x16 per AP cell</td><td><pre>COMPUTER</pre></td><td><pre>컴퓨터</pre></td><td>8 / 6 / 3 / 16</td></tr>
<tr><td>SPACE/M/AP.71/30-58<br>sign · 14x16 per AP cell</td><td><pre>CAMP</pre></td><td><pre>캠프</pre></td><td>4 / 4 / 2 / 8</td></tr>
</table>

### SPACE/M/AP.81

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/M/AP.81/9-9<br>sign · 14x16 per AP cell</td><td><pre>SOFTALK</pre></td><td><pre>소프트토크</pre></td><td>7 / 10 / 5 / 14</td></tr>
<tr><td>SPACE/M/AP.81/42-11<br>sign · 14x16 per AP cell</td><td><pre>YOUR  CHEF</pre></td><td><pre>그대의 요리사</pre></td><td>10 / 13 / 7 / 20</td></tr>
<tr><td>SPACE/M/AP.81/9-54<br>sign · 14x16 per AP cell</td><td><pre>KURTS</pre></td><td><pre>커트네</pre></td><td>5 / 6 / 3 / 10</td></tr>
<tr><td>SPACE/M/AP.81/48-54<br>sign · 14x16 per AP cell</td><td><pre>CLERGY</pre></td><td><pre>성직자</pre></td><td>6 / 6 / 3 / 12</td></tr>
<tr><td>SPACE/M/AP.81/48-56<br>sign · 14x16 per AP cell</td><td><pre>CORNER</pre></td><td><pre>구역</pre></td><td>6 / 4 / 2 / 12</td></tr>
<tr><td>SPACE/M/AP.81/26-58<br>sign · 14x16 per AP cell</td><td><pre>TOMMERSVILLE</pre></td><td><pre>토머스빌</pre></td><td>12 / 8 / 4 / 24</td></tr>
</table>

### SPACE/M/AP.82

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/M/AP.82/7-8<br>sign · 14x16 per AP cell</td><td><pre>GEORGES  ARMS</pre></td><td><pre>조지의 무기점</pre></td><td>13 / 13 / 7 / 26</td></tr>
<tr><td>SPACE/M/AP.82/46-8<br>sign · 14x16 per AP cell</td><td><pre>BETHS ARMOR</pre></td><td><pre>베스의 갑옷점</pre></td><td>11 / 13 / 7 / 22</td></tr>
<tr><td>SPACE/M/AP.82/49-50<br>sign · 14x16 per AP cell</td><td><pre>HORSE</pre></td><td><pre>말</pre></td><td>5 / 2 / 1 / 10</td></tr>
<tr><td>SPACE/M/AP.82/7-57<br>sign · 14x16 per AP cell</td><td><pre>ADAMS PUB</pre></td><td><pre>애덤의 주점</pre></td><td>9 / 11 / 6 / 18</td></tr>
<tr><td>SPACE/M/AP.82/24-63<br>sign · 14x16 per AP cell</td><td><pre>TOWNE</pre></td><td><pre>도시</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>SPACE/M/AP.82/35-63<br>sign · 14x16 per AP cell</td><td><pre>MAKLER</pre></td><td><pre>매클러</pre></td><td>6 / 6 / 3 / 12</td></tr>
</table>

### SPACE/M/AP.92

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/M/AP.92/7-7<br>sign · 14x16 per AP cell</td><td><pre>WEAPONS LTD</pre></td><td><pre>무기 주식회사</pre></td><td>11 / 13 / 7 / 22</td></tr>
<tr><td>SPACE/M/AP.92/46-7<br>sign · 14x16 per AP cell</td><td><pre>OZY ARMOURY</pre></td><td><pre>오지 갑옷점</pre></td><td>11 / 11 / 6 / 22</td></tr>
<tr><td>SPACE/M/AP.92/47-44<br>sign · 14x16 per AP cell</td><td><pre>TRANSPORT</pre></td><td><pre>탈것 가게</pre></td><td>9 / 9 / 5 / 18</td></tr>
<tr><td>SPACE/M/AP.92/8-46<br>sign · 14x16 per AP cell</td><td><pre>NO</pre></td><td><pre>마법사</pre></td><td>2 / 6 / 3 / 4</td></tr>
<tr><td>SPACE/M/AP.92/16-46<br>sign · 14x16 per AP cell</td><td><pre>MAGES</pre></td><td><pre>출입 금지</pre></td><td>5 / 9 / 5 / 10</td></tr>
<tr><td>SPACE/M/AP.92/5-55<br>sign · 14x16 per AP cell</td><td><pre>GET DRUNK AT OZYS</pre></td><td><pre>오지네서 취해 보자</pre></td><td>17 / 18 / 10 / 34</td></tr>
<tr><td>SPACE/M/AP.92/9-59<br>sign · 14x16 per AP cell</td><td><pre>OFFENDERS</pre></td><td><pre>위반자</pre></td><td>9 / 6 / 3 / 18</td></tr>
<tr><td>SPACE/M/AP.92/24-63<br>sign · 14x16 per AP cell</td><td><pre>TOWNE</pre></td><td><pre>도시</pre></td><td>5 / 4 / 2 / 10</td></tr>
<tr><td>SPACE/M/AP.92/35-63<br>sign · 14x16 per AP cell</td><td><pre>BASKO</pre></td><td><pre>바스코</pre></td><td>5 / 6 / 3 / 10</td></tr>
<tr><td>SPACE/M/AP.92/47-63<br>sign · 14x16 per AP cell</td><td><pre>EXIT</pre></td><td><pre>출구</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>SPACE/M/AP.92/58-63<br>sign · 14x16 per AP cell</td><td><pre>HERE</pre></td><td><pre>여기</pre></td><td>4 / 4 / 2 / 8</td></tr>
</table>

### SPACE/M/AP.93

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/M/AP.93/1-0<br>sign · 14x16 per AP cell</td><td><pre>KUEEN SUSANS ROOM</pre></td><td><pre>수전 여왕의 방</pre></td><td>17 / 14 / 8 / 34</td></tr>
<tr><td>SPACE/M/AP.93/48-0<br>sign · 14x16 per AP cell</td><td><pre>KING OZYS ROOM</pre></td><td><pre>오지 왕의 방</pre></td><td>14 / 12 / 7 / 28</td></tr>
<tr><td>SPACE/M/AP.93/24-3<br>sign · 14x16 per AP cell</td><td><pre>CASTLE</pre></td><td><pre>성</pre></td><td>6 / 2 / 1 / 12</td></tr>
<tr><td>SPACE/M/AP.93/33-3<br>sign · 14x16 per AP cell</td><td><pre>BARATARIA</pre></td><td><pre>바라타리아</pre></td><td>9 / 10 / 5 / 18</td></tr>
<tr><td>SPACE/M/AP.93/6-8<br>sign · 14x16 per AP cell</td><td><pre>JAIL</pre></td><td><pre>감옥</pre></td><td>4 / 4 / 2 / 8</td></tr>
<tr><td>SPACE/M/AP.93/1-37<br>sign · 14x16 per AP cell</td><td><pre>LE CHAPEL</pre></td><td><pre>예배당</pre></td><td>9 / 6 / 3 / 18</td></tr>
<tr><td>SPACE/M/AP.93/1-50<br>sign · 14x16 per AP cell</td><td><pre>KITCHEN</pre></td><td><pre>주방</pre></td><td>7 / 4 / 2 / 14</td></tr>
<tr><td>SPACE/M/AP.93/25-63<br>sign · 14x16 per AP cell</td><td><pre>OZYS</pre></td><td><pre>오지의</pre></td><td>4 / 6 / 3 / 8</td></tr>
<tr><td>SPACE/M/AP.93/35-63<br>sign · 14x16 per AP cell</td><td><pre>PLACE</pre></td><td><pre>집</pre></td><td>5 / 2 / 1 / 10</td></tr>
</table>

### SPACE/TLK.32

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/TLK.32/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Marlin Perkins threatens:↵<br>Go in and I&#x27;ll zap you!</pre></td><td><pre>말린 퍼킨스가 으름장을 놓는다:↵<br>들어가면 지져 버리겠다!</pre></td><td>50 / 54 / 17 / 30</td></tr>
<tr><td>SPACE/TLK.32/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Owen K. Garriott asks:↵<br>Have you seen my shuttle?</pre></td><td><pre>오언 K. 개리엇이 묻는다:↵<br>내 왕복선 보셨소?</pre></td><td>49 / 42 / 15 / 30</td></tr>
<tr><td>SPACE/TLK.32/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>Hecate chants:↵<br>Bubble bubble toil and trouble!</pre></td><td><pre>헤카테가 주문을 외운다:↵<br>부글부글 끓어라, 고난과 재앙이여!</pre></td><td>47 / 57 / 19 / 30</td></tr>
<tr><td>SPACE/TLK.32/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>The historian declares:↵<br>George Washington slept here!</pre></td><td><pre>역사가가 선언한다:↵<br>조지 워싱턴이 여기서 잤소!</pre></td><td>54 / 45 / 15 / 30</td></tr>
</table>

### SPACE/TLK.41

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/TLK.41/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>The jocker laughs:↵<br>You&#x27;re half-way there!</pre></td><td><pre>익살꾼이 웃는다:↵<br>이제 반쯤 왔군!</pre></td><td>42 / 32 / 9 / 30</td></tr>
<tr><td>SPACE/TLK.41/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>The pirate chortles:↵<br>I own 30 tassles!</pre></td><td><pre>해적이 낄낄댄다:↵<br>난 장식 술이 30개나 있지!</pre></td><td>39 / 42 / 16 / 30</td></tr>
<tr><td>SPACE/TLK.41/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>Dupre the Swashbuckler asks:↵<br>Wanna buy a duck?</pre></td><td><pre>검객 듀프레가 묻는다:↵<br>오리 한 마리 살래?</pre></td><td>47 / 40 / 12 / 30</td></tr>
<tr><td>SPACE/TLK.41/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>Johnny Jones asks:↵<br>Know where I can get a duck?</pre></td><td><pre>조니 존스가 묻는다:↵<br>어디서 오리를 구할 수 있을까?</pre></td><td>48 / 49 / 17 / 30</td></tr>
</table>

### SPACE/TLK.61

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/TLK.61/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>The swamp jester laughs:↵<br>You lose, Cadet!</pre></td><td><pre>늪지 광대가 웃는다:↵<br>자네가 졌네, 생도!</pre></td><td>42 / 38 / 11 / 30</td></tr>
<tr><td>SPACE/TLK.61/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>The court jester says:↵<br>Isn&#x27;t this a silly place?</pre></td><td><pre>궁정 광대가 말한다:↵<br>참 우스운 곳이지 않소?</pre></td><td>49 / 42 / 13 / 30</td></tr>
<tr><td>SPACE/TLK.61/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>The French jester begs:↵<br>Manger moi!</pre></td><td><pre>프랑스 광대가 애원한다:↵<br>날 먹어 줘!</pre></td><td>36 / 35 / 13 / 30</td></tr>
<tr><td>SPACE/TLK.61/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>The stoned jester complains:↵<br>Rocks have spirits, too!</pre></td><td><pre>돌에 취한 광대가 투덜댄다:↵<br>돌에도 영혼이 있다고!</pre></td><td>54 / 48 / 15 / 30</td></tr>
</table>

### SPACE/TLK.71

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/TLK.71/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Debbie the Lifeguard yells:↵<br>Get a big grip!</pre></td><td><pre>구조원 데비가 외친다:↵<br>꽉 잡아!</pre></td><td>44 / 30 / 12 / 30</td></tr>
<tr><td>SPACE/TLK.71/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Richard Garriott promises:↵<br>Tomorrow- for sure!</pre></td><td><pre>리처드 개리엇이 약속한다:↵<br>내일은 꼭!</pre></td><td>47 / 36 / 14 / 30</td></tr>
<tr><td>SPACE/TLK.71/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>Howie the Pest hounds:↵<br>Isn&#x27;t Ultima ][ finished YET?</pre></td><td><pre>성가신 하위가 졸라 댄다:↵<br>울티마 ][가 아직도 안 끝났어?</pre></td><td>53 / 54 / 18 / 30</td></tr>
<tr><td>SPACE/TLK.71/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>Jonathan Ben asks:↵<br>This ever happen to you??</pre></td><td><pre>조너선 벤이 묻는다:↵<br>이런 일 겪어 봤어??</pre></td><td>45 / 39 / 12 / 30</td></tr>
</table>

### SPACE/TLK.81

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/TLK.81/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Margot Tommervik exclaims:↵<br>Talk softly to me!</pre></td><td><pre>마고 토머빅이 외친다:↵<br>나한테는 부드럽게 말해 줘!</pre></td><td>46 / 48 / 15 / 30</td></tr>
<tr><td>SPACE/TLK.81/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Al Tommervik inquires:↵<br>Do you read me?</pre></td><td><pre>앨 토머빅이 묻는다:↵<br>내 말 들리나?</pre></td><td>39 / 33 / 11 / 30</td></tr>
<tr><td>SPACE/TLK.81/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>Big Bob jaws:↵<br>Give Bill 300 gold!</pre></td><td><pre>빅 밥이 떠든다:↵<br>빌에게 300금을 줘!</pre></td><td>34 / 34 / 12 / 30</td></tr>
<tr><td>SPACE/TLK.81/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>Bill Bruiser demands:↵<br>Give Bob 600 gold!</pre></td><td><pre>주먹왕 빌이 요구한다:↵<br>밥에게 600금을 줘!</pre></td><td>41 / 40 / 12 / 30</td></tr>
</table>

### SPACE/TLK.82

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/TLK.82/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>The seaworthy pirate says:↵<br>See the clerk in New San.</pre></td><td><pre>노련한 해적이 말한다:↵<br>뉴 샌의 접수원을 만나 봐.</pre></td><td>53 / 47 / 15 / 30</td></tr>
<tr><td>SPACE/TLK.82/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>The burly pirate says:↵<br>New San. is full of magic!</pre></td><td><pre>건장한 해적이 말한다:↵<br>뉴 샌은 마법으로 가득해!</pre></td><td>50 / 46 / 14 / 30</td></tr>
<tr><td>SPACE/TLK.82/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>The ugly smelly pirate says:↵<br>Antos is the answer!</pre></td><td><pre>못생기고 냄새나는 해적이 말한다:↵<br>답은 안토스야!</pre></td><td>50 / 47 / 18 / 30</td></tr>
<tr><td>SPACE/TLK.82/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>The big bouncer stalls:↵<br>Where the HELL is your I.D.?</pre></td><td><pre>덩치 큰 문지기가 가로막는다:↵<br>대체 신분증은 어디 있어?</pre></td><td>53 / 53 / 16 / 30</td></tr>
</table>

### SPACE/TLK.92

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/TLK.92/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Ugly Irving states:↵<br>NO MAGES ALLOWED!</pre></td><td><pre>추남 어빙이 선언한다:↵<br>마법사 출입 금지!</pre></td><td>38 / 39 / 12 / 30</td></tr>
<tr><td>SPACE/TLK.92/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Keith Zabalaoui says:↵<br>I&#x27;ve never done this before!</pre></td><td><pre>키스 자발라위가 말한다:↵<br>이런 건 처음 해 봐!</pre></td><td>51 / 43 / 13 / 30</td></tr>
<tr><td>SPACE/TLK.92/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>An experienced warrior says:↵<br>Find Antos, earn the Ring!</pre></td><td><pre>노련한 전사가 말한다:↵<br>안토스를 찾아 반지를 얻어라!</pre></td><td>56 / 50 / 16 / 30</td></tr>
<tr><td>SPACE/TLK.92/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>A wimpy warrior squeals:↵<br>Antos is on &#x27;X&#x27;!</pre></td><td><pre>겁 많은 전사가 꽥 소리친다:↵<br>안토스는 &#x27;X&#x27;에 있어!</pre></td><td>42 / 48 / 16 / 30</td></tr>
</table>

### SPACE/TLK.93

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>SPACE/TLK.93/1<br>talk · HGR log 0..29 x 20..23</td><td><pre>Father Antos chants:↵<br>You have earned my blessing.↵<br>Return and claim the Ring!</pre></td><td><pre>안토스 신부가 읊조린다:↵<br>그대는 내 축복을 받았소.↵<br>돌아가서 반지를 받으시오!</pre></td><td>77 / 74 / 14 / 30</td></tr>
<tr><td>SPACE/TLK.93/2<br>talk · HGR log 0..29 x 20..23</td><td><pre>Sing Lee the cook yells:↵<br>Kichen clost, com bac lato!</pre></td><td><pre>요리사 싱 리가 외친다:↵<br>주방 문 닫아써, 나중에 와요!</pre></td><td>53 / 51 / 17 / 30</td></tr>
<tr><td>SPACE/TLK.93/3<br>talk · HGR log 0..29 x 20..23</td><td><pre>Justin the Jailor warns:↵<br>I wouldn&#x27;t go in there!</pre></td><td><pre>간수 저스틴이 경고한다:↵<br>나라면 거기 안 들어가겠어!</pre></td><td>49 / 50 / 15 / 30</td></tr>
<tr><td>SPACE/TLK.93/4<br>talk · HGR log 0..29 x 20..23</td><td><pre>Queen Susan says:↵<br>Father Antos awaits you!</pre></td><td><pre>수전 여왕이 말한다:↵<br>안토스 신부님이 그대를 기다리시오!</pre></td><td>43 / 54 / 19 / 30</td></tr>
</table>

### PIC.CAS

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PIC.CAS/0<br>picture · HGR bytes x scanlines</td><td><pre>LORD BRITISH</pre></td><td><pre>로드 브리티시</pre></td><td>384 / 13 / 7 / 24</td></tr>
</table>

### PIC.TWN

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>PIC.TWN/32<br>picture · HGR bytes x scanlines</td><td><pre>SWASHBUCKLERS</pre></td><td><pre>검객들</pre></td><td>416 / 6 / 3 / 26</td></tr>
<tr><td>PIC.TWN/64<br>picture · HGR bytes x scanlines</td><td><pre>PUB AND PIZZA</pre></td><td><pre>맥주와 피자</pre></td><td>416 / 11 / 6 / 26</td></tr>
</table>

### II

<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>
<tr><td>II/subtitle<br>subtitle · HGR bytes x scanlines</td><td><pre>REVENGE OF THE ENCHANTRESS</pre></td><td><pre>마녀 미낙스의 복수</pre></td><td>1419 / 18 / 10 / 22</td></tr>
</table>

## 보존 및 제외

TEXT 부팅과 오류는 영문을 유지합니다. 파일 경로, 제어 문자와 빈칸, 선택되지 않는 대화 뒷부분, 기호와 지도 약자도 보존합니다. 영문 관사 an의 n은 한국어 문구에서 생략합니다. 이름, 숫자, 키 입력은 원래 처리기를 사용합니다. 복사 프로그램은 단일 디스크에 없습니다.

**TEXT** (6)

`MI.SYSTEM/20DC `, `MI.SYSTEM/2104 `, `MI.SYSTEM/2186 Can't find a startup file.`, `MI.SYSTEM/0137 Press a key to continue...`, `MI.SYSTEM/016D << Startup Error #$   >>`, `PRODOS/asset `

**article** (1)

`ULTIMA.II.OBJ/6422`

**format** (21)

`CREATE/64A0`, `CREATE/6629`, `BIOS.SUBS/9FCC`, `ULTIMA.II.OBJ/5436`, `PLY/TLK.03/head`, `PLY/TLK.11/head`, `PLY/TLK.21/head`, `PLY/TLK.22/head`, `PLY/TLK.23/head`, `PLY/TLK.31/head`, `PLY/TLK.32/head`, `PLY/TLK.33/head`, `PLY/TLK.41/head`, `SPACE/TLK.32/head`, `SPACE/TLK.41/head`, `SPACE/TLK.61/head`, `SPACE/TLK.71/head`, `SPACE/TLK.81/head`, `SPACE/TLK.82/head`, `SPACE/TLK.92/head`, `SPACE/TLK.93/head`

**loader** (56)

`MI.HELLO/path-600E HTXT`, `MI.HELLO/path-6018 BIOS.SUBS`, `MI.HELLO/path-603F TABLES.903C.OBJ`, `MI.HELLO/path-6078 UL`, `MI.HELLO/path-6080 II`, `MI.HELLO/path-6088 FL`, `MI.HELLO/path-6090 WII`, `MI.HELLO/path-6392 CREATE`, `MI.HELLO/path-639E STD.SUBS.OBJ`, `MI.HELLO/path-63B0 DNGDRAW.OBJ`, `MI.HELLO/path-63C1 UPDATE.OBJ`, `MI.HELLO/path-63D1 SHAPES`, `MI.HELLO/path-63DB ULTIMA.II.OBJ`, `MI.HELLO/path-640E PIC.OUT`, `MI.HELLO/path-641B PIC.OUT`, `MI.HELLO/path-6428 PIC.OUT`, `MI.HELLO/path-6495 PIC.TWN`, `MI.HELLO/path-64A2 PIC.TWN`, `MI.HELLO/path-64AF PIC.TWN`, `MI.HELLO/path-651E PIC.CAS`, `MI.HELLO/path-652B PIC.CAS`, `MI.HELLO/path-6538 PIC.CAS`, `MI.HELLO/path-659F PIC.DNG`, `MI.HELLO/path-65AC PIC.DNG`, `MI.HELLO/path-65B9 PIC.DNG`, `MI.HELLO/path-662A PIC.SPA`, `MI.HELLO/path-6637 PIC.SPA`, `MI.HELLO/path-6644 PIC.SPA`, `MI.HELLO/path-66B6 PIC.MIN`, `MI.HELLO/path-66C3 PIC.MIN`, `MI.HELLO/path-66D0 PIC.MIN`, `CREATE/path-6006 /U2/PLY`, `CREATE/path-604C PLAYER`, `CREATE/path-651A PLAYER`, `CREATE/path-656D /U2`, `CREATE/path-657B MI.HELLO`, `BIOS.SUBS/path-9BE6 /U2/PLY`, `BIOS.SUBS/path-9C22 /U2/SPACE`, `ULTIMA.II.OBJ/path-5012 PLAYER`, `ULTIMA.II.OBJ/path-674A M/AP.FF`, `ULTIMA.II.OBJ/path-6755 M/ON.FF`, `ULTIMA.II.OBJ/path-6772 TLK.FF`, `ULTIMA.II.OBJ/path-67A8 M/AP.FF`, `ULTIMA.II.OBJ/path-67B7 M/ON.FF`, `ULTIMA.II.OBJ/path-67C6 PLAYER`, `ULTIMA.II.OBJ/path-6A0F PLAYER`, `ULTIMA.II.OBJ/path-7062 END`, `ULTIMA.II.OBJ/path-76E8 MONSTERS.`, `ULTIMA.II.OBJ/path-7759 MONSTERS.`, `ULTIMA.II.OBJ/path-7A69 SHAPES`, `ULTIMA.II.OBJ/path-7A9A PLAYER`, `ULTIMA.II.OBJ/path-7B2F STARS.OBJ`, `ULTIMA.II.OBJ/path-7B5E DNGDRAW.OBJ`, `PLY/STARS.OBJ/path-9011 /U2/PLY`, `PLY/STARS.OBJ/path-9053 /U2/SPACE`, `PLY/END/path-898F M/AP.30`

**logo** (5)

`UL/asset`, `II/asset`, `FL/asset`, `WII/asset`, `MI.HELLO/asset`

**native** (145)

`MI.HELLO/637A`, `MI.HELLO/674C`, `MI.HELLO/677B`, `MI.HELLO/678E`, `MI.HELLO/679C`, `MI.HELLO/67AE`, `MI.HELLO/67B1`, `CREATE/60A9`, `CREATE/62FE`, `CREATE/6327`, `CREATE/6359`, `CREATE/637F`, `CREATE/63A7`, `CREATE/63D3`, `CREATE/6410`, `CREATE/6439`, `CREATE/6462`, `CREATE/648D`, `CREATE/64D6`, `CREATE/64EB`, `CREATE/659B`, `CREATE/65BF`, `CREATE/65D2`, `CREATE/65E0`, `CREATE/65F2`, `CREATE/65F5`, `CREATE/661F`, `STD.SUBS.OBJ/4094`, `STD.SUBS.OBJ/40F8`, `STD.SUBS.OBJ/4116`, `STD.SUBS.OBJ/4516`, `STD.SUBS.OBJ/4538`, `STD.SUBS.OBJ/4555`, `STD.SUBS.OBJ/456F`, `STD.SUBS.OBJ/458C`, `STD.SUBS.OBJ/45A3`, `BIOS.SUBS/98C7`, `BIOS.SUBS/98EE`, `BIOS.SUBS/9A36`, `BIOS.SUBS/9A6D`, `BIOS.SUBS/9C6E`, `BIOS.SUBS/9C76`, `BIOS.SUBS/9C81`, `BIOS.SUBS/9C8C`, `BIOS.SUBS/9C95`, `BIOS.SUBS/9CA6`, `BIOS.SUBS/9CAE`, `BIOS.SUBS/9CB9`, `BIOS.SUBS/9CC1`, `BIOS.SUBS/9CCC`, `BIOS.SUBS/9CD7`, `BIOS.SUBS/9D23`, `BIOS.SUBS/9D56`, `BIOS.SUBS/9DF8`, `BIOS.SUBS/9E02`, `BIOS.SUBS/9E0A`, `BIOS.SUBS/9E24`, `BIOS.SUBS/9E29`, `BIOS.SUBS/9E2C`, `BIOS.SUBS/9E31`, `BIOS.SUBS/9E3A`, `BIOS.SUBS/9E3F`, `BIOS.SUBS/9E48`, `BIOS.SUBS/9E60`, `BIOS.SUBS/9E76`, `BIOS.SUBS/9E8D`, `BIOS.SUBS/9EA0`, `BIOS.SUBS/9EB7`, `BIOS.SUBS/9ECB`, `BIOS.SUBS/9F2D`, `BIOS.SUBS/9F89`, `BIOS.SUBS/9F97`, `BIOS.SUBS/9F9C`, `BIOS.SUBS/9FC9`, `BIOS.SUBS/9FD6`, `BIOS.SUBS/9FDB`, `BIOS.SUBS/9FF6`, `BIOS.SUBS/9FF9`, `BIOS.SUBS/9FFC`, `BIOS.SUBS/9FFF`, `BIOS.SUBS/A004`, `BIOS.SUBS/A01D`, `BIOS.SUBS/A022`, `BIOS.SUBS/A025`, `BIOS.SUBS/A028`, `BIOS.SUBS/A02B`, `BIOS.SUBS/A030`, `BIOS.SUBS/A033`, `BIOS.SUBS/A045`, `BIOS.SUBS/A053`, `BIOS.SUBS/A058`, `BIOS.SUBS/A077`, `BIOS.SUBS/A085`, `BIOS.SUBS/A08A`, `BIOS.SUBS/A0B4`, `ULTIMA.II.OBJ/526C`, `ULTIMA.II.OBJ/543D`, `ULTIMA.II.OBJ/5B0B`, `ULTIMA.II.OBJ/5C2A`, `ULTIMA.II.OBJ/5D2F`, `ULTIMA.II.OBJ/5DB6`, `ULTIMA.II.OBJ/5E03`, `ULTIMA.II.OBJ/5E8A`, `ULTIMA.II.OBJ/5EA0`, `ULTIMA.II.OBJ/5F09`, `ULTIMA.II.OBJ/5FBF`, `ULTIMA.II.OBJ/5FD5`, `ULTIMA.II.OBJ/609F`, `ULTIMA.II.OBJ/630C`, `ULTIMA.II.OBJ/632C`, `ULTIMA.II.OBJ/634D`, `ULTIMA.II.OBJ/6352`, `ULTIMA.II.OBJ/6427`, `ULTIMA.II.OBJ/642F`, `ULTIMA.II.OBJ/644E`, `ULTIMA.II.OBJ/646F`, `ULTIMA.II.OBJ/6474`, `ULTIMA.II.OBJ/64E9`, `ULTIMA.II.OBJ/650E`, `ULTIMA.II.OBJ/6513`, `ULTIMA.II.OBJ/656C`, `ULTIMA.II.OBJ/6571`, `ULTIMA.II.OBJ/712C`, `ULTIMA.II.OBJ/715C`, `ULTIMA.II.OBJ/723C`, `ULTIMA.II.OBJ/726A`, `ULTIMA.II.OBJ/72B1`, `ULTIMA.II.OBJ/7409`, `ULTIMA.II.OBJ/7A41`, `ULTIMA.II.OBJ/7D7D`, `ULTIMA.II.OBJ/7E00`, `ULTIMA.II.OBJ/8028`, `ULTIMA.II.OBJ/80B8`, `ULTIMA.II.OBJ/81B4`, `ULTIMA.II.OBJ/8387`, `ULTIMA.II.OBJ/83CC`, `ULTIMA.II.OBJ/842F`, `ULTIMA.II.OBJ/8594`, `ULTIMA.II.OBJ/8671`, `ULTIMA.II.OBJ/867A`, `PLY/STARS.OBJ/8DE0`, `PLY/STARS.OBJ/8DF6`, `PLY/STARS.OBJ/8E06`, `PLY/STARS.OBJ/8E16`, `PLY/STARS.OBJ/8E26`

**opaque** (16)

`PLY/TLK.03/tail`, `PLY/TLK.11/tail`, `PLY/TLK.21/tail`, `PLY/TLK.22/tail`, `PLY/TLK.31/tail`, `PLY/TLK.32/tail`, `PLY/TLK.33/tail`, `PLY/TLK.41/tail`, `SPACE/TLK.32/tail`, `SPACE/TLK.41/tail`, `SPACE/TLK.61/tail`, `SPACE/TLK.71/tail`, `SPACE/TLK.81/tail`, `SPACE/TLK.82/tail`, `SPACE/TLK.92/tail`, `SPACE/TLK.93/tail`

**scene** (4)

`PIC.OUT/asset`, `PIC.DNG/asset`, `PIC.MIN/asset`, `PIC.SPA/asset`

**tile** (121)

`PLY/M/AP.03/4-2 I`, `PLY/M/AP.03/8-2 I`, `PLY/M/AP.03/4-6 I`, `PLY/M/AP.03/8-6 I`, `PLY/M/AP.03/22-7 I`, `PLY/M/AP.03/41-7 I`, `PLY/M/AP.03/4-10 I`, `PLY/M/AP.03/12-17 I`, `PLY/M/AP.03/15-25 Q`, `PLY/M/AP.03/20-25 QQ`, `PLY/M/AP.03/26-25 Q`, `PLY/M/AP.03/55-50 I`, `PLY/M/AP.03/51-56 I`, `PLY/M/AP.21/16-15 O`, `PLY/M/AP.22/31-31 L`, `PLY/M/AP.22/32-32 B`, `PLY/M/AP.23/14-13 I`, `PLY/M/AP.23/20-26 I`, `PLY/M/AP.23/31-31 L`, `PLY/M/AP.23/32-32 B`, `PLY/M/AP.23/14-39 I`, `PLY/M/AP.23/14-43 I`, `PLY/M/AP.23/18-43 I`, `PLY/M/AP.23/14-47 I`, `PLY/M/AP.23/18-47 I`, `PLY/M/AP.23/18-51 I`, `PLY/M/AP.31/17-15 I`, `PLY/M/AP.31/42-17 I`, `PLY/M/AP.31/49-17 I`, `PLY/M/AP.31/59-21 I`, `PLY/M/AP.31/21-26 I`, `PLY/M/AP.32/9-1 I  I`, `PLY/M/AP.32/34-1 I`, `PLY/M/AP.32/42-1 I`, `PLY/M/AP.32/55-2 I`, `PLY/M/AP.32/59-2 I`, `PLY/M/AP.32/12-4 I`, `PLY/M/AP.32/55-6 I`, `PLY/M/AP.32/59-6 I`, `PLY/M/AP.32/12-7 I I`, `PLY/M/AP.32/55-10 I`, `PLY/M/AP.32/59-10 I`, `PLY/M/AP.32/51-15 I`, `PLY/M/AP.32/49-28 I`, `PLY/M/AP.32/9-46 I`, `PLY/M/AP.32/13-46 I`, `PLY/M/AP.32/9-50 I`, `PLY/M/AP.32/13-50 I`, `PLY/M/AP.32/53-50 I`, `PLY/M/AP.32/9-54 I`, `PLY/M/AP.33/14-13 I`, `PLY/M/AP.33/20-26 I`, `PLY/M/AP.33/31-31 L`, `PLY/M/AP.33/32-32 B`, `PLY/M/AP.33/14-39 I`, `PLY/M/AP.33/14-43 I`, `PLY/M/AP.33/18-43 I`, `PLY/M/AP.33/14-47 I`, `PLY/M/AP.33/18-47 I`, `PLY/M/AP.33/18-51 I`, `PLY/M/AP.41/14-6 I`, `PLY/M/AP.41/25-6 I`, `PLY/M/AP.41/24-14 I`, `PLY/M/AP.41/5-21 I`, `SPACE/M/AP.32/31-31 L`, `SPACE/M/AP.32/32-32 B`, `SPACE/M/AP.41/5-11 I`, `SPACE/M/AP.41/10-11 I`, `SPACE/M/AP.41/37-38 I`, `SPACE/M/AP.61/10-5 I  I`, `SPACE/M/AP.61/39-10 I`, `SPACE/M/AP.61/9-11 I`, `SPACE/M/AP.61/14-11 I`, `SPACE/M/AP.61/23-16 I`, `SPACE/M/AP.61/31-28 II`, `SPACE/M/AP.61/5-49 I`, `SPACE/M/AP.61/18-49 I`, `SPACE/M/AP.71/45-5 I`, `SPACE/M/AP.71/50-7 I`, `SPACE/M/AP.71/22-42 I`, `SPACE/M/AP.71/16-44 I`, `SPACE/M/AP.71/33-48 I`, `SPACE/M/AP.71/16-52 I`, `SPACE/M/AP.81/31-31 A`, `SPACE/M/AP.81/32-32 M`, `SPACE/M/AP.82/31-31 L`, `SPACE/M/AP.82/32-32 B`, `SPACE/M/AP.82/55-55 I`, `SPACE/M/AP.82/55-57 I`, `SPACE/M/AP.92/29-2 I`, `SPACE/M/AP.92/34-2 I`, `SPACE/M/AP.92/0-31 I`, `SPACE/M/AP.92/31-31 P`, `SPACE/M/AP.92/63-31 I`, `SPACE/M/AP.92/0-32 I`, `SPACE/M/AP.92/32-32 O`, `SPACE/M/AP.92/63-32 I`, `SPACE/M/AP.92/45-45 I`, `SPACE/M/AP.92/57-45 I`, `SPACE/M/AP.92/55-48 I`, `SPACE/M/AP.92/59-53 I`, `SPACE/M/AP.92/8-58 I`, `SPACE/M/AP.92/18-58 I`, `SPACE/M/AP.93/30-4 I  I`, `SPACE/M/AP.93/10-7 I`, `SPACE/M/AP.93/53-7 I`, `SPACE/M/AP.93/4-10 I`, `SPACE/M/AP.93/15-12 O`, `SPACE/M/AP.93/47-12 Y`, `SPACE/M/AP.93/16-13 Z`, `SPACE/M/AP.93/48-13 M`, `SPACE/M/AP.93/4-14 I`, `SPACE/M/AP.93/8-14 I`, `SPACE/M/AP.93/4-18 I`, `SPACE/M/AP.93/8-18 I`, `SPACE/M/AP.93/31-18 D`, `SPACE/M/AP.93/32-19 I`, `SPACE/M/AP.93/18-21 A`, `SPACE/M/AP.93/44-21 A`, `SPACE/M/AP.93/19-22 N`, `SPACE/M/AP.93/45-22 S`

**unused** (1)

`PIC.RUS/asset`

## 예상 용량

글꼴 548자, 4384바이트. 전체 메시지와 색인 15588바이트. 그림 전용 글자 0자.
메모리 배치와 임시 공간은 검토 후 실제 링크로 확인합니다. 문구 승인은 용량 부족 시 대안에 대한 승인을 포함하지 않습니다.
