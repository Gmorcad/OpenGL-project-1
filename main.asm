GLFW_CONTEXT_VERSION_MAJOR equ 0x00022002
GLFW_CONTEXT_VERSION_MINOR equ 0x00022003
GLFW_OPENGL_PROFILE equ 0x00022008
GLFW_OPENGL_CORE_PROFILE equ 0x00032001
GLFW_KEY_W equ 87
GLFW_KEY_A equ 65
GLFW_KEY_S equ 83
GLFW_KEY_D equ 68
GLFW_KEY_Q equ 81
GLFW_KEY_E equ 69
GLFW_KEY_Z equ 90
GLFW_KEY_X equ 88

GL_VERTEX_SHADER equ 0x8b31
GL_FRAGMENT_SHADER equ 0x8b30
GL_COMPILE_STATUS equ 0x8b81
GL_LINK_STATUS equ 0x8b82 
GL_ARRAY_BUFFER equ 0x8892
GL_STATIC_DRAW equ 0x88E4
GL_FLOAT equ 0x1406
GL_TRIANGLES equ 0x0004
GL_COLOR_BUFFER_BIT equ 0x4000

struc GameObject
    .angle: resd 1
    .scale: resd 1
    .x: resd 1
    .y: resd 1
    .matrix resq 1
endstruc

section .data
    window_title db "Triangle 243", 0

    one dd 1.0
    neg_one dd -1.0
    half dd 0.5

    clear_red dd 0.1
    clear_green dd 0.2
    clear_blue dd 0.8
    clear_alpha dd 1.0

    x_position dd -0.3
    x_position_2 dd 0.3
    y_position dd 0
    y_position_2 dd 0
    move_speed dd 0.243

    angle_value dd 0.0
    angle_value_2 dd 0.0
    rotation_speed dd 1.5

    scale_value dd 1.0
    scale_value_2 dd 1.0
    scale_speed dd 0.8
    min_scale dd 0.2
    max_scale dd 2.0
    
    uniform_model_name db "model", 0

    vertex_shader_src:
        db "#version 460 core", 10
        db "layout (location = 0) in vec2 aPos;", 10
        db "uniform mat3 model;", 10
        db "void main()", 10
        db "{", 10
        db "    vec3 position = model * vec3(aPos, 1.0);", 10
        db "    gl_Position = vec4(position.xy, 0.0, 1.0);", 10
        db "}", 10
        db 0

    fragment_shader_src:
        db "#version 460 core", 10
        db "out vec4 FragColor;", 10
        db "void main()", 10
        db "{", 10
        db "    FragColor = vec4(1.0, 0.5, 0.1, 1.0);", 10
        db "}", 10
        db 0

    vertices:
        dd 0.0, 0.5
        dd -0.5, -0.5
        dd 0.5, -0.5
    

    name_glCreateShader db "glCreateShader", 0
    name_glShaderSource db "glShaderSource", 0
    name_glCompileShader db "glCompileShader", 0
    name_glGetShaderiv db "glGetShaderiv", 0
    name_glCreateProgram db "glCreateProgram", 0
    name_glAttachShader db "glAttachShader", 0
    name_glLinkProgram db "glLinkProgram", 0
    name_glGetProgramiv db "glGetProgramiv", 0
    name_glGenBuffers db "glGenBuffers", 0
    name_glBindBuffer db "glBindBuffer", 0
    name_glBufferData db "glBufferData", 0
    name_glGenVertexArrays db "glGenVertexArrays", 0
    name_glBindVertexArray db "glBindVertexArray", 0
    name_glVertexAttribPointer db "glVertexAttribPointer", 0
    name_glEnableVertexAttribArray db "glEnableVertexAttribArray", 0
    name_glUseProgram db "glUseProgram", 0
    name_glDrawArrays db "glDrawArrays", 0
    name_glGetUniformLocation db "glGetUniformLocation", 0
    name_glUniform1f db "glUniform1f", 0
    name_glUniformMatrix3fv db "glUniformMatrix3fv", 0

    msg_shader_ok db "Shader compiled", 10, 0
    msg_shader_fail db "Shader failed to compile", 10, 0
    program_status_id db "Program status ID: %d", 10, 0
    print_number db "%d", 10, 0
    print_float db "%f", 10, 0

    ; debugging tools
    a db "a", 10, 0
    b db "b", 10, 0
    c db "c", 10, 0
    d db "d", 10, 0
    e db "e", 10, 0
    error_format db "GLFW error %d: %s", 10, 0
    no_error_msg db "No GLFW error details available", 10, 0
    version_format db "OpenGL version: %s", 10, 0
    msg_func_ok db "Functions loaded", 10, 0
    msg_func_fail db "Failed to load function", 10, 0
    msg_create_program_fail db "Failed to create program", 10, 0
    msg_initialisation_fail db "Failed to initialise GLAD", 10, 0

section .bss
    window_ptr resq 1
    error_description resq 1
    ptr_glGenVertexArrays resq 1 ;ptrs are the actual function itself, without ptr is the actual object itself
    ptr_glCreateShader resq 1
    ptr_glShaderSource resq 1
    ptr_glCompileShader resq 1
    ptr_glGetShaderiv resq 1
    ptr_glCreateProgram resq 1
    ptr_glAttachShader resq 1
    ptr_glLinkProgram resq 1
    ptr_glGetProgramiv resq 1
    ptr_glGenBuffers resq 1
    ptr_glBindBuffer resq 1
    ptr_glBufferData resq 1
    ptr_glBindVertexArray resq 1
    ptr_glVertexAttribPointer resq 1
    ptr_glEnableVertexAttribArray resq 1
    ptr_glUseProgram resq 1
    ptr_glDrawArrays resq 1
    ptr_glGetUniformLocation resq 1
    ptr_glUniform1f resq 1
    ptr_glUniformMatrix3fv resq 1
    vertex_shader resd 1 ;4 bytes
    vertex_source_ptr resq 1 ;8 bytes
    fragment_shader resd 1
    fragment_source_ptr resq 1
    program resq 1
    program_status resd 1
    shader_status resd 1
    vbo resd 1
    vao resd 1

    previous_time resq 1
    delta_time resq 1

    x_location resd 1
    y_location resd 1
    frame_movement resd 1

    angle_location resd 1
    frame_rotation resd 1

    scale_location resd 1
    frame_scale resd 1

    model_location resd 1
    ;model_matrix resd 9
    ;model_matrix_2 resd 9

    sin_value resd 1
    cos_value resd 1

    ; Generate model matrix function parameters
    ; generate_model_matrix(angle, scale, x, y, matrix_address)
    local_angle resd 1
    local_scale resd 1
    local_x resd 1
    local_y resd 1
    local_matrix_ptr resq 1
    local_sin resd 1
    local_cos resd 1

    triangle1 resb GameObject_size
    triangle2 resb GameObject_size
    ;align 16
    model_matrix resd 9
    model_matrix_2 resd 9

section .text
    global main

    extern printf

    extern glfwInit ;initialise glfw to use glfw. returns 1 (in eax) if succeed, 0 if fail
    extern glfwGetProcAddress
    extern glfwWindowHint ;what kind of window to make. two params, hint (which setting to configure) and value. 0x00022001 is the identifier for GLFW_CLIENT_API. value of zero means GLFW_NO_API, telling the system not to create a window
    extern glfwMakeContextCurrent
    extern glfwCreateWindow ;width height title monitor share. returns GLFWwindow*, a pointer to an obj. if succeed, pointer is in rax. if fail, rax is 0
    extern glfwWindowShouldClose ;one param, the pointer to the window
    extern glfwPollEvents ;processes pending events, no args and returns
    extern glfwSwapBuffers
    extern glfwDestroyWindow ;one param, window pointer. cleanup before exiting. ptr is invalid after cleanup
    extern glfwTerminate ;no params, exit glfw
    extern glfwGetError
    extern glfwGetKey
    extern glfwGetTime
    extern glfwSwapInterval

    extern glGetString
    extern glClearColor ;red green blue alpha/opacity, all floats. because its floats, it goes into xmm
    extern glClear

    extern sinf
    extern cosf

    extern generate_model_matrix

main:
    sub rsp, 40

    call glfwInit
    test eax, eax
    jz init_failed

    mov ecx, GLFW_CONTEXT_VERSION_MAJOR
    mov edx, 4 
    call glfwWindowHint

    mov ecx, GLFW_CONTEXT_VERSION_MINOR
    mov edx, 6 ; version 4.6
    call glfwWindowHint

    ; requests core profile
    mov ecx, GLFW_OPENGL_PROFILE
    mov edx, GLFW_OPENGL_CORE_PROFILE
    call glfwWindowHint

    mov ecx, 800
    mov edx, 600
    lea r8, [rel window_title]
    xor r9d, r9d
    mov qword [rsp+32], 0
    call glfwCreateWindow

    test rax, rax
    jz create_failed

    mov [rel window_ptr], rax ;pointer is stored in rax, so save to window_ptr

    mov rcx, [rel window_ptr]
    call glfwMakeContextCurrent ;subsequent opengl calls should operate on this windows context

    ; void glfwSwapInterval(int interval)
    mov ecx, 1
    call glfwSwapInterval

    lea rcx, [rel name_glGenVertexArrays]
    call glfwGetProcAddress ;returned function address stored in rax
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glGenVertexArrays], rax

    ; load all functions, because GLAD was not used
    lea rcx, [rel name_glCreateShader]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glCreateShader], rax

    lea rcx, [rel name_glShaderSource]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glShaderSource], rax

    lea rcx, [rel name_glCompileShader]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glCompileShader], rax

    lea rcx, [rel name_glGetShaderiv]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glGetShaderiv], rax

    lea rcx, [rel name_glCreateProgram]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glCreateProgram], rax

    lea rcx, [rel name_glAttachShader]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glAttachShader], rax

    lea rcx, [rel name_glLinkProgram]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glLinkProgram], rax

    lea rcx, [rel name_glGetProgramiv]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glGetProgramiv], rax

    lea rcx, [rel name_glGenBuffers]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glGenBuffers], rax

    lea rcx, [rel name_glBindBuffer]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glBindBuffer], rax

    lea rcx, [rel name_glBufferData]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glBufferData], rax

    lea rcx, [rel name_glBindVertexArray]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glBindVertexArray], rax

    lea rcx, [rel name_glVertexAttribPointer]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glVertexAttribPointer], rax

    lea rcx, [rel name_glEnableVertexAttribArray]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glEnableVertexAttribArray], rax

    lea rcx, [rel name_glUseProgram]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glUseProgram], rax

    lea rcx, [rel name_glDrawArrays]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glDrawArrays], rax

    lea rcx, [rel name_glGetUniformLocation]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glGetUniformLocation], rax

    lea rcx, [rel name_glUniform1f]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glUniform1f], rax

    lea rcx, [rel name_glUniformMatrix3fv]
    call glfwGetProcAddress
    test rax, rax
    jz func_load_failed
    mov [rel ptr_glUniformMatrix3fv], rax

    lea rcx, [rel msg_func_ok]
    call printf

    jmp func_load_done

func_load_failed:
    lea rcx, [rel msg_func_fail]
    call printf

    mov eax, 1
    jmp exit

func_load_done:
    ; void glClearColor(GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha)
    movss xmm0, [rel clear_red]
    movss xmm1, [rel clear_green]
    movss xmm2, [rel clear_blue]
    movss xmm3, [rel clear_alpha]
    call glClearColor ;sets the colour when the colour buffers are cleared

    ; GLuint glCreateShader(GLenum shaderType)
    mov ecx, GL_VERTEX_SHADER
    call [rel ptr_glCreateShader]

    test eax, eax
    jz shader_failed

    mov [rel vertex_shader], eax

    lea rax, [rel vertex_shader_src]
    mov [rel vertex_source_ptr], rax

    ; void glShaderSource(GLuint shader, GLsizei count, const GLchar **string, constGLint *length)
    mov ecx, [rel vertex_shader]
    mov edx, 1
    lea r8, [rel vertex_source_ptr]
    xor r9d, r9d
    call [rel ptr_glShaderSource]

    ; void glCompileShader(GLuint shader)
    mov ecx, [rel vertex_shader]
    call [rel ptr_glCompileShader]

    ; void glGetShaderiv(GLuint shader, GLenum pname, GLint *params)
    mov ecx, [rel vertex_shader]
    mov edx, GL_COMPILE_STATUS
    lea r8, [rel shader_status]
    call [rel ptr_glGetShaderiv]

    cmp dword [rel shader_status], 0
    je shader_failed

    ;====================================================================================
    ; Create fragment shader
    mov ecx, GL_FRAGMENT_SHADER
    call [rel ptr_glCreateShader]

    test eax, eax
    jz shader_failed

    mov [rel fragment_shader], eax

    lea rax, [rel fragment_shader_src]
    mov [rel fragment_source_ptr], rax

    ;gl shader src (shader, 1, &source_ptr, null)
    mov ecx, [rel fragment_shader]
    mov edx, 1
    lea r8, [rel fragment_source_ptr]
    xor r9d, r9d
    call [rel ptr_glShaderSource]

    ;compile shader

    mov ecx, [rel fragment_shader]
    call [rel ptr_glCompileShader]

    ;get shader iv(shader, gl_compile_status, &status)
    mov ecx, [rel fragment_shader]
    mov edx, GL_COMPILE_STATUS
    lea r8, [rel shader_status]
    call [rel ptr_glGetShaderiv]

    cmp dword [rel shader_status], 0
    je shader_failed

    lea rcx, [rel msg_shader_ok]
    call printf
    jmp shader_check_done

shader_failed:
    lea rcx, [rel msg_shader_fail]
    call printf

shader_check_done:

    ; GLuint glCreateProgram(void)
    call [rel ptr_glCreateProgram]

    test eax, eax 
    jz .createProgramFail 
    mov [rel program], eax

    ; Vertex shader
    ; glAttachShader(program, vshader)
    mov ecx, [rel program]
    mov edx, [rel vertex_shader]
    call [rel ptr_glAttachShader]

    ; void glLinkProgram(GLuint program);
    mov ecx, [rel program]
    call [rel ptr_glLinkProgram]

    ; void glGetProgramiv(GLuint program, GLenum pname, GLint *params)
    mov ecx, [rel program]
    mov rdx, GL_LINK_STATUS
    lea r8, [rel program_status]
    call [rel ptr_glGetProgramiv]

    lea rcx, [rel program_status_id]
    mov rdx, [rel program_status]
    call printf

    ; Fragment shader
    ; glAttachShader(program, vshader)
    mov ecx, [rel program]
    mov edx, [rel fragment_shader]
    call [rel ptr_glAttachShader]

    ; void glLinkProgram(GLuint program);
    mov ecx, [rel program]
    call [rel ptr_glLinkProgram]

    ; void glGetProgramiv(GLuint program, GLenum pname, GLint *params)
    mov ecx, [rel program]
    mov rdx, GL_LINK_STATUS
    lea r8, [rel program_status]
    call [rel ptr_glGetProgramiv]

    lea rcx, [rel program_status_id]
    mov rdx, [rel program_status] ; 1 shows that its success
    call printf

    ;================================================================================

    ; void glGenBuffers(GLsizei n, GLuint *buffers)
    mov ecx, 1 ; Generate one buffer
    lea rdx, [rel vbo] ; vbo where we store the buffer
    call [rel ptr_glGenBuffers]

    ; void glBindBuffer(GLenum target, GLuint buffer)
    mov ecx, GL_ARRAY_BUFFER
    mov rdx, [rel vbo]
    call [rel ptr_glBindBuffer]
    
    ; void glBufferData(GLenum target, GLsizeiptr size, const void *data, GLenum usage)
    mov ecx, GL_ARRAY_BUFFER
    mov rdx, 24 ; triangle 6 floats, each float 4 bytes.
    lea r8, [rel vertices]
    mov r9d, GL_STATIC_DRAW
    call [rel ptr_glBufferData]

    ; void glGenVertexArrays(GLsizei n, GLuint *arrays)
    mov ecx, 1
    lea rdx, [rel vao]
    call [rel ptr_glGenVertexArrays]

    ; void glBindVertexArray(GLuint array)
    mov rcx, [rel vao]
    call [rel ptr_glBindVertexArray]

    ; void glVertexAttribPointer(GLuint index, GLint size, GLenum type, GLboolean normalized, GLsizei stride, const void *pointer)
    sub rsp, 16

    xor ecx, ecx ; index = 0 because layout(location = 0)
    mov edx, 2 ; 2 components per vertex, default is 4
    mov r8d, GL_FLOAT
    xor r9d, r9d
    mov qword [rsp+32], 8 ; 8 bytes per vertex
    mov qword [rsp+40], 0

    call [rel ptr_glVertexAttribPointer]

    add rsp, 16

    ; void glEnableVertexAttribArray(GLuint index) index is 0 for now
    xor ecx, ecx
    call [rel ptr_glEnableVertexAttribArray]

    ; double glfwGetTime(void)
    call glfwGetTime
    movsd [rel previous_time], xmm0

    ; MARK: INIT: GameObject
    lea rax, [rel model_matrix]
    mov [rel triangle1 + GameObject.matrix], rax

    lea rax, [rel model_matrix_2]
    mov [rel triangle2 + GameObject.matrix], rax

    jmp loop

.createProgramFail:
    lea rcx, [rel msg_create_program_fail]
    call printf

    mov eax, 1
    jmp exit

loop:
    mov rcx, [rel window_ptr]
    call glfwWindowShouldClose
    test eax, eax
    jnz cleanup

    mov ecx, GL_COLOR_BUFFER_BIT
    call glClear ;paints the window GL_COLOR_BUFFER_BIT, clears the colour buffer with what was selected

    ; void glUseProgram(GLuint program)
    mov ecx, [rel program]
    call [rel ptr_glUseProgram]

    ; bind the VAO every frame
    mov rcx, [rel vao]
    call [rel ptr_glBindVertexArray]

    ; GLint glGetUniformLocation(GLuint program, const GLchar *name) Returns: 0 
    ; searches for name, returns location of name, a uniform variable defined in the GLSL shader
    mov ecx, [rel program]
    lea rdx, [rel uniform_model_name]
    call [rel ptr_glGetUniformLocation]
    mov [rel model_location], eax

    call glfwGetTime

    ; Calculate time difference
    ; for W, A, S, D:
    movsd xmm1, xmm0
    subsd xmm1, [rel previous_time]
    movsd [rel delta_time], xmm1
    movsd [rel previous_time], xmm0
    cvtsd2ss xmm0, [rel delta_time]
    mulss xmm0, [rel move_speed]
    movss [rel frame_movement], xmm0

    ; for Q, E:
    cvtsd2ss xmm0, [rel delta_time] ; Is this needed?
    mulss xmm0, [rel rotation_speed]
    movss [rel frame_rotation], xmm0

    ; for Z, X:
    cvtsd2ss xmm0, [rel delta_time]
    mulss xmm0, [rel scale_speed]
    movss [rel frame_scale], xmm0

    ; lea rcx, [rel print_float]
    ; movsd xmm1, [rel frame_movement]
    ; movq rdx, xmm1
    ; call printf

    ; generate_model_matrix(angle, scale, x, y, matrix_address) 
    ; matrix.asm
    ; generate model matrix TEST FUNCTION
    ; MARK: CONTINUE HERE
    ; movss xmm0, [rel angle_value]
    ; movss xmm1, [rel scale_value]
    ; movss xmm2, [rel x_position]
    ; movss xmm3, [rel y_position]

    ; lea rax, [rel model_matrix]
    ; mov [rsp+32], rax

    ; call generate_model_matrix

    ; ; void glUniformMatrix3fv(GLint location, GLsizei count, GLboolean transpose, const GLfloat *value)
    ; mov ecx, [rel model_location]
    ; mov edx, 1
    ; xor r8d, r8d
    ; lea r9, [rel model_matrix]
    ; call [rel ptr_glUniformMatrix3fv]

    ; ; void glDrawArrays(GLenum mode, GLint first, GLsizei count)
    ; mov ecx, GL_TRIANGLES
    ; xor edx, edx ; start at vertex index 0
    ; mov r8d, 3 ; process 3 vertices
    ; call [rel ptr_glDrawArrays]

    ; 2nd triangle
    movss xmm0, [rel angle_value_2]
    movss [rel triangle2 + GameObject.angle], xmm0

    movss xmm1, [rel scale_value_2]
    movss [rel triangle2 + GameObject.scale], xmm1
    
    movss xmm2, [rel x_position_2]
    movss [rel triangle2 + GameObject.x], xmm2
    
    movss xmm3, [rel y_position_2]
    movss [rel triangle2 + GameObject.y], xmm3
    
    lea rax, [rel model_matrix_2]
    mov [rel triangle2 + GameObject.matrix], rax

    lea rcx, [rel triangle2]
    call .update_object

    ; mov ecx, [rel model_location]
    ; mov edx, 1
    ; xor r8d, r8d
    ; lea r9, [rel model_matrix_2]
    ; call [rel ptr_glUniformMatrix3fv]

    ; mov ecx, GL_TRIANGLES
    ; xor edx, edx 
    ; mov r8d, 3 
    ; call [rel ptr_glDrawArrays]


    ; MARK: struc test 
    ; INITIAILISE at top of the script later?
    ; movss xmm0, [rel one]
    ; movss [rel triangle1 + GameObject.scale], xmm0

    ; movss xmm0, [rel half]
    ; movss [rel triangle2 + GameObject.scale], xmm1

    ; lea rax, [rel model_matrix]
    ; mov [rel triangle1 + GameObject.matrix], rax

    ; lea rax, [rel model_matrix_2]
    ; mov [rel triangle2 + GameObject.matrix], rax

    jmp .check_a_key

.update_object:
    sub rsp, 56 ;?

    mov [rsp+40], rcx

    movss xmm0, [rcx + GameObject.angle]
    movss xmm1, [rcx + GameObject.scale]
    movss xmm2, [rcx + GameObject.x]
    movss xmm3, [rcx + GameObject.y]

    mov rax, [rcx + GameObject.matrix]
    mov [rsp+32], rax

    call generate_model_matrix
    call .draw_object

    add rsp, 56
    ret

.draw_object:
    sub rsp, 40

    ; void glUniformMatrix3fv(GLint location, GLsizei count, GLboolean transpose, const GLfloat *value)
    mov rax, rcx ; rcx MUST contain GameObject*
    mov ecx, [rel model_location]
    mov edx, 1
    xor r8d, r8d
    mov r9, [rax + GameObject.matrix]
    call [rel ptr_glUniformMatrix3fv]

    ; void glDrawArrays(GLenum mode, GLint first, GLsizei count)
    mov ecx, GL_TRIANGLES
    xor edx, edx 
    mov r8d, 3 
    call [rel ptr_glDrawArrays]

    add rsp, 40
    ret

.check_a_key:
    ; int glfwGetKey(GLFWwindow *window, int key). Returns 1 if held down
    mov rcx, [rel window_ptr]
    mov edx, GLFW_KEY_A
    call glfwGetKey
    cmp eax, 1
    jne .check_d_key

    movss xmm0, [rel x_position]
    subss xmm0, [rel frame_movement]
    movss [rel x_position], xmm0

    movss xmm0, [rel x_position_2]
    subss xmm0, [rel frame_movement]
    movss [rel x_position_2], xmm0

.check_d_key:
    mov rcx, [rel window_ptr]
    mov edx, GLFW_KEY_D
    call glfwGetKey
    cmp eax, 1
    jne .check_w_key

    movss xmm0, [rel x_position]
    addss xmm0, [rel frame_movement]
    movss [rel x_position], xmm0

    movss xmm0, [rel x_position_2]
    addss xmm0, [rel frame_movement]
    movss [rel x_position_2], xmm0

.check_w_key:
    mov rcx, [rel window_ptr]
    mov edx, GLFW_KEY_W
    call glfwGetKey
    cmp eax, 1
    jne .check_s_key

    movss xmm0, [rel y_position]
    addss xmm0, [rel frame_movement]
    movss [rel y_position], xmm0

    movss xmm0, [rel y_position_2]
    addss xmm0, [rel frame_movement]
    movss [rel y_position_2], xmm0

.check_s_key:
    mov rcx, [rel window_ptr]
    mov edx, GLFW_KEY_S
    call glfwGetKey
    cmp eax, 1
    jne .check_q_key

    movss xmm0, [rel y_position]
    subss xmm0, [rel frame_movement]
    movss [rel y_position], xmm0

    movss xmm0, [rel y_position_2]
    subss xmm0, [rel frame_movement]
    movss [rel y_position_2], xmm0

.check_q_key:
    mov rcx, [rel window_ptr]
    mov edx, GLFW_KEY_Q
    call glfwGetKey
    cmp eax, 1
    jne .check_e_key 

    ; Rotate somehow
    movss xmm0, [rel angle_value]
    addss xmm0, [rel frame_rotation]
    movss [rel angle_value], xmm0

    movss xmm0, [rel angle_value_2]
    subss xmm0, [rel frame_rotation]
    movss [rel angle_value_2], xmm0

.check_e_key:
    mov rcx, [rel window_ptr]
    mov edx, GLFW_KEY_E
    call glfwGetKey
    cmp eax, 1
    jne .check_z_key

    movss xmm0, [rel angle_value]
    subss xmm0, [rel frame_rotation]
    movss [rel angle_value], xmm0

    movss xmm0, [rel angle_value_2]
    addss xmm0, [rel frame_rotation]
    movss [rel angle_value_2], xmm0

.check_z_key:
    mov rcx, [rel window_ptr]
    mov edx, GLFW_KEY_Z
    call glfwGetKey
    cmp eax, 1
    jne .check_x_key

    movss xmm0, [rel scale_value]
    addss xmm0, [rel frame_scale]
    movss xmm1, [rel max_scale]
    comiss xmm0, xmm1
    ja .up_scale_fix
    movss [rel scale_value], xmm0
    jmp .check_x_key

.up_scale_fix:
    movss [rel scale_value], xmm1

.check_x_key:
    mov rcx, [rel window_ptr]
    mov edx, GLFW_KEY_X
    call glfwGetKey
    cmp eax, 1
    jne movement_done

    movss xmm0, [rel scale_value]
    subss xmm0, [rel frame_scale]
    movss xmm1, [rel min_scale]
    comiss xmm0, xmm1
    jb .down_scale_fix
    movss [rel scale_value], xmm0
    jmp movement_done

.down_scale_fix:
    movss [rel scale_value], xmm1

movement_done:
    mov rcx, [rel window_ptr]
    call glfwSwapBuffers ;swaps back and front buffers to make the new frame visible

    call glfwPollEvents
    jmp loop

cleanup:
    mov rcx, [rel window_ptr]
    call glfwDestroyWindow

    call glfwTerminate

    xor eax, eax
    jmp exit

create_failed:
    ;debugging
    lea rcx, [rel error_description]
    call glfwGetError ;eax is error code, save in edx

    mov edx, eax
    mov r8, [rel error_description]
    test r8, r8
    jnz .have_description

    lea r8, [rel no_error_msg]

    call glfwTerminate
    mov eax, 1
    jmp exit

.have_description:
    lea rcx, [rel error_format]
    call printf

    call glfwTerminate
    mov eax, 1
    jmp exit

init_failed:
    mov eax, 1

exit:
    add rsp, 40
    ret
