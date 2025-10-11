#include <stdio.h>
#include <stdbool.h>
#include "pico/stdlib.h"
#include "hardware/gpio.h"

#include "FreeRTOS.h"
#include "task.h"
#include "semphr.h"

// ==== Onda quadrada ====
#include "tarefa_onda_quadrada.h"

// ==== OLED ====
#include "oled_display.h"
#include "oled_context.h"      // expõe 'oled' e 'mutex_oled'

// ==== Tarefa OLED (sua) ====
// Implementada em algum src/tarefa_display_word6.c
void criar_tarefa_display_word6(UBaseType_t prio, UBaseType_t core_mask);

// ================== CONFIGS ==================
#define CORE0_MASK  ( (UBaseType_t)(1u << 0) )
#define CORE1_MASK  ( (UBaseType_t)(1u << 1) )

#define PRIO_OLED   (tskIDLE_PRIORITY + 2)  // OLED um pouco acima da onda

int main(void) {
    stdio_init_all();
    printf("=== INICIANDO: Onda Quadrada + OLED (WORD6) ===\n");

    // -------- OLED: init + mutex --------
    if (!oled_init(&oled)) {
        printf("Falha ao inicializar OLED!\n");
        while (true) { tight_loop_contents(); }
    }
    mutex_oled = xSemaphoreCreateMutex();
    configASSERT(mutex_oled != NULL);

    // Cria a tarefa de exibição no OLED (ajuste o core conforme desejar)
    criar_tarefa_display_word6(PRIO_OLED, CORE1_MASK);

    // -------- Onda quadrada (nível inicial ALTO; opção A no módulo da tarefa) --------
    tarefa_onda_quadrada_cfg_t cfg = {
        .gpio_wave          = 18,
        .gpio_led_r         = 13,
        .gpio_led_g         = 11,
        .gpio_led_b         = 12,
        .led_active_low     = false,     // true se seu RGB for comum-ânodo

        .task_name          = "onda_sq",
        .task_priority      = (tskIDLE_PRIORITY + 1),
        .task_stack         = 1024,
        .core_affinity_mask = (1u << 1)  // core 1; use 0 para sem afinidade
    };

    BaseType_t ok = tarefa_onda_quadrada_start(&cfg, NULL);
    configASSERT(ok == pdPASS);

    // -------- Scheduler --------
    vTaskStartScheduler();
    while (true) { /* nunca deve chegar aqui */ }
    return 0;
}
