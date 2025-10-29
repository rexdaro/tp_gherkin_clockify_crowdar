@registro
Feature: Registro de nuevos usuarios en Clockify
  Como nuevo usuario de Clockify
  Quiero poder registrarme en la plataforma
  Para acceder a las funcionalidades de seguimiento de tiempo

  Background:
    Given   estoy en la pagina principal de Clockify

  
  
  @accederAlFormularioDeRegistro
  Scenario: Acceder al formulario de registro desde login
    Given   estoy en la pantalla de login
    When    hago click en el enlace "Sign up"
    Then    visualizo la pantalla de registro
    And     visualizo el campo "email"
    And     visualizo el campo "contraseña"
    And     visualizo el boton "Crear cuenta"

  @registroExitoso
  Scenario: Registro exitoso con verificacion de email
    Given   estoy en la pantalla de registro
    When    ingreso "manuel.lopez" en el campo "usuario"
    And     ingreso "rexdaro@gmail.com" en el campo "email"
    And     ingreso "123456789" en el campo "contraseña"
    And     acepto los terminos y condiciones
    And     hago click en el boton "Crear cuenta"
    Then    visualizo el captcha de verificacion humana

  @verificacionDeEmail
  Scenario: Completar captcha y verificacion de email
    Given   he completado el formulario de registro correctamente
    And     visualizo el captcha
    When    resuelvo el captcha correctamente
    And     hago click en el boton "Continue"
    Then    visualizo la pantalla de verificacion de email
    And     visualizo el mensaje "Enviamos un codigo a rexdaro@gmail.com"
    And     visualizo el campo "codigo de verificacion"

  @verificacionDeEmailConCodigoCorrecto
  Scenario: Verificar email con codigo correcto
    Given   estoy en la pantalla de verificacion de email
    And     recibi el codigo de verificacion en mi email
    When    ingreso el codigo "123456" en el campo "codigo de verificacion"
    And     hago click en el boton "Verify"
    Then    visualizo el mensaje "Cuenta creada exitosamente"
    And     visualizo el dashboard de Clockify
    And     visualizo el mensaje de bienvenida "Bienvenido, manuel"
  
 

  @validacionesPositivas
  Scenario: Registro exitoso con datos completos
    Given   estoy en la pantalla de registro
    When    ingreso "manuel" en el campo "usuario"
    And     ingreso "rexdaro@gmail.com" en el campo "email"
    And     ingreso "123456789" en el campo "contraseña"    
    And     hago click en el boton "Crear cuenta"
    Then    visualizo el captcha de verificacion humana
    And     NO visualizo mensajes de error
    And     todos los campos mantienen los valores ingresados

  @validacionesNegativas
  Scenario Outline: Validacion de campos en registro - <tipo>
    Given    estoy en la pantalla de registro
    When     ingreso "<usuario>" en el campo "usuario"
    And      ingreso "<correo electronico>" en el campo "email"
    And      ingreso "<contraseña>" en el campo "contraseña"
    And      hago click en el boton "Crear cuenta"
    Then     veo el mensaje "<mensaje>"
    And      el campo "<campo_error>" tiene borde rojo         
    And      el boton "Crear cuenta" esta "<estado_boton>"     


  Examples:
    | tipo                      | usuario | correo electronico | contraseña | mensaje                                                                                                  | campo_error  | estado_boton |
    | correcto                  | manuel  | rexdaro@gmail.com  | 123456789  | los datos ingresados son correctos, ahora verifique con su correo electronico                            |  N/A         | habilitado   |
    | usuario vacio             |         | rexdaro@gmail.com  | 123456789  | por favor ingrese un nombre de usuario                                                                   | usuario      | habilitado   |
    | correo vacio              | manuel  |                    | 123456789  | por favor ingrese un correo electronico                                                                  | correo       | habilitado   |
    | correo electronico en uso | manuel  | manuel@gmail.com   | 123456789  | el correo electronico que ingreso ya esta en uso, por favor utilize otro                                 | correo       | habilitado   |
    | contraseña invalida       | manuel  | rexdaro@gmail.com  | 123        | la contraseña que ingresó es invalida, asegurese de que la contrañsea tiene que ser mayor a 6 digitos    | contraseña   | habilitado   |
    | contraseña vacia          | manuel  | rexdaro@gmail.com  |            | ingrese una contraseña por favor                                                                         | contraseña   | habilitado   |


