package com.peque.peque_backend.services;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;
import org.mockito.junit.jupiter.MockitoExtension;

import com.peque.peque_backend.dtos.DetalleVentaDTO;
import com.peque.peque_backend.models.Producto;
import com.peque.peque_backend.repositories.ProductoRepository;

@ExtendWith(MockitoExtension.class)
class VentaServiceTest {

    @Mock
    private ProductoRepository productoRepository;

    @InjectMocks
    private VentaService ventaService;

    @Test
    void calcularTotalConIgv() {
        Producto producto = new Producto();
        producto.setPrecio_unitario(new BigDecimal("10.00"));

        DetalleVentaDTO detalle = new DetalleVentaDTO();
        detalle.setIdProducto(1);
        detalle.setCantidad(new BigDecimal("2"));

        when(productoRepository.findById(1)).thenReturn(Optional.of(producto));

        BigDecimal total = ventaService.calcularTotalConIgv(List.of(detalle));

        assertEquals(new BigDecimal("23.60"), total);
    }

    @Test
    void calcularSubtotal_conCarritoVacio() {
        RuntimeException error = assertThrows(
                RuntimeException.class,
                () -> ventaService.calcularSubtotal(Collections.emptyList()));

        assertEquals("La venta debe tener al menos un producto", error.getMessage());
        verifyNoInteractions(productoRepository);
    }
}
