# iOS SDK paths
IOS_SDK_PATH := $(shell xcrun --sdk iphoneos --show-sdk-path)
IOS_SIM_SDK_PATH := $(shell xcrun --sdk iphonesimulator --show-sdk-path)

# Compiler and basic flags
CXX := clang++
BASE_CXXFLAGS := -std=c++17 -fobjc-arc -ObjC++
INCLUDE := -Iinclude
SRC_DIR := src

# Xcode project path
XCODE_PROJECT_DIR := ../SampleAdder
XCODE_LIB_PATH := $(XCODE_PROJECT_DIR)/libNativeAdd.a

# Source files
CPP_SOURCES := $(wildcard $(SRC_DIR)/*.cpp)
MM_SOURCES := $(wildcard $(SRC_DIR)/*.mm)

# iOS device build
IOS_CXXFLAGS := $(BASE_CXXFLAGS) -isysroot $(IOS_SDK_PATH) -arch arm64 -mios-version-min=15.0
IOS_CPP_OBJECTS := $(CPP_SOURCES:.cpp=.ios.o)
IOS_MM_OBJECTS := $(MM_SOURCES:.mm=.ios.o)
IOS_OBJECTS := $(IOS_CPP_OBJECTS) $(IOS_MM_OBJECTS)

# iOS simulator build
SIM_CXXFLAGS := $(BASE_CXXFLAGS) -isysroot $(IOS_SIM_SDK_PATH) -arch x86_64 -arch arm64 -mios-simulator-version-min=15.0
SIM_CPP_OBJECTS := $(CPP_SOURCES:.cpp=.sim.o)
SIM_MM_OBJECTS := $(MM_SOURCES:.mm=.sim.o)
SIM_OBJECTS := $(SIM_CPP_OBJECTS) $(SIM_MM_OBJECTS)

# Default target builds universal library and installs it
all: libNativeAdd.a install

# iOS device object files
$(SRC_DIR)/%.ios.o: $(SRC_DIR)/%.cpp
	$(CXX) $(IOS_CXXFLAGS) $(INCLUDE) -c $< -o $@

$(SRC_DIR)/%.ios.o: $(SRC_DIR)/%.mm
	$(CXX) $(IOS_CXXFLAGS) $(INCLUDE) -c $< -o $@

# iOS simulator object files
$(SRC_DIR)/%.sim.o: $(SRC_DIR)/%.cpp
	$(CXX) $(SIM_CXXFLAGS) $(INCLUDE) -c $< -o $@

$(SRC_DIR)/%.sim.o: $(SRC_DIR)/%.mm
	$(CXX) $(SIM_CXXFLAGS) $(INCLUDE) -c $< -o $@

# Create separate libraries
libNativeAdd-ios.a: $(IOS_OBJECTS)
	ar rcs $@ $^

libNativeAdd-sim.a: $(SIM_OBJECTS)
	ar rcs $@ $^

# Create universal library (use simulator library which already contains both architectures)
libNativeAdd.a: libNativeAdd-sim.a
	cp libNativeAdd-sim.a $@
	@echo "✅ Built universal library: libNativeAdd.a"

# Install library to Xcode project
install: libNativeAdd.a
	@echo "📦 Installing library to Xcode project..."
	cp libNativeAdd.a $(XCODE_LIB_PATH)
	@echo "✅ Library installed to $(XCODE_LIB_PATH)"

# Build only (without installing)
build: libNativeAdd.a

# Individual targets
ios: libNativeAdd-ios.a
simulator: libNativeAdd-sim.a

clean:
	@echo "🧹 Cleaning build artifacts..."
	rm -f $(SRC_DIR)/*.o $(SRC_DIR)/*.ios.o $(SRC_DIR)/*.sim.o
	rm -f libNativeAdd.a libNativeAdd-ios.a libNativeAdd-sim.a
	@echo "🧹 Cleaning Xcode project library..."
	rm -f $(XCODE_LIB_PATH)
	@echo "✅ Clean completed"

.PHONY: all build install ios simulator clean