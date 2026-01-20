// ================== Provider ======================
// 게임의 모든 상태와 로직을 관리하는 Provider 클래스
// ChangeNotifier를 상속받아 상태 변경 시 UI에 알림

import 'dart:async';

import 'package:flutter/cupertino.dart';

class GameProvider extends ChangeNotifier{
  // ============= 게임 상태 변수들 =============

  // 새의 Y축 위치(-1 : 화면 최상단, 0: 중앙, 1: 화면 최하단)
  double birdY = 0;

  // 중력 계산을 위한 시간 변수(초 단위)
double time = 0;

  // 새의 현재 높이(물리 계산용)
double height = 0;

// 점프 시작 시점의 새 높이(초기값 저장)
double initialHeight = 0;

// 게임 시작 여부(true:게임 진행 중, false : 대기중)
bool gameStarted = false;

// 현재 점수(장애물을 통과할 때마다 1씩 증가)
int score = 0;

// 장애물 X축 위치(2: 화면 오른쪽 끝, -2 : 화면 왼쪽 끝)
double  barrierX = 2;

// 장애물의 높이(픽셀 단위)
double barrierHeight = 200;

// 게임 루프를 실행하는 타이머 객체
Timer? _timer;

// ============= 게임 메서드들 =============
// 게임을 시작하는 메서드
// 50ms마다 게임 상태를 업데이트하는 타이머 시작
  void startGame() {
    gameStarted = true;
    gameTime = 0;
    // TODO: gameTime을 0으로 초기화하세요

    _timer = Timer.periodic(Duration(milliseconds: 50), (timer) {
      gameTime += 0.05;
      // TODO: 목표 시간에 도달했는지 체크하세요
      // 힌트: gameTime >= targetTime 이면 stopGame()을 호출하고 return
      if(gameTime >= targetTime) {
        stopGame();
        return;
      }

      // TODO: 목표 점수에 도달했는지 체크하세요
      // 힌트: score >= targetScore 이면 stopGame()을 호출하고 return
      if(score >= targetScore) {
        stopGame();
        return;
      }

      // TODO: 꾹 누르기 로직 구현
      // 힌트 1: if (isHolding) { ... } else { ... } 구조 사용
      // 힌트 2: isHolding이 true일 때:
      //   - birdY > -0.9 이면 birdY -= 0.03 으로 상승
      //   - 그렇지 않으면 birdY = -0.9 로 최대 높이 유지
      //   - time = 0, initialHeight = birdY 로 물리 초기화
      // 힌트 3: isHolding이 false일 때:
      //   - 기존 중력 로직 사용 (time += 0.04, height 계산, birdY 업데이트)
      if(isHolding){
        if(birdY > 0.9) {
          birdY -= 0.03;
        } else {
          birdY = -0.9;
          time = 0;
          initialHeight = birdY;
        }
      } else {
        time += 0.04;
        height = initialHeight - 4.9 * time * time;
        birdY = initialHeight - height;

      }


      // 장애물 이동
      if (barrierX < -2) {
        barrierX = 2.5;

        // TODO: 중복 점수 방지 로직 추가
        // 힌트: hasPassedBarrier가 false일 때만 score를 증가시키고
        //       hasPassedBarrier를 true로 설정하세요
        if(!hasPassedBarrier) {
          score++;
          hasPassedBarrier = true;
        }

      } else {
        barrierX -= 0.05;

        // TODO: 장애물이 화면 중앙을 지나가면 통과 플래그 리셋
        // 힌트: barrierX < 0 이고 hasPassedBarrier가 true이면
        //       hasPassedBarrier를 false로 설정하세요
        if(barrierX < 0 && hasPassedBarrier){
          hasPassedBarrier = false;
        }
      }

      // TODO: 충돌 체크 메서드 호출
      // 힌트: _checkCollision(); 을 호출하세요
      _checkGameOver();
      notifyListeners();

      if (_checkGameOver()) {
        stopGame();
      }
    });
  }

  /*
    void startGame() {
    gameStarted = true;

    _timer = Timer.periodic(Duration(milliseconds: 50), (timer) {
      time += 0.04;

      height = initialHeight - 4.9 * time * time;

      // 점프 시작 시점의 새 높이(초기값 저장)
      // 물리 공식으로 높이 계산한 height 사용
      birdY = initialHeight - height;

      if(barrierX < -2) {
        barrierX = 2.5; // 오른쪽 끝으로 리셋
        score++; // 장애물 피할 때마다 점수 증가
      } else {
        barrierX = barrierX - 0.05; // 장애물 왼쪽으로 지나가는 듯한 이동 처리
      }

      notifyListeners();
      if(_checkGameOver()){
        stopGame(); // 게임 중지
        resetGame();
      };
    });
  }
   */

// 새를 점프시키는 메서드
// 화면을 탭 할 때마다 호출됨
void jump() {
    time = 0;
    initialHeight = birdY;
    notifyListeners();
}

// 게임 오버 조건을 체크하는 메서드
// @return true : 게임 오버 false : 계속 진행
bool _checkGameOver() {
    if(birdY > 1.0 || birdY < -1.0) return true;
    if(barrierX < 0.2 && barrierX > -0.2){
      if(birdY < -0.3 || birdY > 0.3) return true;
    }
  return false; // 게임 계속 진행
}

// 게임을 중지하는 메서드
// 타이머를 멈추고 게임 시작 상태를 false로 변경
  void stopGame() {
    _timer?.cancel();
    gameStarted = false;

    // TODO: isHolding을 false로 설정하세요
    isHolding = false;

    notifyListeners();
  }


  // 게임을 처음 상태로 리셋하는 메서드
// 게임 종료 후 다시 시작할 때 호출됨
  void resetGame() {
    birdY = 0;
    time = 0;
    height = 0;
    initialHeight = 0;
    gameStarted = false;
    score = 0;
    barrierX = 2;

    // TODO: 추가된 변수들도 리셋하세요
    // 힌트: isHolding, gameTime, hasPassedBarrier, wasColliding을
    //       모두 초기값(false 또는 0)으로 설정하세요
    isHolding = false;
    gameTime = 0;
    hasPassedBarrier = false;
    wasColliding = false;

    notifyListeners();
  }

// 화면을 꾹 누르고 있는지 여부
  bool isHolding = false;

  // 게임 시작 후 경과 시간(초)
  double gameTime = 0;

  // 목표 시간 (초) = 이 시간에 도달하면 게임 종료
final double targetTime = 60.0;

// 목표 점수 - 이 점수에 도달하면 게임 종료
final int targetScore = 20;

// 장애물 통과 여부 체크 (중복 점수 방지)
bool hasPassedBarrier = false;

// 이전 프레임에서 충돌 상태였는가 (중복 감전 방지)
bool wasColliding = false;


// 꾹 누르기 시작
void startHolding(){
  isHolding = true;
  time = 0;
  initialHeight = birdY;
}

// 꾹 누르기 종료
  void stopHolding(){
    isHolding = false;
    time = 0;
    initialHeight = birdY;
  }

  // 남은 시간(초)
double get remainingTime => targetTime - gameTime;

// 남은 점수 (목표까지)
int get remainingScore => targetScore - score;


// TODO: _checkCollision() 메서드를 작성하세요
//
// 구현 조건:
// 1. 장애물이 새 근처에 있을 때만 체크 (barrierX < 0.2 && barrierX > -0.2)
// 2. 새가 장애물과 충돌했는지 확인 (birdY < -0.3 || birdY > 0.3)
// 3. 이전에 충돌 상태가 아니었다면 (!wasColliding) 점수 감소
// 4. 점수는 0 미만으로 떨어지지 않도록 처리
// 5. wasColliding 플래그를 적절히 업데이트
//
// 힌트: 아래 구조를 참고하세요
void _checkCollision() {
  if (barrierX < 0.2 && barrierX > -0.2) {
    if (birdY < -0.3 || birdY > 0.3) {
      if (!wasColliding) {
        score --;
        if(score < 0){
          score = 0;
        }
        wasColliding = true;
      }
    } else {
      wasColliding = false;
    }
  } else {
    wasColliding = false;
  }
}



}