# Compiler
NVCC = nvcc
GCC = gcc

# Compiler flags
NVCC_FLAGS = -arch=sm_86 -O3 -lcublas -lcurand -lnvToolsExt
GCC_FLAGS = -O3
LIB_FLAGS = -lm

# Target executable
TARGET = bicgstab

# CUDA source files
CUDA_SRCS = bicgstab_clean.cu

# Object files
OBJS = $(CUDA_SRCS:.cu=.o)

all: $(TARGET) 

$(TARGET): $(OBJS)
	$(NVCC) $(NVCC_FLAGS) -o $(TARGET) $(OBJS)

%.o: %.cu
	$(NVCC) $(NVCC_FLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET) $(SEQ_TARGET)

run_cuda:
	./$(TARGET)

profile:
	nsys profile --stats=true --force-overwrite=true -o $(TARGET) ./$(TARGET)
