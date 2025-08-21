#import Pkg; Pkg.add("GLMakie")
using Sunny, GLMakie, LinearAlgebra, Symbolics, CSV, DataFrames, PyPlot, PrettyTables

Sx, Sy, Sz = spin_matrices(1/2)  # Use Sunny to get the Sx, Sy, and Sz operators in the S=1/2 representation

Sx1 = kron(Sx, I(2))  # Calculate the Kronecker product for the first spin
Sx2 = kron(I(2), Sx)  # Calculate the Kronecker product for the second spin
Sx1*Sx2  # Goes with the J_xx term of the Hamiltonian.
println("S_xx, J1 = A1, J2 = A2")
pretty_table(Sx1*Sx2)
Sx1 = kron(Sx, I(2))  # Calculate the Kronecker product for the first spin
Sx2 = kron(I(2), Sx)  # Calculate the Kronecker product for the second spin
Sx1*Sx2  # Goes with the J_xx term of the Hamiltonian.
#println("J_xx, J1 = A1, J2 = A2")
#pretty_table(Sx1*Sx2)
Sy1 = kron(Sy, I(2))
Sy2 = kron(I(2), Sy)
Sy1*Sy2 # Goes with the J_yy term of the Hamiltonian.
println("S_yy,J1 = A1, J2 = B2")
pretty_table(Sy1*Sy2)
Sz1 = kron(Sz, I(2))
Sz2 = kron(I(2), Sz)
Sz1*Sz2 # Goes with the J_zz term of the Hamiltonian.
println("S_zz,J1 = B1, J2 = C2")
pretty_table(Sz1*Sz2)
Sx1 = kron(Sx, I(2))  # Calculate the Kronecker product for the first spin
Sy2 = kron(I(2), Sy)
Sx1*Sy2 # # Goes with the J_xy term of the Hamiltonian.
#println("J_xy, J1 = C1, J2 = F2+I2")
#pretty_table(Sx1*Sy2)
Sy1 = kron(Sy, I(2))
Sx2 = kron(I(2), Sx)
Sy1*Sx2 # Goes with the J_yx term of the Hamiltonian.
#println("J_yx, J1 = C1, J2 = F2-I2")
#pretty_table(Sy1*Sx2)
Sx1 = kron(Sx, I(2))
Sz2 = kron(I(2), Sz)
Sx1*Sz2 # Goes with the J_xz term of the Hamiltonian.
#println("J_xz, J1 = -D1, J2 = E2-H2")
#pretty_table(Sx1*Sz2)
Sy1 = kron(Sy, I(2))
Sz2 = kron(I(2), Sz)
Sy1*Sz2 # Goes with the J_yz term of the Hamiltonian.
#println("J_yz, J1 = -D1, J2 =D2 +G2 ")
#pretty_table(Sy1*Sz2)
Sz1 = kron(Sz, I(2))
Sx2 = kron(I(2), Sx)
Sz1*Sx2 # Goes with the J_zx term of the Hamiltonian.
#println("J_zx, J1 = D1, J2 = E2 + H2")
#pretty_table(Sz1*Sx2)
Sz1 = kron(Sz, I(2))
Sy2 = kron(I(2), Sy)
Sz1*Sy2 # Goes with the J_zy term of the Hamiltonian.
#println("J_zy, J1 = D1, J2 = D2 - G2")
#pretty_table(Sz1*Sy2)


#H = A*Sx1*Sx2 + B*Sy1*Sy2 + C*Sz1*Sz2

E0 = []
E1 = []
E2 = []
E3 = []

println("Running")

for i in 1:50000
    Jxx =8*rand(Float64)-4
    Jyy =Jxx
    Jzz =8*rand(Float64)-4

    H = Jxx*Sx1*Sx2 + Jyy*Sy1*Sy2 + Jzz*Sz1*Sz2

    vals = eigvals(H)
    vecs = eigvecs(H)
    s = sort(vals)

    offset = s[1]
    s[1] = s[1] - offset
    s[2] = s[2] - offset
    s[3] = s[3] - offset
    s[4] = s[4] - offset

    if s[2]==0 && s[3] > 0.1 && s[3] < 0.13 && s[4] > 0.1 && s[4] < 0.13
        #push!(E0,s[1])
        #push!(E1,s[2])
        #push!(E2,s[3])
        #push!(E3,s[4])
        println("Hamiltonian")
        pretty_table(H)
        #println(s[1] ,s[2], s[3],s[4])
        println("EigVals")
        println(vals)
        println("EigVecs")
        pretty_table(vecs)
        println("Jxx:",Jxx, "Jyy:", Jyy,"Jyy:", Jzz)
        println("NEXT")
    end
end

