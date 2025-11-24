#!/bin/bash

# ========================================================
# 脚本功能：一键配置 Ascend CANN 8.0 + MPICH 环境变量
# 使用方法：source env_setup.sh  (注意必须用 source，不要用 ./)
# ========================================================

echo ">>> 开始配置环境变量..."

# 1. 【清理区】防止与系统自带的旧版本库冲突
# --------------------------------------------------------
# 这里先置空 LD_LIBRARY_PATH，防止系统默认的 MPI 或旧版本 CANN 干扰
export LD_LIBRARY_PATH=""
export PYTHONPATH=""
echo "[1/5] 已清理旧的环境变量"


# 2. 【CANN 配置区】指定 HCCL 库位置
# --------------------------------------------------------
CANN_PATH="/home/s2025244046/Ascend/ascend-toolkit/latest"

# >>> 关键修改：直接指定 HCCL 库和头文件的绝对路径 <<<
export HCCL_HOME=${CANN_PATH}
export HCCL_LIB_PATH=${CANN_PATH}/lib64
export HCCL_INCLUDE_PATH=${CANN_PATH}/include

if [ -f "${CANN_PATH}/bin/setenv.bash" ]; then
    source ${CANN_PATH}/bin/setenv.bash
    echo "[2/5] 成功加载 CANN Toolkit: ${CANN_PATH}"
else
    echo "[错误] 找不到 CANN 配置文件，请检查路径: ${CANN_PATH}"
    return 1
fi


# 3. 【MPI 配置区】指定 MPICH 库位置
# --------------------------------------------------------
MPI_ROOT="/home/s2025244046/mpich_install"

# >>> 关键修改：直接指定 MPI 库和头文件的绝对路径 <<<
export MPI_HOME=${MPI_ROOT}
export MPI_LIB_PATH=${MPI_ROOT}/lib
export MPI_INCLUDE_PATH=${MPI_ROOT}/include

# 更新 PATH 确保使用正确的 mpicc/mpiexec
export PATH=${MPI_ROOT}/bin:$PATH

echo "[3/5] 成功加载 MPICH: ${MPI_ROOT}"


# 4. 【库路径合并】强制生效
# --------------------------------------------------------
# 将显式指定的路径加入 LD_LIBRARY_PATH
export LD_LIBRARY_PATH=${MPI_LIB_PATH}:${HCCL_LIB_PATH}:${LD_LIBRARY_PATH}

echo "    - HCCL Lib 指向: ${HCCL_LIB_PATH}"
echo "    - MPI Lib  指向: ${MPI_LIB_PATH}"
