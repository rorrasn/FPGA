#include <stdio.h>
#include <stdbool.h>
#include "pico/stdlib.h"
#include "hardware/gpio.h"
#include "FreeRTOS.h"
#include "task.h"

// ==== OLED ====
#include "oled_display.h"
#include "oled_context.h"      // expõe 'oled' e 'mutex_oled'

// ==== Tarefa OLED (sua) ====
void criar_tarefa_display_word6(UBaseType_t prio, UBaseType_t core_mask);

// ==== Starter da tarefa do LED (io_rgb_tasks.c) ====
#include "io_rgb_tasks.h"      // BaseType_t io_rgb_tasks_start(void)

// ================== CONFIGS ==================
#define CORE0_MASK  ( (UBaseType_t)(1u << 0) )
#define CORE1_MASK  ( (UBaseType_t)(1u << 1) )
#define PRIO_OLED      (tskIDLE_PRIORITY + 2)

int main(void) {
    stdio_init_all();
    printf("=== INICIANDO SISTEMA (GPIO18 -> LED & OLED WORD6) ===\n");

    // Inicializa OLED e cria mutex
    if (!oled_init(&oled)) {
        printf("Falha ao inicializar OLED!\n");
        while (true) { tight_loop_contents(); }
    }
    mutex_oled = xSemaphoreCreateMutex();
    configASSERT(mutex_oled != NULL);

    // Tarefa de exibição no OLED (fixa no CORE 1)
    criar_tarefa_display_word6(PRIO_OLED, CORE1_MASK);

    // Tarefa do LED (do módulo io_rgb_tasks.c: branco sem clock; VERDE<->APAGADO com clock)
    BaseType_t ok = io_rgb_tasks_start();
    configASSERT(ok == pdPASS);

    // Scheduler
    vTaskStartScheduler();
    while (true) { /* nunca chega aqui */ }
    return 0;
}
