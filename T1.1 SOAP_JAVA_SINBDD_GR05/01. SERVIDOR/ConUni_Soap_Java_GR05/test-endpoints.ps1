# ====================================
# 🧪 SCRIPT DE PRUEBA DE ENDPOINTS SOAP
# Servidor CONUNI - Conversiones
# ====================================

$baseUrl = "http://192.168.137.1:8080/ConUni_Soap_Java_GR05/CONUNI"
$headers = @{
    "Content-Type" = "text/xml; charset=utf-8"
    "SOAPAction" = ""
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   PRUEBAS DE ENDPOINTS SOAP - CONUNI" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# ====================================
# 🌡️ CONVERSIONES DE TEMPERATURA
# ====================================

Write-Host "🌡️  CONVERSIONES DE TEMPERATURA" -ForegroundColor Yellow
Write-Host "--------------------------------" -ForegroundColor Yellow

# Test 1: Celsius a Fahrenheit
Write-Host "`n1. Celsius a Fahrenheit (100°C):" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:celsiusAFahrenheit>
            <celsius>100</celsius>
        </tns:celsiusAFahrenheit>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.celsiusAFahrenheitResponse.return
    Write-Host "   Resultado: $resultado °F" -ForegroundColor White
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 2: Fahrenheit a Celsius
Write-Host "`n2. Fahrenheit a Celsius (212°F):" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:fahrenheitACelsius>
            <fahrenheit>212</fahrenheit>
        </tns:fahrenheitACelsius>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.fahrenheitACelsiusResponse.return
    Write-Host "   Resultado: $resultado °C" -ForegroundColor White
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 3: Celsius a Kelvin
Write-Host "`n3. Celsius a Kelvin (0°C):" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:celsiusAKelvin>
            <celsius>0</celsius>
        </tns:celsiusAKelvin>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.celsiusAKelvinResponse.return
    Write-Host "   Resultado: $resultado K" -ForegroundColor White
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# ====================================
# ⚖️ CONVERSIONES DE MASA
# ====================================

Write-Host "`n`n⚖️  CONVERSIONES DE MASA" -ForegroundColor Yellow
Write-Host "--------------------------------" -ForegroundColor Yellow

# Test 4: Kilogramos a Gramos
Write-Host "`n4. Kilogramos a Gramos (5 kg):" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:kilogramosAGramos>
            <kilogramos>5</kilogramos>
        </tns:kilogramosAGramos>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.kilogramosAGramosResponse.return
    Write-Host "   Resultado: $resultado g" -ForegroundColor White
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 5: Gramos a Miligramos
Write-Host "`n5. Gramos a Miligramos (100 g):" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:gramosAMiligramos>
            <gramos>100</gramos>
        </tns:gramosAMiligramos>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.gramosAMiligramosResponse.return
    Write-Host "   Resultado: $resultado mg" -ForegroundColor White
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 6: Toneladas a Kilogramos
Write-Host "`n6. Toneladas a Kilogramos (2 ton):" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:toneladasAKilogramos>
            <toneladas>2</toneladas>
        </tns:toneladasAKilogramos>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.toneladasAKilogramosResponse.return
    Write-Host "   Resultado: $resultado kg" -ForegroundColor White
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# ====================================
# 📏 CONVERSIONES DE LONGITUD
# ====================================

Write-Host "`n`n📏 CONVERSIONES DE LONGITUD" -ForegroundColor Yellow
Write-Host "--------------------------------" -ForegroundColor Yellow

# Test 7: Kilometros a Metros
Write-Host "`n7. Kilometros a Metros (3 km):" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:kilometrosAMetros>
            <kilometros>3</kilometros>
        </tns:kilometrosAMetros>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.kilometrosAMetrosResponse.return
    Write-Host "   Resultado: $resultado m" -ForegroundColor White
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 8: Metros a Centimetros
Write-Host "`n8. Metros a Centimetros (10 m):" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:metrosACentimetros>
            <metros>10</metros>
        </tns:metrosACentimetros>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.metrosACentimetrosResponse.return
    Write-Host "   Resultado: $resultado cm" -ForegroundColor White
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 9: Centimetros a Milimetros
Write-Host "`n9. Centimetros a Milimetros (50 cm):" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:centimetrosAMilimetros>
            <centimetros>50</centimetros>
        </tns:centimetrosAMilimetros>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.centimetrosAMilimetrosResponse.return
    Write-Host "   Resultado: $resultado mm" -ForegroundColor White
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# ====================================
# 🔐 AUTENTICACIÓN
# ====================================

Write-Host "`n`n🔐 AUTENTICACIÓN" -ForegroundColor Yellow
Write-Host "--------------------------------" -ForegroundColor Yellow

# Test 10: Login exitoso
Write-Host "`n10. Login con credenciales correctas:" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:login>
            <usuario>MONSTER</usuario>
            <contraseña>Monster9</contraseña>
        </tns:login>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.loginResponse.return
    if ($resultado -eq "true") {
        Write-Host "   Resultado: ✅ Autenticación exitosa" -ForegroundColor White
    } else {
        Write-Host "   Resultado: ❌ Autenticación fallida" -ForegroundColor White
    }
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 11: Login fallido
Write-Host "`n11. Login con credenciales incorrectas:" -ForegroundColor Green
$body = @"
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tns="http://controlador.monster.edu.ec/">
    <soap:Body>
        <tns:login>
            <usuario>admin</usuario>
            <contraseña>wrongpass</contraseña>
        </tns:login>
    </soap:Body>
</soap:Envelope>
"@
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method Post -Headers $headers -Body $body
    [xml]$xml = $response.Content
    $resultado = $xml.Envelope.Body.loginResponse.return
    if ($resultado -eq "true") {
        Write-Host "   Resultado: ✅ Autenticación exitosa" -ForegroundColor White
    } else {
        Write-Host "   Resultado: ❌ Autenticación fallida (como se esperaba)" -ForegroundColor White
    }
} catch {
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n`n========================================" -ForegroundColor Cyan
Write-Host "   PRUEBAS COMPLETADAS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
