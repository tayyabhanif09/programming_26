c= gfortran -fimplicit-none -g -fbounds-check
all_objs :=types.o tools.o mathfun.o 

all: $(all_objs) main.o
	$(c) -o demo.exe $(all_objs) main.o

types.o: types.f90 makefile
	$(c) -c types.f90
tools.o: tools.f90 makefile
	$(c) -c tools.f90

mathfun.o: types.o mathfun.f90 makefile
	$(c) -c mathfun.f90

main.o: $(all_objs) main.f90 makefile
	$(c) -c main.f90
.PHONY: all clean
clean:
	@if exist types.o del /F /Q types.o
	@if exist tools.o del /F /Q tools.o
	@if exist mathfun.o del /F /Q mathfun.o
	@if exist main.o del /F /Q main.o
	@if exist types.mod del /F /Q types.mod
	@if exist tools.mod del /F /Q tools.mod
	@if exist mathfun.mod del /F /Q mathfun.mod
	@if exist demo del /F /Q demo
	@if exist demo.exe del /F /Q demo.exe