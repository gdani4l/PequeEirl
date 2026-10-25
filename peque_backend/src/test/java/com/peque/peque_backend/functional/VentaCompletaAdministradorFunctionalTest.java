package com.peque.peque_backend.functional;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Duration;
import java.util.List;

import org.junit.jupiter.api.AfterEach;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.openqa.selenium.By;
import org.openqa.selenium.ElementClickInterceptedException;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.edge.EdgeOptions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

class VentaCompletaAdministradorFunctionalTest {

    private static final String FRONTEND_URL = "http://localhost:4200";
    private static final String CORREO_ADMIN = "gdani4l981@gmail.com";
    private static final String PASSWORD_ADMIN = "admin";
    private static final Duration ESPERA_NORMAL = Duration.ofSeconds(20);
    private static final Duration ESPERA_MFA = Duration.ofMinutes(3);

    private WebDriver driver;
    private WebDriverWait wait;

    @BeforeEach
    void prepararNavegador() {
        EdgeOptions opciones = new EdgeOptions();
        opciones.addArguments("--start-maximized");
        opciones.addArguments("--disable-notifications");

        driver = new EdgeDriver(opciones);
        wait = new WebDriverWait(driver, ESPERA_NORMAL);
    }

    @AfterEach
    void cerrarNavegador() {
        if (driver != null) {
            driver.quit();
        }
    }

    @Test
    void administrador_realizaVentaQr_yLaVisualizaEnMovimientos() throws Exception {
        iniciarSesionComoAdministrador();
        guardarEvidencia("01-login-administrador");

        int movimientosAntes = contarMovimientos();
        abrirModulo("Ventas");

        agregarPrimerProductoDisponible();
        guardarEvidencia("02-producto-agregado");

        abrirPantallaDePago();
        completarDatosDeBoleta();
        seleccionarPagoTarjeta();

        generarQrTarjeta();
        guardarEvidencia("03-qr-generado");
        esperarConfirmacionEnCaja();
        guardarEvidencia("04-pago-confirmado-en-caja");
        verificarVentaEnMovimientos(movimientosAntes);
        guardarEvidencia("05-venta-en-movimientos");
    }

    private void iniciarSesionComoAdministrador() throws InterruptedException {
        driver.get(FRONTEND_URL + "/login");

        WebElement correo = wait.until(ExpectedConditions.visibilityOfElementLocated(
                By.cssSelector(".login-body input[type='email']")));
        WebElement password = driver.findElement(By.id("login-password"));

        escribirLento(correo, CORREO_ADMIN);
        escribirLento(password, PASSWORD_ADMIN);
        driver.findElement(By.cssSelector(".btn-submit")).click();

        wait.until(d -> d.getCurrentUrl().contains("/inicio")
                || !d.findElements(By.cssSelector("input[placeholder='000000']")).isEmpty());

        if (!driver.getCurrentUrl().contains("/inicio")) {
            System.out.println();
            System.out.println("cod mfa");

            new WebDriverWait(driver, ESPERA_MFA)
                    .until(ExpectedConditions.urlContains("/inicio"));
        }

        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector(".sidebar-card")));
        assertTrue(driver.findElement(By.tagName("body")).getText().contains("Admin. cuentas"),
                "La sesion iniciada no corresponde a un administrador");
    }

    private int contarMovimientos() {
        abrirModulo("Movimientos");
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector("h2.mov-title")));
        wait.until(d -> d.findElements(By.cssSelector(".mov-loading")).isEmpty());
        return driver.findElements(By.cssSelector(".mov-table tbody .btn-comprobante")).size();
    }

    private void abrirModulo(String nombre) {
        cerrarAlertaSiEstaVisible();
        WebElement boton = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(
                "//button[contains(@class,'sidebar-btn')][contains(normalize-space(.),'" + nombre + "')]")));
        desplazarYClick(boton);
        pausa(700);
    }

    private void cerrarAlertaSiEstaVisible() {
        List<WebElement> alertas = driver.findElements(By.cssSelector(".alert-overlay"));
        if (alertas.isEmpty() || !alertas.get(0).isDisplayed()) {
            return;
        }

        List<WebElement> botonesCerrar = driver.findElements(By.cssSelector(".alert-overlay .alert-close"));
        if (!botonesCerrar.isEmpty()) {
            botonesCerrar.get(0).click();
        } else {
            alertas.get(0).click();
        }
        wait.until(ExpectedConditions.invisibilityOfElementLocated(By.cssSelector(".alert-overlay")));
    }

    private void agregarPrimerProductoDisponible() {
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector("table.tabla-productos")));
        wait.until(d -> !d.findElements(By.cssSelector("table.tabla-productos tbody .btn-add")).isEmpty());

        List<WebElement> filas = driver.findElements(By.cssSelector("table.tabla-productos tbody tr"));
        WebElement filaDisponible = filas.stream()
                .filter(fila -> !fila.findElements(By.cssSelector(".btn-add")).isEmpty())
                .filter(fila -> leerEntero(fila.findElement(By.cssSelector("td.stock")).getText()) > 0)
                .findFirst()
                .orElseThrow(() -> new AssertionError("No existe un producto con stock disponible"));

        desplazarYClick(filaDisponible.findElement(By.cssSelector(".btn-add")));
        WebElement agregar = wait.until(ExpectedConditions.elementToBeClickable(
                By.cssSelector(".selector .btn-agregar")));
        desplazarYClick(agregar);

        wait.until(d -> !d.findElements(By.cssSelector(".carrito-item")).isEmpty());
        assertFalse(driver.findElements(By.cssSelector(".carrito-item")).isEmpty(),
                "El producto no se agrego a la lista de venta");
    }

    private void abrirPantallaDePago() {
        WebElement pagar = wait.until(ExpectedConditions.elementToBeClickable(
                By.cssSelector(".ventas-carrito .btn-pagar")));
        desplazarYClick(pagar);
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector(".pago-container")));
        assertTrue(driver.findElement(By.tagName("body")).getText().contains("Finalizar Venta"));
    }

    private void completarDatosDeBoleta() throws InterruptedException {
        WebElement dni = wait.until(ExpectedConditions.visibilityOfElementLocated(
                By.cssSelector("input[placeholder='DNI']")));
        WebElement cliente = driver.findElement(By.cssSelector("input[placeholder='Cliente']"));
        WebElement correo = driver.findElement(By.cssSelector("input[placeholder='nombre@dominio.com']"));

        escribirLento(dni, "71865407");
        escribirLento(cliente, "Daniel Guerrero");
        escribirLento(correo, CORREO_ADMIN);
    }

    private void seleccionarPagoTarjeta() {
        WebElement tarjeta = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(
                "//button[contains(@class,'pago-btn')][contains(normalize-space(.),'Tarjeta')]")));
        desplazarYClick(tarjeta);
    }

    private void generarQrTarjeta() {
        WebElement generarQr = wait.until(ExpectedConditions.elementToBeClickable(
                By.cssSelector(".pago-derecha .btn-pagar")));
        desplazarYClick(generarQr);

        WebElement imagenQr = new WebDriverWait(driver, Duration.ofSeconds(30))
                .until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector("img.qr-imagen")));
        assertTrue(imagenQr.getAttribute("src").startsWith("data:image/"),
                "No se genero una imagen QR valida");
    }

    private void esperarConfirmacionEnCaja() {
        System.out.println();
        System.out.println("PAGO CON TARJETA: escanea el QR con tu celular y completa el pago.");
        System.out.println("No cierres Edge. La prueba esperara hasta 5 minutos.");

        new WebDriverWait(driver, Duration.ofMinutes(5)).until(
                ExpectedConditions.invisibilityOfElementLocated(By.cssSelector(".qr-overlay")));
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector(".ventas-container")));
    }

    private void verificarVentaEnMovimientos(int movimientosAntes) {
        abrirModulo("Movimientos");
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector("h2.mov-title")));
        wait.until(d -> d.findElements(By.cssSelector(".mov-loading")).isEmpty());

        wait.until(d -> d.findElements(By.cssSelector(".mov-table tbody .btn-comprobante")).size()
                > movimientosAntes);

        List<WebElement> filas = driver.findElements(By.cssSelector(".mov-table tbody tr"));
        assertTrue(filas.stream().anyMatch(fila -> fila.getText().contains("PAGADA")),
                "La venta confirmada no aparece con estado PAGADA en Movimientos");
    }

    private void escribirLento(WebElement campo, String texto) throws InterruptedException {
        campo.clear();
        for (char caracter : texto.toCharArray()) {
            campo.sendKeys(String.valueOf(caracter));
            Thread.sleep(55);
        }
    }

    private void desplazarYClick(WebElement elemento) {
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].scrollIntoView({block:'center'});", elemento);
        pausa(350);
        try {
            elemento.click();
        } catch (ElementClickInterceptedException e) {
            cerrarAlertaSiEstaVisible();
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", elemento);
        }
    }

    private int leerEntero(String texto) {
        try {
            return Integer.parseInt(texto.replaceAll("[^0-9]", ""));
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    private void guardarEvidencia(String nombre) {
        try {
            Path carpeta = Path.of("target", "selenium-evidencias");
            Files.createDirectories(carpeta);
            Path destino = carpeta.resolve(nombre + ".png");
            Files.copy(((TakesScreenshot) driver).getScreenshotAs(OutputType.FILE).toPath(),
                    destino, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
            System.out.println("Evidencia guardada en: " + destino.toAbsolutePath());
        } catch (IOException e) {
            System.out.println("No se pudo guardar la evidencia: " + e.getMessage());
        }
    }

    private void pausa(long milisegundos) {
        try {
            Thread.sleep(milisegundos);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException("La prueba fue interrumpida", e);
        }
    }
}
