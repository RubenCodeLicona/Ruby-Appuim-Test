# prueba_minima_v1.rb
require 'appium_lib'

begin
  # Configuración MÍNIMA con app del sistema
  caps = {
    caps: {
      platformName: 'Android',
      deviceName: 'emulator-5554',
      appPackage: 'com.android.settings',
      appActivity: '.Settings',
      automationName: 'UiAutomator2'
    },
    appium_lib: {
      server_url: 'http://localhost:4723/wd/hub'  # ⬅ CLAVE: con /wd/hub
    }
  }
  
  puts " Probando conexión con Appium v1.22.0..."
  
  driver = Appium::Driver.new(caps, true).start_driver
  Appium.promote_appium_methods self
  
  puts " ¡CONEXIÓN EXITOSA!"
  puts "Actividad: #{current_activity}"
  
  sleep 3
  driver.quit
  puts " Prueba completada exitosamente!"
  
rescue => e
  puts " FALLA: #{e.message}"
end