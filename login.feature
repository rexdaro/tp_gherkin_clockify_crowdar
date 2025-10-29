@login
Feature: Login de usuarios en Clockify
    como    usuario de Clockify
    Quiero  iniciar sesión en mi cuenta    
    para    acceder al dashboard de la aplicación.

    Background:
        Given estoy en la pagina de login

    @loginCorreoElectronico
    Scenario: login con correo electronico        
        When    ingreso "rexdaro@gmail.com" en el campo "correo electronico"
        And     hago click en el boton "continuar con correo electronico"
        Then    veo la pantalla de verificacion con correo electronico
    
    @loginGoogle
    Scenario: login con cuenta de Google
        
        When    hago click en el boton "continuar con Google"
        Then    veo la pantalla de seleccion de cuenta de Google

    @seleccionCuentaGoogle
    Scenario: login exitoso con cuenta de Google
        Given   estoy en la pantalla de seleccion de cuenta de Google
        When    selecciono la cuenta "rexdaro@gmail.com"
        Then    veo el dashboard de la aplicacion

    @loginApple
    Scenario: login con cuenta de Apple

        When    hago click en el boton "continuar con Apple"
        Then    veo la pantalla de inicio de sesion de Apple
    
    @credencialesApple
    Scenario: login exitoso con cuenta de Apple
        Given   estoy en la pantalla de inicio de sesion de Apple
        When    ingreso "manuel@icloud.com" en el campo "Apple ID"
        And     ingreso "Pass123456" en el campo "contraseña"
        Then    veo el dashboard de la aplicacion

    @verificacionCodigoCorreoElectronico
    Scenario Outline: Verificacion con codigo de email - <tipo>
        Given   estoy en la pantalla de verificacion por email
        When    ingreso "<codigo>" en el campo "codigo de verificacion"
        And     hago click en el boton "Verificar"
        Then    visualizo el mensaje "<mensaje>"
        And     visualizo la pantalla "<pantalla>"

        Examples:
            | tipo                | codigo | mensaje                                        | pantalla                    |
            | codigo correcto     | 123456 | "Inicio de sesion exitoso"                     | dashboard de Clockify       |
            | codigo incorrecto   | 000000 | "Codigo incorrecto. Intenta nuevamente"        | verificacion por email      |
            | codigo vacio        |        | "Por favor ingresa el codigo"                  | verificacion por email      |
            | codigo expirado     | 999999 | "El codigo ha expirado. Solicita uno nuevo"    | verificacion por email      |