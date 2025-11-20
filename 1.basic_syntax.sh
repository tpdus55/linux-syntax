#[쉘(리눅스) 프로그래밍 명령어]

#현재 위치 경로를 출력
pwd

#현재 위치에서 파일 및 폴더 목록 조회
ls

#목록조회 자세히
ls -l

#목록조회 자세히, 숨김파일까지
ls -al

#목록조회 자세히, 숨김파일까지, 오래된 순 정렬
ls -alrt

#디렉토리(폴더) 생성
mkdir saeyeon_dir

#특정 디렉토리로 이동
cd saeyeon_dir

#상위 디렉토리로 이동(cd ../도 사용가능)
cd ..

#루트 디렉토리로 이동(최상위 디렉토리)
cd /

#직전 디렉토리로 이동
cd -

#홈 경로(/home/본인계정폴더)로 이동
cd

#상대경로와 절대경로
#상대경로 : cd ../../ -> 원하는 곳으로 이동가능
#절대경로 : cd /home

#파일내용을 터미널 창에 출력하기
cat first_file.txt

#파일내용 편집기로 열기 : nano, vi
nano first_file.txt
vi first_file.txt

#파일내용 상위 10줄 출력하기
head 파일명

#파일내용 하위 10줄 출력
tail 파일명

#파일내용 하위 n줄 출력
tail -숫자 파일명

#파일내용 실시간 조회
tail -f 파일명

#도스키(화살표) 위/아래를 통해 이전명령어 조회 가능
#history를 통해 이전에 실행했던 명령어 모두 조회
#clear를 통해 터미널창에 보이는 명령어 내역 모두 지우기(history는 남아있음)
#Ctrl+c 를 통해 입력중인 명령어 취소
#d가 붙어있으면 디렉토리

#파일 삭제 명령어. -f 옵션을 통해 묻지않고 삭제.
rm 파일명

#폴더째 삭제
rm -r 폴더명

#터미널 창에 입력한 문자열을 출력
echo "hello world"

#echo를 통해 파일에 내용 입력 가능
# > : 덮어쓰기, >> : 추가모드 
echo "hello world" > second_file.txt

#복사명령어(폴더 복사시에는 -r옵션)
#cp 복사대상 복사될 파일명
cp first_file.txt first_file_copy.txt

#파일이동명령어
mv 이동대상파일 경로/이동될파일명
#현재폴더에서 파일명 변경
mv second_file.txt ./third_file.txt
#상위폴더로 파일 이동
mv second_file.txt ../

#grep : 파일 내에서 문자열 찾기
#r: 디렉토리 내에서 , n: 라인수 출력 ,i: 대소문자구분 없이 
# grep -rni 명령어 . 많이 사용
grep -rni "hello" .

#find: 이름으로 파일 또는 디렉토리 찾기
#* = all(모든 것을 뜻함) -> *. -> 끝나는 , .* -> 시작하는
find . -name "*.txt"
find . -type f 

#find와 grep의 혼용
#args = input 값 
# | xargs를 통해 왼쪽 실행문의 결과값을 오른쪽의 실행문의 input 값으로 전달
find . -name "*.txt" | xargs grep -rni "hello"
find . -name "*.txt" -exec grep -rni "hello" {} \; #위 코드랑 같은 코드 

#타입은 file인 파일중에 이름이 first로 시작하는 파일을 찾아,
#그 파일들 안에 hello라는 키워드가 들어가있는 문장 찾아라
find . -type f -name "first*" | xargs grep -rni "hello"

#리눅스에서 사용자와 그룹 파트내용이 면접에서도 많이 나오는 내용임!!!******
#새로운 계정 생성 -> root 계정의 권한 필요
#1. 리눅스에는 root와 그 외 계정으로 구성
#2. 리눅스에는 root계정의 권한이 필요한 경우가 있음
#3-1. root 계정의 권한을 빌리기만 3-2. root계정으로 전환
#4-1. 권한을 빌릴때는 내 계정의 비밀번호 4-2. root 계정으로 전환 root 계정의 비밀번호 : su -
#warning은 경고창 -> 작동은 가능함


