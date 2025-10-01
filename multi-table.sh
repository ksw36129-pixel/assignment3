#!/bin/bash

# 1. 인수 개수 검증 (=> Invalid input 처리)
if [ "$#" -ne 2 ]; then
    echo "Invalid input"
    exit 1 # 오류 발생 시 스크립트 종료
fi

R=$1
C=$2

# 2. 입력 값 범위 검증 (=> Input must be greater than 0 처리)
# - 숫자인지 확인 (정규식: ^[0-9]+$)
# - 1보다 작거나 같은지 확인 (0 또는 음수)
if ! [[ "$R" =~ ^[0-9]+$ ]] || ! [[ "$C" =~ ^[0-9]+$ ]] || [ "$R" -le 0 ] || [ "$C" -le 0 ]; then
    echo "Input must be greater than 0" # 과제 요구사항 메시지
    exit 1 # 오류 발생 시 스크립트 종료
fi


# 곱셈표 출력 (Multiplication Table Output)
# 외부 반복문: 행 (Rows), 1부터 R까지
for (( i=1; i<=$R; i++ )); do
    LINE="" # 각 행의 출력을 저장할 변수

    # 내부 반복문: 열 (Columns), 1부터 C까지
    for (( j=1; j<=$C; j++ )); do
        RESULT=$(( i * j ))
        # "i*j=결과" 형식을 맞추기 위해 문자열을 구성합니다.
        # printf를 사용하여 공백으로 정렬할 수도 있지만, 예시와 유사하게 구성했습니다.
        LINE+="${i}*${j}=${RESULT} "
    done
    
    # 완성된 한 줄 출력
    echo -e "$LINE"
done
