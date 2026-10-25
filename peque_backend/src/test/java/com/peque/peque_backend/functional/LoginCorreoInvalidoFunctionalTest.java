package com.peque.peque_backend.functional;

import java.time.Duration;

import org.junit.jupiter.api.AfterEach;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.edge.EdgeOptions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

class LoginCorreoInvalidoFunctionalTest {

    private WebDriver driver;
    private WebDriverWait wait;

    private void escribirLento(
            WebElement campo,
            String texto,
            long milisegundos
    ) throws InterruptedException {

        for (char caracter : texto.toCharArray()) {
            campo.sendKeys(String.valueOf(caracter));
            Thread.sleep(milisegundos);
        }
    }

    @BeforeEach
    void prepararNavegador() {
        EdgeOptions opciones = new EdgeOptions();

        opciones.addArguments("--window-size=1280,800");

        driver = new EdgeDriver(opciones);
        wait = new WebDriverWait(driver, Duration.ofSeconds(5));
    }

    @AfterEach
    void cerrarNavegador() {
        if (driver != null) {
            driver.quit();
        }
    }

    @Test
    void login_conCorreoInvalido_muestraMensajeDeValidacion()
            throws InterruptedException {

        driver.get("http://localhost:4200/login");
        Thread.sleep(1500);

        WebElement correo = wait.until(
                ExpectedConditions.visibilityOfElementLocated(
                        By.cssSelector("input[type='email']")
                )
        );

        WebElement password = driver.findElement(
                By.id("login-password")
        );

        WebElement botonIngresar = driver.findElement(
                By.cssSelector(".btn-submit")
        );

        escribirLento(correo, "agfdsagfdssdfg", 120);
        Thread.sleep(500);

        escribirLento(password, "12345678", 120);
        Thread.sleep(1000);

        botonIngresar.click();

        WebElement mensaje = wait.until(
                ExpectedConditions.visibilityOfElementLocated(
                        By.cssSelector(".alert-message")
                )
        );

        assertEquals(
                "Ingrese un correo electrónico válido",
                mensaje.getText()
        );

        assertTrue(driver.getCurrentUrl().contains("/login"));

        Thread.sleep(3000);
    }
}
