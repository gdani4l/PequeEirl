package com.peque.peque_backend.services;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;
import org.mockito.junit.jupiter.MockitoExtension;

import com.peque.peque_backend.repositories.DetalleVentaRepository;
import com.peque.peque_backend.repositories.VentaRepository;

@ExtendWith(MockitoExtension.class)
class ReporteServiceTest {

    @Mock
    private VentaRepository ventaRepository;

    @Mock
    private DetalleVentaRepository detalleVentaRepository;

    @InjectMocks
    private ReporteService reporteService;

    @Test
    void getVentas() {
        List<Map<String, Object>> resultado = reporteService.getVentas("desconocido", null, null);

        assertTrue(resultado.isEmpty());
        verifyNoInteractions(ventaRepository, detalleVentaRepository);
    }

    @Test
    void getHoraPunta() {
        when(ventaRepository.findAll()).thenReturn(List.of());

        List<Map<String, Object>> resultado = reporteService.getHoraPunta();

        assertEquals(24, resultado.size());
        assertEquals("00:00", resultado.get(0).get("label"));
        assertEquals(0, resultado.get(0).get("ventas"));
        assertEquals(new BigDecimal("0.00"), resultado.get(0).get("monto"));
        assertEquals("23:00", resultado.get(23).get("label"));
    }
}
