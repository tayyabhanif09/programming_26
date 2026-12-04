program main
    use types, only: rkind
    use tools, only: carea, printmatrix, sarea
    use mathfun, only: add, swap
    implicit none

    real(kind=rkind), dimension(2,3) :: matrix
    real(kind=rkind) :: x, y

    matrix(1,:) = [1.0_rkind, 2.0_rkind, 3.0_rkind]
    matrix(2,:) = [4.0_rkind, 4.0_rkind, 6.0_rkind]
    call printmatrix(matrix)

x=3.0_rkind
y=4.0_rkind

print*, "sum:", add(x,y)
print*, "circle area:",carea(x)
print*, "square area:",sarea(y)
call swap(x,y)
print*, "swapped:", x,y


end program main