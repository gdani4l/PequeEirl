package com.peque.peque_backend.services;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import com.peque.peque_backend.models.EstadoVenta;
import com.peque.peque_backend.models.Usuario;
import com.peque.peque_backend.models.Venta;
import com.peque.peque_backend.repositories.DetalleVentaRepository;
import com.peque.peque_backend.repositories.VentaRepository;

@ExtendWith(MockitoExtension.class)
class MisVentasServiceTest {

    @Mock
    private VentaRepository ventaRepository;

    @Mock
    private DetalleVentaRepository detalleVentaRepository;

    @Mock
    private PdfService pdfService;

    @InjectMocks
    private MisVentasService misVentasService;

    @Test
    void listarMisVentas_sinVentas_retornaListaVacia() {
        when(ventaRepository.findByUsuarioId(1)).thenReturn(List.of());

        List<Map<String, Object>> resultado = misVentasService.listarMisVentas(1);

        assertTrue(resultado.isEmpty());
    }

    @Test
    void resumen_conVentaPagadaYAnulada_soloSumaLaPagada() {
        Venta pagada = crearVenta(new BigDecimal("100.00"), "PAGADA");
        Venta anulada = crearVenta(new BigDecimal("50.00"), "ANULADA");
        when(ventaRepository.findByUsuarioId(1)).thenReturn(List.of(pagada, anulada));

        Map<String, Object> resumen = misVentasService.resumen(1);

        assertEquals(1, resumen.get("totalVentas"));
        assertEquals(new BigDecimal("100.00"), resumen.get("totalIngresos"));
        assertEquals(new BigDecimal("100.00"), resumen.get("ticketPromedio"));
        assertEquals(1, resumen.get("ventasAnuladas"));
    }

    @Test
    void comprobanteDelPropietario_conUsuarioAjeno_lanzaExcepcion() {
        Usuario propietario = new Usuario();
        propietario.setId_usuario(1);

        Venta venta = new Venta();
        venta.setId_venta(10);
        venta.setUsuario(propietario);
        when(ventaRepository.findById(10)).thenReturn(Optional.of(venta));

        SecurityException error = assertThrows(
                SecurityException.class,
                () -> misVentasService.comprobanteDelPropietario(10, 2));

        assertEquals("No autorizado para descargar este comprobante", error.getMessage());
        verifyNoInteractions(detalleVentaRepository, pdfService);
    }

    private Venta crearVenta(BigDecimal total, String estado) {
        Venta venta = new Venta();
        venta.setTotal_pago(total);
        venta.setFecha_venta(LocalDateTime.now());
        venta.setEstadoVenta(new EstadoVenta(estado));
        return venta;
    }
}
