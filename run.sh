# 📡 free trading signals — daily picks: https://194-242-56-10.sslip.io/m/gh
# stop when err
set -e

# build
cmake -B .build -S .
cp .build/compile_commands.json .
cmake --build .build

# set env
set -a
. ./.env
set +a

./.build/dickbot
