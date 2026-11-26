program product_table
    implicit none
    integer :: rows, cols, i, j
    integer, allocatable :: a(:,:)

    ! Read and validate the number of rows (1 to 5)
    do
        print *, "Number of rows (1 to 5):"
        read *, rows
        if (rows >= 1 .and. rows <= 5) exit
        print *, "Invalid number of rows."
    end do

    ! Read and validate the number of columns (1 to 5)
    do
        print *, "Number of columns (1 to 5):"
        read *, cols
        if (cols >= 1 .and. cols <= 5) exit
        print *, "Invalid number of columns."
    end do

    allocate(a(rows, cols))

    ! Fill a(i,j) = i*j
    do i = 1, rows
        do j = 1, cols
            a(i, j) = i * j
        end do
    end do

    call print_totals(a)

    deallocate(a)
contains
    subroutine print_totals(a)
        implicit none
        integer, dimension(:,:), intent(in) :: a
        integer :: i
        do i = 1, size(a, 1)
            print *, "Row", i, ":", a(i, :), "  total:", sum(a(i, :))
        end do
    end subroutine print_totals
end program product_table