package com.peque.peque_backend.functional;

import static org.junit.jupiter.api.Assertions.assertEquals;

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

class ModoOscuroFunctionalTest {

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
    void modoOscuro_seActiva_yPermaneceDespuesDeRecargar()
            throws InterruptedException {

        driver.get("http://localhost:4200/login");

        JavascriptExecutor js = (JavascriptExecutor) driver;
        js.executeScript(
                "localStorage.setItem('token', 'token-funcional-prueba');" +
                "localStorage.setItem('usuario', arguments[0]);" +
                "localStorage.setItem('peque-theme', 'light');",
                "{\"idUsuario\":1,\"nombre\":\"Administrador\",\"apellidoPat\":\"Prueba\",\"rol\":\"ADMIN\"}");

        driver.navigate().refresh();
        driver.get("http://localhost:4200/inicio");
        Thread.sleep(1500);

        assertEquals("light", obtenerTemaActual());

        WebElement botonTema = wait.until(
                ExpectedConditions.elementToBeClickable(By.cssSelector(".btn-theme")));
        botonTema.click();

        wait.until(driver -> "dark".equals(obtenerTemaActual()));
        assertEquals("dark", obtenerTemaGuardado());
        assertEquals("Claro", botonTema.getText().trim());

        Thread.sleep(1800);
        driver.navigate().refresh();

        wait.until(driver -> "dark".equals(obtenerTemaActual()));
        assertEquals("dark", obtenerTemaGuardado());

        Thread.sleep(3000);
    }

    private String obtenerTemaActual() {
        return String.valueOf(((JavascriptExecutor) driver)
                .executeScript("return document.documentElement.dataset.theme;"));
    }

    private String obtenerTemaGuardado() {
        return String.valueOf(((JavascriptExecutor) driver)
                .executeScript("return localStorage.getItem('peque-theme');"));
    }
}
