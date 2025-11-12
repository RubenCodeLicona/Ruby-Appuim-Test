# mercado_libre_minimo.rb
require 'appium_lib'

begin
  caps = {
    caps: {
      platformName: 'Android',
      deviceName: 'emulator-5554',
  
      appPackage: 'com.mercadolibre',
      appActivity: 'com.mercadolibre.splash.SplashActivity',
      automationName: 'UiAutomator2'
    },
    appium_lib: {
      server_url: 'http://localhost:4723/wd/hub'
    }
  }
  
  puts " Abriendo Mercado Libre..."
  driver = Appium::Driver.new(caps, true).start_driver
  Appium.promote_appium_methods self
  
  puts " ¡Listo! App abierta"
  sleep 10
  driver.quit
  
rescue => e
  puts " Error: #{e.message}"
end