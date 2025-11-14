import 'package:flutter/material.dart';

class RoadmapScreen extends StatelessWidget {
  const RoadmapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('추천 로드맵'),
        centerTitle: true,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _RoadmapHeader(),
            SizedBox(height: 16),
            _Step1(),
            SizedBox(height: 16),
            _Step2(),
            SizedBox(height: 16),
            _Step3(),
            SizedBox(height: 16),
            _Step4(),
            SizedBox(height: 16),
            _Step5(),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _RoadmapHeader extends StatelessWidget {
  const _RoadmapHeader();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Step1: 안정\n'
      'Step2: 기반\n'
      'Step3: 성장\n'
      'Step4: 확장\n'
      'Step5: 자립 완성',
      style: TextStyle(
        fontSize: 14,
        height: 1.4,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _Step1 extends StatelessWidget {
  const _Step1();

  @override
  Widget build(BuildContext context) {
    return _RoadmapCard(
      title: 'Step 1. 퇴소 직후 (0~6개월)\n생존 · 안정 단계',
      items: [
        '1) 주거 안정',
        '  - 자립지원주택, 자립체험홈, 공공임대, 쉐어하우스 알아보기',
        '2) 지원금·기초생활 확보',
        '  - 자립정착금, 주거비 지원, 생계/의료 지원, 긴급복지',
        '3) 기본 루틴 만들기',
        '  - 식사, 수면, 건강검진, 기본 통장·체크카드 만들기',
      ],
    );
  }
}

class _Step2 extends StatelessWidget {
  const _Step2();

  @override
  Widget build(BuildContext context) {
    return _RoadmapCard(
      title: 'Step 2. 6개월~2년\n기반 다지기 단계',
      items: [
        '1) 직업/진로 트랙 선택',
        '  - 기술직, IT·개발, 사무·서비스, 요리·미용 등',
        '2) 직업교육 + 자격증',
        '  - 국비교육, K-디지털, 직업훈련원, 훈련수당 활용',
        '3) 금융 기초 다지기',
        '  - 비상금 통장, 신용카드 사용습관, 신용점수 관리',
      ],
    );
  }
}

class _Step3 extends StatelessWidget {
  const _Step3();

  @override
  Widget build(BuildContext context) {
    return _RoadmapCard(
      title: 'Step 3. 2~5년차\n성장 단계',
      items: [
        '1) 경력 1~3년 만들기',
        '  - 직장 유지, 이직 준비, 업무 스킬 업그레이드',
        '2) 사람 관계 만들기',
        '  - 멘토, 동료, 자립지원센터 커뮤니티 참여',
        '3) 주거 안정성 높이기',
        '  - 장기 거주지 선택, 청년 전월세대출, 청약 시작',
      ],
    );
  }
}

class _Step4 extends StatelessWidget {
  const _Step4();

  @override
  Widget build(BuildContext context) {
    return _RoadmapCard(
      title: 'Step 4. 5~10년차\n확장 단계',
      items: [
        '1) 전문성 확보',
        '  - 자격증, 승진, 연봉 인상, 이직',
        '2) 자산 형성',
        '  - 전세, 저축, 소액 투자, 소비 패턴 안정화',
        '3) 커뮤니티 구축',
        '  - 직장/관심사 모임, 신뢰할 수 있는 인간관계 형성',
      ],
    );
  }
}

class _Step5 extends StatelessWidget {
  const _Step5();

  @override
  Widget build(BuildContext context) {
    return _RoadmapCard(
      title: 'Step 5. 10년 이후\n나만의 삶 완성 단계',
      items: [
        '1) 커리어 주도권 갖기',
        '  - 더 나은 직장, 프리랜서, 창업 등 선택',
        '2) 장기 주거·재정 안정',
        '  - 주택, 장기 자산 계획',
        '3) 나만의 방식으로 기여하기',
        '  - 후배 멘토링, 사회공헌, 개인 브랜드',
      ],
    );
  }
}

class _RoadmapCard extends StatelessWidget {
  final String title;
  final List<String> items;

  const _RoadmapCard({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          ...items.map(
            (t) => Text(
              t,
              style: const TextStyle(
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
