# 1.6 버전을 docker hub에 push 한 후에 render.com에 1.6버전으로 재배포해보세요.

# docker run --name st_app4 --env-file=.env -p 8504:8501 -v .:/app -d st_app:1.4
# 마지막으로 한번 더 build 완료 후
# docker build -t st_app:1.5 .

# tag를 레지스트리(id)/레포지토리:버전명 으로 바꿔서 
# docker tag st_app:1.5 kimyeonji3/st_app:1.5
# docker images

# 원격 dockerhub에 최종 변경사항 push
# docker push kimyeonji3/st_app:1.5




# 지지난주에 배포했던 streamlit 프로젝트를 이미지에 담아보세요. 
# run 명령어로 띄워보세요.
# 2시 30분까지

# 빌드: docker build -t st_app:1.1 .
# 실행: docker run --name st_app --env-file=.env -d -p 8501:8501 st_app:1.1
# docker build --build-arg MY_NAME=빌드 -t st_app:1.3 . 
# alpine 이라는 태그가 붙어있는 이미지는 경량화 리눅스버전입니다.
# mac에서는 slim 버전을 사용하세요
# FROM 원본이미지명 - 파이썬 이미지
FROM python:3.11-alpine 

# app이라는 폴더를 만들고 cd app을 하는 의미
WORKDIR /app
# COPY . 컨테이너 안의 경로
COPY . /app

# 빌드시에 넘겨줄 환경변수는 ARG로 작성
ARG MY_NAME
ARG TEST

RUN echo "BUILD ARGS: $MY_NAME ON $TEST"
# RUN pip install -r requirements.txt
RUN pip install -r requirements.txt

# docker history/inspect 이미지명 으로 확인만 되지, 실제로 10000포트로 돌려주진 않습니다.
EXPOSE 8501

# 실행시에 넘겨줄 환경변수
ENV MY_NAME=${MY_NAME}
# CMD ["streamlit", "run", "app.py"]
# WORKDIR 이라는 명령어로 이미 커서의 위치를 /app으로 옮겼으므로
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]