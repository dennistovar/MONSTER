# Script de prueba SOAP - CONUNI
$baseUrl = "http://192.168.137.1:8080/ConUni_Soap_Java_GR05/CONUNI"
$headers = @{"Content-Type"="text/xml; charset=utf-8"; "SOAPAction"=""}

Write-Host "========================================"
Write-Host "   PRUEBAS ENDPOINTS SOAP - CONUNI"
Write-Host "========================================"

# Test 1: Celsius a Fahrenheit
Write-Host "`n1. Celsius a Fahrenheit (100 C):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:celsiusAFahrenheit><celsius>100</celsius></tns:celsiusAFahrenheit></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
Write-Host "   Resultado: $($xml.Envelope.Body.celsiusAFahrenheitResponse.return) F"

# Test 2: Fahrenheit a Celsius  
Write-Host "`n2. Fahrenheit a Celsius (212 F):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:fahrenheitACelsius><fahrenheit>212</fahrenheit></tns:fahrenheitACelsius></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
Write-Host "   Resultado: $($xml.Envelope.Body.fahrenheitACelsiusResponse.return) C"

# Test 3: Celsius a Kelvin
Write-Host "`n3. Celsius a Kelvin (0 C):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:celsiusAKelvin><celsius>0</celsius></tns:celsiusAKelvin></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
Write-Host "   Resultado: $($xml.Envelope.Body.celsiusAKelvinResponse.return) K"

# Test 4: Kilogramos a Gramos
Write-Host "`n4. Kilogramos a Gramos (5 kg):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:kilogramosAGramos><kilogramos>5</kilogramos></tns:kilogramosAGramos></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
Write-Host "   Resultado: $($xml.Envelope.Body.kilogramosAGramosResponse.return) g"

# Test 5: Gramos a Miligramos
Write-Host "`n5. Gramos a Miligramos (100 g):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:gramosAMiligramos><gramos>100</gramos></tns:gramosAMiligramos></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
Write-Host "   Resultado: $($xml.Envelope.Body.gramosAMiligramosResponse.return) mg"

# Test 6: Toneladas a Kilogramos
Write-Host "`n6. Toneladas a Kilogramos (2 ton):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:toneladasAKilogramos><toneladas>2</toneladas></tns:toneladasAKilogramos></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
Write-Host "   Resultado: $($xml.Envelope.Body.toneladasAKilogramosResponse.return) kg"

# Test 7: Kilometros a Metros
Write-Host "`n7. Kilometros a Metros (3 km):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:kilometrosAMetros><kilometros>3</kilometros></tns:kilometrosAMetros></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
Write-Host "   Resultado: $($xml.Envelope.Body.kilometrosAMetrosResponse.return) m"

# Test 8: Metros a Centimetros
Write-Host "`n8. Metros a Centimetros (10 m):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:metrosACentimetros><metros>10</metros></tns:metrosACentimetros></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
Write-Host "   Resultado: $($xml.Envelope.Body.metrosACentimetrosResponse.return) cm"

# Test 9: Centimetros a Milimetros
Write-Host "`n9. Centimetros a Milimetros (50 cm):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:centimetrosAMilimetros><centimetros>50</centimetros></tns:centimetrosAMilimetros></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
Write-Host "   Resultado: $($xml.Envelope.Body.centimetrosAMilimetrosResponse.return) mm"

# Test 10: Login exitoso
Write-Host "`n10. Login (MONSTER / Monster9):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:login><usuario>MONSTER</usuario><contraseña>Monster9</contraseña></tns:login></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
if ($xml.Envelope.Body.loginResponse.return -eq "true") {
    Write-Host "   Resultado: Autenticacion EXITOSA"
} else {
    Write-Host "   Resultado: Autenticacion FALLIDA"
}

# Test 11: Login fallido
Write-Host "`n11. Login (admin / wrongpass):"
$body = '<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/"><soap:Body><tns:login><usuario>admin</usuario><contraseña>wrongpass</contraseña></tns:login></soap:Body></soap:Envelope>'
$response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
[xml]$xml = $response.Content
if ($xml.Envelope.Body.loginResponse.return -eq "true") {
    Write-Host "   Resultado: Autenticacion EXITOSA"
} else {
    Write-Host "   Resultado: Autenticacion FALLIDA (correcto)"
}

Write-Host "`n========================================"
Write-Host "   PRUEBAS COMPLETADAS"
Write-Host "========================================"
