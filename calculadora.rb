# Calculadora

loop do
    puts "Calculadora - Menu Principal"
    puts ""
    puts "1- Suma"
    puts "2- resta"
    puts "3- Multiplicación"
    puts "4- División"
    puts "5- Raiz Cuadrada"
    puts "6- Obtener porcentaje de un numero"
    puts ""
    print "Seleccione una opcion en numero entero (1-6): "
    opcion = gets
    
    if opcion.match?(/^\d+$/)
        entero = opcion.to_i
        if entero >= 1 and entero <= 6
            
            case entero
            when 1
                loop do 
                    print "Digite la cantidad de numeros que desea sumar: "
                    cant_suma = gets
                    
                    if cant_suma.match?(/^\d+$/)
                        print "\n"
                    
                        conteo = 0
                        res_suma = 0
                        
                        until conteo >= cant_suma.to_i
                            
                            filas = conteo + 1
                            print filas.to_s + "- Ingrese numero a sumar: "
                            suma = gets.chomp.to_i
                            
                            res_suma = res_suma + suma
                            
                            conteo = conteo + 1
                        end
                        
                        print "\n"
                        print "Tus numeros sumados dan un total de: " + res_suma.to_s
                        break
                    else
                        print "Ingrese un valor entero positivo para continuar\n\n"
                    end
                end
                break
                
                
            when 2
                loop do
                    print "Digite la cantidad de numeros que desea restar: "
                    cant_resta = gets
                    
                    if cant_resta.match?(/^\d+$/)
                    
                        print "\n"
                        
                        conteo = 0
                        res_resta = 0
                        
                        until conteo >= cant_resta.to_i
                            
                            filas = conteo + 1
                            print filas.to_s + "- Ingrese numero a restar: "
                            resta = gets.chomp.to_i
                            
                            if conteo == 0 
                                res_resta = resta
                            else
                                res_resta = res_resta - resta
                            end
                            
                            conteo = conteo + 1
                        end
                        
                        print "\n"
                        print "Tus numeros restados dan un total de: " + res_resta.to_s
                        break
                    else
                        print "Ingrese un valor entero positivo para continuar\n\n"
                    end
                end
                break
                 
            when 3
               loop do
                    print "Digite la cantidad de numeros que desea multiplicar: "
                    cant_multiplicar = gets
                    
                    if cant_multiplicar.match?(/^\d+$/)
                        print "\n"
                        
                        conteo = 0
                        res_multiplicacion = 0
                        
                        until conteo >= cant_multiplicar.to_i
                            
                            filas = conteo + 1
                            print filas.to_s + "- Ingrese numero a multiplicar: "
                            multiplicacion = gets.chomp.to_i
                            
                            if conteo == 0 
                                res_multiplicacion = multiplicacion
                            else
                                res_multiplicacion = res_multiplicacion * multiplicacion
                            end
                            
                            conteo = conteo + 1
                        end
                        
                        print "\n"
                        print "Tus numeros multiplicados dan un total de: " + res_multiplicacion.to_s
                        
                        break
                    else
                        print "Ingrese un valor entero positivo para continuar\n\n"
                    end
                end
                break
                 
            when 4
                loop do
                    print "Digite la cantidad de numeros que desea dividir: "
                    cant_dividir = gets
                    
                    if cant_dividir.match?(/^\d+$/)
                        print "\n"
                        
                        conteo = 0
                        res_division = 0
                        
                        until conteo >= cant_dividir.to_i
                            
                            filas = conteo + 1
                            print filas.to_s + "- Ingrese numero a dividir: "
                            division = gets.chomp.to_f
                            
                            if conteo == 0 
                                res_division = division
                            else
                                res_division = res_division / division
                            end
                            
                            conteo = conteo + 1
                        end
                        
                        print "\n"
                        print "Tus numeros divididos dan un total de: #{res_division}" 
                        break
                    else
                        print "Ingrese un valor entero para continuar\n\n"
                    end
                end
                
                 break
            when 5
                print "Determinar raiz cuadrada de: "
                raiz_cuadrada = gets.chomp
                
                res_raiz = 0
                
                if raiz_cuadrada.match?(/^\d+(\.\d+)?$/)
                    res_raiz = Math.sqrt(raiz_cuadrada.to_f)
                   
                    print "\n"
                    print "La raiz cuadrada de #{raiz_cuadrada} es: #{res_raiz}" 
                else
                    print "Debes ingresar un valor numerico positivo"
                end
                break
            
            when 6
                print "Ingrese el porcentaje a determinar: "
                porcentaje = gets.chomp.to_i
                
                print "¿De que numero?: "
                numero = gets.chomp.to_i
                
                porcentaje_decimal = porcentaje.to_f / 100
                res_numerico = numero * porcentaje_decimal
                
                print "El #{porcentaje} % de #{numero} es: #{res_numerico}"
                break
            end
        
        else
            puts "Por favor. Ingrese una opcion del menu principal (1-6)"
        end
    else
        puts "Incorrecto. Ingresa un numero entero"
        puts ""
    end
end