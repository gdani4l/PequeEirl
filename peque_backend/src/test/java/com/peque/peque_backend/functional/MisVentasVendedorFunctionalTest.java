package com.peque.peque_backend.functional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.time.Duration;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.edge.EdgeOptions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

class MisVentasVendedorFunctionalTest {

    private WebDriver driver;
    private WebDriverWait wait;

    @BeforeEach
    void prepararNavegador() {
        EdgeOptions opciones = new EdgeOptions();
        opciones.addArguments("--window-size=1280,800");

        driver = new EdgeDriver(opciones);
        wait = new WebDriverWait(driver, Duration.ofSeconds(8));
    }

    @AfterEach
    void cerrarNavegador() {
        if (driver != null) {
            driver.quit();
        }
    }

    @Test
    void vendedor_puedeAbrirMisVentas_yNoVeOpcionesDeAdministrador()
            throws InterruptedException {

        driver.get("http://localhost:4200/login");

        JavascriptExecutor js = (JavascriptExecutor) driver;
        js.executeScript(
                "localStorage.setItem('token', 'token-funcional-prueba');" +
                "localStorage.setItem('usuario', arguments[0]);",
                "{\"idUsuario\":2,\"nombre\":\"Usuario\",\"apellidoPat\":\"Prueba\",\"rol\":\"VENDEDOR\"}");

        driver.get("http://localhost:4200/inicio");
        Thread.sleep(1500);

        WebElement botonMisVentas = wait.until(
                ExpectedConditions.elementToBeClickable(
                        By.xpath("//button[contains(normalize-space(.), 'Mis Ventas')]")));

        assertTrue(driver.findElements(
                By.xpath("//button[contains(normalize-space(.), 'Movimientos')]")).isEmpty());
        assertTrue(driver.findElements(
                By.xpath("//button[contains(normalize-space(.), 'Admin. cuentas')]")).isEmpty());

        botonMisVentas.click();
        Thread.sleep(1200);

        WebElement titulo = wait.until(
                ExpectedConditions.visibilityOfElementLocated(By.cssSelector(".mis-title")));

        assertEquals("Mis Ventas", titulo.getText().trim());
        assertTrue(driver.getCurrentUrl().contains("/inicio"));

        Thread.sleep(3000);
    }
}
