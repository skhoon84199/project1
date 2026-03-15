import 'package:flutter/material.dart';
import 'bookmarks_screen.dart';

class RoadmapScreen extends StatefulWidget {
  const RoadmapScreen({super.key});

  @override
  State<RoadmapScreen> createState() => _RoadmapScreenState();
}

class _RoadmapScreenState extends State<RoadmapScreen> {
  final ScrollController _scrollController = ScrollController();

  // 각 Step 카드의 위치 저장용 key
  final step1Key = GlobalKey();
  final step2Key = GlobalKey();
  final step3Key = GlobalKey();
  final step4Key = GlobalKey();
  final step5Key = GlobalKey();

  // 특정 key로 스크롤 이동하는 함수
  void scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;

    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('추천 로드맵'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_outline),
            tooltip: '북마크',
            onPressed: () {
              Navigator.pushNamed(context, BookmarksScreen.routeName);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Step 버튼들
            _RoadmapHeader(
              onStepTap: (index) {
                switch (index) {
                  case 0:
                    scrollTo(step1Key);
                    break;
                  case 1:
                    scrollTo(step2Key);
                    break;
                  case 2:
                    scrollTo(step3Key);
                    break;
                  case 3:
                    scrollTo(step4Key);
                    break;
                  case 4:
                    scrollTo(step5Key);
                    break;
                }
              },
            ),

            const SizedBox(height: 20),

            // STEP 1
            _StepCard(
              key: step1Key,
              icon: Icons.safety_check,
              iconColor: Color(0xff4C84F7),
              title: 'Step 1. 퇴소 직후 (0~6개월)\n조금씩 안정으로 걸어가는 시간',
              items: [
                '지낼 곳부터 차분히 준비해요',
                ' - 자립지원주택, 체험홈, 공공임대, 쉐어하우스 등 내가 당장 머물 수 있는 안전한 공간 찾기',
                '생활을 꾸려갈 힘을 마련해요',
                ' - 자립정착금, 주거비, 생활·의료 지원 등 내 삶을 지탱해 줄 기반 챙기기',
                '하루를 편안하게 만드는 루틴 만들기',
                ' - 식사, 수면, 건강검진, 나만의 통장과 체크카드 만들기 같은 작은 정돈들',
              ],
            ),

            const SizedBox(height: 20),

            // STEP 2
            _StepCard(
              key: step2Key,
              icon: Icons.foundation,
              iconColor: Color(0xff2EAD6F),
              title: 'Step 2. 6개월~2년\n내 기반을 차근차근 쌓는 시기',
              items: [
                '나에게 맞는 길을 천천히 살펴보기',
                ' - 기술직, IT·개발, 사무·서비스, 요리·미용 등 여러 길을 가볍게 경험하며 적성 찾기',
                '배움과 자격을 통해 나를 키우기',
                ' - 국비 교육, K-디지털, 직업훈련원 등 부담을 줄여주는 교육 먼저 활용하기',
                '돈과 마음이 한결 편안해지는 금융 습관',
                ' - 작은 비상금, 신용카드 사용 습관 점검, 신용점수 관리 시작하기',
              ],
            ),

            const SizedBox(height: 20),

            // STEP 3
            _StepCard(
              key: step3Key,
              icon: Icons.trending_up,
              iconColor: Color(0xffF6A600),
              title: 'Step 3. 2~5년차\n내 삶의 모양이 조금씩 자리 잡는 시기',
              items: [
                '경험이 쌓이며 안정도 함께 자라요',
                ' - 직장 경험 쌓기, 더 나은 커리어를 위한 준비, 업무 실력 키우기',
                '따뜻한 사람들을 곁에 두기',
                ' - 멘토, 동료, 자립지원센터 모임 등 내 마음이 편안한 관계 만들기',
                '안전한 보금자리 고민해 보기',
                ' - 장기 거주지, 청년 대출, 청약 등 현실적인 선택들 살펴보기',
              ],
            ),

            const SizedBox(height: 20),

            // STEP 4
            _StepCard(
              key: step4Key,
              icon: Icons.auto_graph,
              iconColor: Color(0xff9C27B0),
              title: 'Step 4. 5~10년차\n내 세계를 넓혀가는 확장의 시간',
              items: [
                '전문성을 조금 더 단단하게',
                ' - 자격증, 실력 성장, 승진·이직 등 커리어의 폭 넓히기',
                '나를 지켜주는 자산 만들기',
                ' - 저축과 생활비 조절, 작은 투자나 전세·보증금처럼 현실적인 기반 준비',
                '좋은 사람들과 연결을 넓혀가기',
                ' - 취향·직장·관심을 중심으로 신뢰 있는 관계들 키우기',
              ],
            ),

            const SizedBox(height: 20),

            // STEP 5
            _StepCard(
              key: step5Key,
              icon: Icons.celebration,
              iconColor: Color(0xffFF7043),
              title: 'Step 5. 10년 이후\n나만의 속도로 나만의 길을 만드는 단계',
              items: [
                '내가 원하는 방향으로 삶을 이끌어가기',
                ' - 프리랜서, 창업, 이직 등 “하고 싶은 일과 방식”을 중심에 두는 선택',
                '오래 머물 수 있는 안정 만들기',
                ' - 집, 장기 재정 계획, 마음이 편안해지는 생활 구조 만들기',
                '내가 걸어온 길을 누군가에게 건네기',
                ' - 후배 멘토링, 재능 나눔, 작은 기여 등 나다운 방식의 응원',
              ],
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// STEP 선택 Chips (Header)
class _RoadmapHeader extends StatelessWidget {
  final Function(int index) onStepTap;

  const _RoadmapHeader({required this.onStepTap});

  @override
  Widget build(BuildContext context) {
    final steps = ['안정', '기반', '성장', '확장', '완성'];

    return Center(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(steps.length, (i) {
            return GestureDetector(
              onTap: () => onStepTap(i),
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Step ${i + 1}: ${steps[i]}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// Step Card
class _StepCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final List<String> items;

  const _StepCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 26, color: iconColor),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    height: 1.4,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 14),
          ...items.map(
            (t) => Text(
              t,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
