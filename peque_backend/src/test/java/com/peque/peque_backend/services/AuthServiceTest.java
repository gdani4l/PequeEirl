package com.peque.peque_backend.services;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import org.mockito.junit.jupiter.MockitoExtension;

import com.peque.peque_backend.dtos.RegistroRequestDTO;
import com.peque.peque_backend.models.Usuario;
import com.peque.peque_backend.repositories.UsuarioRepository;

@ExtendWith(MockitoExtension.class)
class AuthServiceTest {

    @Mock
    private UsuarioRepository usuarioRepository;

    @InjectMocks
    private AuthService authService;

    @Test
    void reg_correo_duplicado() {
        RegistroRequestDTO request = new RegistroRequestDTO();
        request.setCorreo("gdani4l981@gmail.com");

        Usuario usuarioExistente = new Usuario();
        usuarioExistente.setCorreo("gdani4l981@gmail.com");

        when(usuarioRepository.findByCorreo("gdani4l981@gmail.com"))
                .thenReturn(Optional.of(usuarioExistente));
        String resultado = authService.registrar(request);

        assertEquals("El correo ya está registrado", resultado);

        verify(usuarioRepository).findByCorreo("gdani4l981@gmail.com");

        verify(usuarioRepository, never())
                .existsByNumeroDocumento(anyString());

        verify(usuarioRepository, never())
                .save(any(Usuario.class));
    }
}