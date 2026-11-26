program readings
    implicit none
    integer :: n, i, above
    real, allocatable :: x(:)
    real :: avg

    ! Read and validate the length (1 to 20)
    do
        print *, "Number of readings (1 to 20):"
        read *, n
        if (n >= 1 .and. n <= 20) exit
        print *, "Invalid length."
    end do

    allocate(x(n))

    ! Read the values
    do i = 1, n
        print *, "Enter reading", i, ":"
        read *, x(i)
    end do

    avg = mean(x)
    print *, "Mean:", avg

    ! Print each reading strictly above the mean
    above = 0
    do i = 1, n
        if (x(i) > avg) then
            print *, "Index", i, "value", x(i)
            above = above + 1
        end if
    end do
    print *, "Readings above the mean:", above

    deallocate(x)
contains
    real function mean(v) result(m)
        implicit none
        real, intent(in) :: v(:)
        m = sum(v) / size(v)
    end function mean
end program readings