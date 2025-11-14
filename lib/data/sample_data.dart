import '../models/guide.dart';
import '../models/org.dart';

/// 샘플 카테고리 상수
class KCategory {
  static const housing = '주거';
  static const jobs = '일자리';
  static const grants = '지원금';
  static const life = '생활·금융';
  static const legal = '법률';
}

final sampleGuides = <Guide>[
  Guide(
    id: 'g1',
    category: KCategory.housing,
    title: '자립정착금(기초 정착 지원)',
    summary: '퇴소 초기 정착에 필요한 비용 지원. 대상/신청/서류 한눈에.',
    description: '■ 대상: 보호종료아동(자립준비청년)\n'
        '■ 지원: 초기 정착 비용(지자체별 상이)\n'
        '■ 신청: 주민센터 방문 또는 지자체 안내에 따름\n'
        '■ 준비서류: 신분증, 신청서 등(지역별 상이)',
    checklist: [
      '신분증 준비',
      '주민센터(거주지) 위치 확인',
      '신청서 양식 확인/작성',
      '방문 접수 및 확인 전화',
    ],
    orgTags: [KCategory.housing, KCategory.grants],
  ),
  Guide(
    id: 'g2',
    category: KCategory.grants,
    title: '자립수당',
    summary: '자립준비청년의 생활안정 지원(월 정기 지원).',
    description: '■ 대상: 일정 요건의 자립준비청년\n'
        '■ 지원: 월 정기 지원(금액/요건은 정책에 따라 변동 가능)\n'
        '■ 신청: 복지로/주민센터, 필요서류 확인',
    checklist: [
      '본인 계좌 준비',
      '요건 확인(연령/소득 등)',
      '온라인/오프라인 신청',
      '지급시기 확인',
    ],
    orgTags: [KCategory.grants, KCategory.life],
  ),
  Guide(
    id: 'g3',
    category: KCategory.jobs,
    title: '직업훈련(국비) 안내',
    summary: '기초기술·취업연계 훈련 찾기. 가까운 기관과 과정 탐색.',
    description: '■ 내용: 기초 직무역량부터 자격증 과정까지\n'
        '■ 비용: 국비/지자체 지원 과정 우선 탐색\n'
        '■ 절차: 과정 검색 → 상담 → 접수 → 수강',
    checklist: [
      '관심 직무 정하기',
      '훈련기관/과정 검색',
      '상담 예약',
      '접수/수강 시작',
    ],
    orgTags: [KCategory.jobs],
  ),
  Guide(
    id: 'g4',
    category: KCategory.life,
    title: '월세·생활비 예산 가이드',
    summary: '1인 기준 예산 비율과 지출 체크 팁.',
    description: '■ 권장 비율(예시): 주거 30~40%, 식비 20%, 통신/교통 10~15%, 저축 10%+\n'
        '■ 주의: 첫 계약 시 보증금/수수료/관리비 확인 필수',
    checklist: [
      '월 고정비 목록화',
      '생활비 상한선 정하기',
      '비상금(최소 한 달치) 마련',
      '가계부 한 달 기록',
    ],
    orgTags: [KCategory.life, KCategory.housing],
  ),
  Guide(
    id: 'g5',
    category: KCategory.legal,
    title: '고금리·사기 대출 주의',
    summary: '고금리 유도/보이스피싱 경계 신호와 대처.',
    description: '■ 경고 신호: 선입금 요구, 급박한 대출 권유, 신분증/계좌 비대면 공유 요구 등\n'
        '■ 대처: 즉시 통화 종료, 가족/기관 문의, 공식 채널 재확인',
    checklist: [
      '대출 제안 문구 캡처/기록',
      '공식 고객센터 재확인',
      '피해 의심 시 즉시 신고',
    ],
    orgTags: [KCategory.legal, KCategory.life],
  ),
];

final sampleOrgs = <Org>[
  Org(
    id: 'o1',
    name: '○○구 주민센터',
    phone: '02-1234-5678',
    address: '서울 ○○구 ○○로 12',
    tags: [KCategory.housing, KCategory.grants, KCategory.life],
  ),
  Org(
    id: 'o2',
    name: '청년일자리센터',
    phone: '02-2222-3333',
    address: '서울 △△구 △△로 99',
    tags: [KCategory.jobs],
  ),
  Org(
    id: 'o3',
    name: '자립지원센터',
    phone: '02-9876-5432',
    address: '경기 ○○시 ○○동 100',
    tags: [
      KCategory.housing,
      KCategory.grants,
      KCategory.life,
      KCategory.legal
    ],
  ),
];
