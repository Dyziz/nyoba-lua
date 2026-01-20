function tambah(a, b)
    return a + b
end

function kurang(a, b)
    return a - b
end

function kali(a, b)
    return a * b
end

function bagi(a, b)
    if b == 0 then
        return "gk iso bagi karo nol pler"
    else
        return a / b
    end
end

function clear()
    os.execute("cls")
end

function pause()
    print("\nTekan ENTER kanggo nerusne...")
    io.read()  -- Tunggu user tekan enter
end

function main()
    while true do
        ::continue::
        clear()
        print("=== Kalkulator jancok ===")
        print("1. Tambah")
        print("2. Kurang")
        print("3. Kali")
        print("4. Bagi")
        print("0. Keluar")

        io.write("Pilih operasi: ")
        local pilihan = io.read("*n")
        io.read()

        if pilihan == 0 then
            clear()
            print("dadah pler")
            break
        end

        -- Validasi pilihan
        if pilihan < 1 or pilihan > 4 then
            print("milih opo su")
            pause()  -- 👈 Tunggu user
            goto continue
        end

        io.write("Angka pertama: ")
        local a = io.read("*n")
        io.read()

        io.write("Angka kedua: ")
        local b = io.read("*n")
        io.read()

        local hasil
        if pilihan == 1 then
            hasil = tambah(a, b)
            print("Hasil: " .. hasil)
        elseif pilihan == 2 then
            hasil = kurang(a, b)
            print("Hasil: " .. hasil)
        elseif pilihan == 3 then
            hasil = kali(a, b)
            print("Hasil: " .. hasil)
        elseif pilihan == 4 then
            hasil = bagi(a, b)
            print("Hasil: " .. hasil)
        end
        
        print("\nenter ben lanjut hama raimu")
        io.read()
    end
end

main()

-- note : yg garis gelombang itu 
-- i had no idea wth ko bisa gitu padahal lancar kodingan 
-- soalnya harus pake json nyimpen datanya tp berhubung
-- ini projek coba2 jd ya wes lah