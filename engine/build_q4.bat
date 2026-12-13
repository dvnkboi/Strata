@echo off
call "C:/Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1 || (echo VCVARS-FAIL & exit /b 1)
cd /d C:\Users\Dvnkboi\Documents\Sources\third-party\Strata\engine
where nvcc || exit /b 1
cmake -S . -B build-q4 -G Ninja -DCMAKE_BUILD_TYPE=Release -DSTRATA_ENABLE_CUDA=ON -DSTRATA_BUILD_TESTS=OFF -DSTRATA_NATIVE_EXPERTS=ON -DSTRATA_Q6K_EXPERTS=ON -DSTRATA_BUILD_HY4_FLASH=ON -DSTRATA_GEOMETRY=q4_lite -DCMAKE_CUDA_ARCHITECTURES=120a "-DCMAKE_CUDA_FLAGS=-D_WINDOWS -Xcompiler=/EHsc -Xcompiler=/Zc:preprocessor" || (echo CONFIGURE-FAIL & exit /b 2)
cmake --build build-q4 --target strata -j 4 || (echo BUILD-FAIL & exit /b 3)
dir build-q4\strata.exe
