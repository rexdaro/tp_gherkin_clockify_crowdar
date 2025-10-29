@crearWorkspace @clockify
Feature: Crear Workspace
    Como    usuario de Clockify
    Quiero  crear un nuevo workspace
    Para    organizar mis proyectos y tareas

    Background:
        Given   estoy en el dashboard de Clockify
    
    @navegarAWorkspaces
    Scenario: navegar a la seccion de workspaces
        When    hago click en el boton "gestionar espacios de trabajo"
        Then    visualizo la pantalla de "workspaces"
        And     visualizo el boton "create workspace"
        And     visualizo la lista de workspaces existentes

    @visualizarWorkspaces
    Scenario: visualizar formulario de creacion de workspace
        Given   estoy en la pantalla de "workspaces"
        When    hago click en el boton "create workspace"
        Then    visualizo la pantalla de  "formulario de creacion de Workspace"




    @creacionDeWorkspace
    Scenario Outline: crear un nuevo workspace <tipo>
        Given   estoy en la pantalla de "formulario de creacion de Workspace"
        When    selecciono "<producto>" en el campo "choose product"
        And     ingreso "<nombre>" en el campo "workspace name"
        And     hago click en el boton "Save"
        Then    visualizo el mensaje "<mensaje>"
        And     visualizo la pantalla de "<pantalla>"

        Examples:
            | tipo                                  | producto      | nombre            | mensaje                             | pantalla                           |
            | exitoso                               | Clockify      | Proyecto Nuevo    | Workspace creado exitosamente       | workspaces                         |
            | fallido por seleccionar otro producto | Otro Producto | Proyecto Nuevo    | Selecciona un producto valido       | formulario de creacion de Workspace|
            | fallido por no seleccionar producto   |               | Proyecto Nuevo    | Selecciona un producto valido       | formulario de creacion de Workspace|
            | fallido por nombre vacio              | Clockify      |                   | El nombre del proyecto es requerido | formulario de creacion de Workspace|