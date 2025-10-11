#include "io_rgb_tasks.h"
#include "hardware/gpio.h"
#include "FreeRTOS.h"
#include "task.h"
#include <stdio.h>

// ================== Config de build ==================
#ifndef GPIO_IN_PIN
#define GPIO_IN_PIN        18      // Clock/nível vindo da FPGA
#endif

#ifndef LED_ACTIVE_LOW
#define LED_ACTIVE_LOW     1       // 1 = comum-ânodo (nível baixo acende)
#endif

// ---------------- Definição dos pinos do LED RGB ----------------
#define LED_R_PIN          13
#define LED_G_PIN          11
#define LED_B_PIN          12

// ---------------- Periodicidade de amostragem -------------------
#define SCAN_MS            2u      // 2 ms: bom compromisso p/ nível humano

// ---------------- Utilidades LED -----------------
static inline void led_all_off(void) {
#if LED_ACTIVE_LOW
    gpio_put(LED_R_PIN, 1);
    gpio_put(LED_G_PIN, 1);
    gpio_put(LED_B_PIN, 1);
#else
    gpio_put(LED_R_PIN, 0);
    gpio_put(LED_G_PIN, 0);
    gpio_put(LED_B_PIN, 0);
#endif
}

static inline void led_green_follow(bool level_high) {
#if LED_ACTIVE_LOW
    // R e B sempre APAGADOS; G segue o nível (alto=apagado, baixo=aceso)
    gpio_put(LED_R_PIN, 1);
    gpio_put(LED_B_PIN, 1);
    gpio_put(LED_G_PIN, level_high ? 0 : 1);  // GPIO=1 -> G=0 (aceso); GPIO=0 -> G=1 (apagado)
#else
    gpio_put(LED_R_PIN, 0);
    gpio_put(LED_B_PIN, 0);
    gpio_put(LED_G_PIN, level_high ? 1 : 0);  // ativo-alto
#endif
}

// --------------- Tarefa: espelha nível do GPIO18 no LED verde ---------------
static void tarefa_gpio18_espelhar_led(void *arg) {
    (void)arg;

    // Entrada (FPGA dirige o pino; sem pulls internos)
    gpio_init(GPIO_IN_PIN);
    gpio_set_dir(GPIO_IN_PIN, GPIO_IN);
    gpio_disable_pulls(GPIO_IN_PIN);

    // LEDs
    gpio_init(LED_R_PIN); gpio_set_dir(LED_R_PIN, GPIO_OUT);
    gpio_init(LED_G_PIN); gpio_set_dir(LED_G_PIN, GPIO_OUT);
    gpio_init(LED_B_PIN); gpio_set_dir(LED_B_PIN, GPIO_OUT);
    led_all_off();

    TickType_t wake = xTaskGetTickCount();
    const TickType_t SCAN_TKS = pdMS_TO_TICKS(SCAN_MS);

    for (;;) {
        vTaskDelayUntil(&wake, SCAN_TKS);

        // Espelha o nível lido diretamente no verde
        bool level = gpio_get(GPIO_IN_PIN);
        led_green_follow(level);
    }
}

// --------------- Starter -----------------
BaseType_t io_rgb_tasks_start(void) {
    TaskHandle_t th = NULL;
    BaseType_t ok = xTaskCreate(
        tarefa_gpio18_espelhar_led, "gpio18_led",
        512, NULL, (tskIDLE_PRIORITY + 2), &th);
    if (ok != pdPASS) return errCOULD_NOT_ALLOCATE_REQUIRED_MEMORY;
    return pdPASS;
}
