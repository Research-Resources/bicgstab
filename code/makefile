# Compiler
NVCC = nvcc
GCC = gcc

# Compiler flags
NVCC_FLAGS = -arch=sm_86 -O3 -lcublas -lcurand -lnvToolsExt
GCC_FLAGS = -O3
LIB_FLAGS = -lm

# Target executable
TARGET = bicgstab
SEQ_TARGET = bicgstab_seq

# CUDA source files
CUDA_SRCS = bicgstab.cu
SEQ_SRCS = bicgstab.c

# Object files
OBJS = $(CUDA_SRCS:.cu=.o)
SEQ_OBJS = $(SEQ_SRCS:.c=.o)

all: $(TARGET) $(SEQ_TARGET)

$(SEQ_TARGET): $(SEQ_SRCS)
	$(GCC) $(GCC_FLAGS) -o $(SEQ_TARGET) $(SEQ_SRCS) $(LIB_FLAGS)

$(TARGET): $(OBJS)
	$(NVCC) $(NVCC_FLAGS) -o $(TARGET) $(OBJS)

%.o: %.cu
	$(NVCC) $(NVCC_FLAGS) -c $< -o $@

%.o: %.c
	$(GCC) $(GCC_FLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET) $(SEQ_TARGET)

run_cuda:
	./$(TARGET)

run_seq:
	./$(SEQ_TARGET)

profile:
	nsys profile --stats=true --force-overwrite=true -o $(TARGET) ./$(TARGET)
