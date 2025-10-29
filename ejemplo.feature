@Login
Feature: login

@LoginExitoso
Scenario: Login exitoso
Given estoy en la pantalla de login del producto
When ingreso usuario
And ingreso password
And Selecciono "log In"
Then ingreso a la pantalla principal del producto

#Given estoy en la pantalla de login del producto
#When ingreso usuario en textbox de usuario
#And ingreso password en textbox de password
#And Selecciono boton "log In"
#Then ingreso a la pantalla principal del producto


#Given estoy en la pantalla de login del producto
#When ingreso usuario "pepe@pep.com"
#And ingreso password "asdasdas"
#And Selecciono "log In"
#Then ingreso a la pantalla principal del producto

---------------------------------------------------

@LoginFallido @FallidoPasswordInco
Scenario: Login fallido por contraseña incorrecta
Given estoy en la pantalla de login del producto 
#Asegurarse que se visualiza tal cosa
When ingreso usuario "pepe@pep.com"
And ingreso password "XXXXXXX"
And Selecciono "log In"
Then el sistema muestra un mensaje "Usuario o passw incorrecta"

@LoginFallido @FallidoUsuarioInco
Scenario: Login fallido por usuario incorrecto
Given estoy en la pantalla de login del producto
When ingreso usuario "pepe@pepito.com"
And ingreso password "XXXXXXX"
And Selecciono "log In"
Then el sistema muestra un mensaje "Usuario o passw incorrecta"

@LoginFallido @FallidoPasswordInc
Scenario: Login fallido por password incompleto
Given estoy en la pantalla de login del producto
When ingreso usuario "pepe@pepito.com"
And ingreso password ""
And Selecciono "log In"
Then el sistema muestra un mensaje "Debe completar la pass"

@LoginFallido @FallidoUsuInc
Scenario: Login fallido por usuario incompleto
Given estoy en la pantalla de login del producto
When ingreso usuario ""
And ingreso password "xxxxxx"
And Selecciono "log In"
Then el sistema muestra un mensaje "Debe completar el usuario"

@LoginFallido @FallidoUsuPassInc
Scenario: Login fallido por usuario y pass incompletos
Given estoy en la pantalla de login del producto
When ingreso usuario ""
And ingreso password ""
And Selecciono "log In"
Then el sistema muestra un mensaje "Debe completar el usuario y pass"

@LoginFallido
Scenario Outline: Login fallido por <motivo>
Given estoy en la pantalla de login del producto
When ingreso usuario <usuario>
And ingreso password <password>
And Selecciono "log In"
Then el sistema muestra un mensaje <mensaje>

@FallidoPasswordInco
Examples:
| usuario						| password						| mensaje									| motivo 						|
|pepe@pep.com					| XXXXXX						| Usuario o passw incorrecta				| pass incorrecta				|

@FallidoOtroMotivo
Examples:
| usuario						| password						| mensaje									| motivo 			
|pepe@pepito.com				| asdasdas						| Usuario o passw incorrecta				| usuario incorrecto			|
|pepe@pep.com					| 								| Debe completar la pass					| pass incompleta				|
|								| xxxxxx						| Debe completar el usuario					| usuario incompleto			|
|								| 								| Debe completar usuario y pass				| usuario y pass incompletos	|


