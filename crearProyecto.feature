@crearProyecto @clockify
Feature: Crear Proyecto
    Como    usuario de Clockify
    Quiero  crear un nuevo proyecto
    Para    organizar mis tareas y tiempos

    Background:
    Given   estoy en el dashboard de Clockify

    @navegarAProyectos
    Scenario: navegar a la seccion de proyectos
    When    hago clic en el boton "Proyectos"
    Then    visualizo la pantalla de "Proyectos"

    @visualizarFormularioCreacionProyecto
    Scenario: visualizar formulario de creacion de proyecto
    Given   estoy en la pantalla de "Proyectos"
    When    hago clic en el boton "Crear Proyecto"
    Then    visualizo la pantalla de "Formulario de Creacion de Proyecto"

    @creacionDeProyecto
    Scenario Outline: crear un nuevo proyecto <tipo>
        Given   estoy en la pantalla de "Formulario de Creacion de Proyecto"
        When    ingreso "<nombre>" en el campo "Nombre del Proyecto"
        And     selecciono "<cliente>" en el campo "Cliente"
        And     selecciono "<color>" en el campo "Color"
        And     hago clic en el boton "crear"
        Then    visualizo el mensaje "<mensaje>"
        And     visualizo la pantalla de "<pantalla>"

        Examples:
            | tipo                          | nombre          | cliente       | color     | mensaje                              | pantalla                           |
            | completo exitoso              | Proyecto 1      | Cliente X     | Azul      | Proyecto creado exitosamente         | Proyectos                          |
            | sin nombre fallido            |                 | Cliente X     | Azul      | El nombre del proyecto es requerido  | Formulario de Creacion de Proyecto |
            | sin cliente exitoso           | Proyecto 2      |               | Azul      | Proyecto creado exitosamente         | Proyectos                          |
            | sin color exitoso             | Proyecto 3      | Cliente Y     |           | Proyecto creado exitosamente         | Proyectos                          |
            | solo nombre exitoso           | Proyecto 4      |               |           | Proyecto creado exitosamente         | Proyectos                          |
            | todo vacio fallido            |                 |               |           | El nombre del proyecto es requerido  | Formulario de Creacion de Proyecto |