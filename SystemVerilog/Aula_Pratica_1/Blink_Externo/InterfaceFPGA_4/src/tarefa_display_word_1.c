// src/tarefa_display_word6.c
#include "tarefa_display_word_1.h"

#include "pico/stdlib.h"
#include "FreeRTOS.h"
#include "task.h"
#include "semphr.h"

#include "oled_display.h"
#include "oled_context.h"
#include "numeros_medios.h"
#include "ssd1306_text.h"
#include "hardware/gpio.h"

#include <stdio.h>
#include <string.h>
#include <stdbool.h>
#include <stdint.h>

// -------- Pino do clock da FPGA --------
#ifndef GPIO_IN_PIN
#define GPIO_IN_PIN 18
#endif

// ======= Render de dígitos MEDIOS (16x24) =======
#define LARGURA_MED       16
#define BYTES_POR_COL      8    // cada coluna da fonte tem 8 bytes (páginas 0..7)
#define PAGINAS_USADAS     3
#define PAGINA_SRC_BASE    5    // origem no bitmap: páginas 5,6,7 (bytes 5..7)
#define PAGINA_DESTINO     5    // destino no OLED: páginas 5,6,7 (parte inferior)

static void desenhar_cabecalho(void)
{
    uint8_t *buf  = oled.ram_buffer;
    uint8_t w_pix = (uint8_t)oled.width;
    uint8_t h_pix = (uint8_t)oled.height;

    ssd1306_draw_utf8_multiline(buf, 0, 0,
        "GPIO18 replicada nos 6 bits", w_pix, h_pix);
}

static void exibir_bitmap_medio(ssd1306_t *d, uint8_t x, const uint8_t *bmp)
{
    // Copia 16 colunas × 3 páginas (24 px) das páginas 5..7 DA FONTE
    // para as páginas 5..7 DO DISPLAY
    for (uint8_t col = 0; col < LARGURA_MED; col++) {
        for (uint8_t page = 0; page < PAGINAS_USADAS; page++) {
            // Fonte: bytes 5,6,7 (PAGINA_SRC_BASE + page)
            size_t src_index = (size_t)(col * BYTES_POR_COL + (PAGINA_SRC_BASE + page));
            // Destino no buffer do OLED: páginas 5,6,7 (PAGINA_DESTINO + page)
            size_t dst_pos   = (size_t)((PAGINA_DESTINO + page) * d->width + (x + col));

            if (src_index < (LARGURA_MED * BYTES_POR_COL) && dst_pos < d->bufsize) {
                d->ram_buffer[dst_pos] = bmp[src_index];
            }
        }
    }
}

static inline void exibir_digito_medio_01(ssd1306_t *d, char c, uint8_t x)
{
    const uint8_t *bmp = NULL;
    if (c == '0')      bmp = numeros_medios[0];
    else if (c == '1') bmp = numeros_medios[1];
    if (bmp) exibir_bitmap_medio(d, x, bmp);
}

static void desenhar_bits_gpio18(bool level)
{
    oled_clear(&oled);

    // Cabeçalho
    desenhar_cabecalho();

    // Valor replicado em 6 dígitos (1 para nível alto, 0 para baixo)
    const char c = level ? '1' : '0';

    const uint8_t largura = LARGURA_MED;   // 16
    const uint8_t gap     = 2;             // 2 px
    const uint8_t total_w = (uint8_t)(6 * largura + 5 * gap);
    uint8_t x0 = (oled.width > total_w) ? (uint8_t)((oled.width - total_w) / 2) : 0;

    uint8_t x = x0;
    for (int i = 0; i < 6; i++) {
        exibir_digito_medio_01(&oled, c, x);
        x = (uint8_t)(x + largura + gap);
    }

    // Rodapé textual para depuração
    char linha[24];
    snprintf(linha, sizeof(linha), "GPIO18: %c", c);
    ssd1306_draw_utf8_multiline(oled.ram_buffer, 0, 16, linha, oled.width, oled.height);

    oled_render(&oled);
}

// ======= Tarefa =======
#define PERIOD_MS  80u

static void task_display_word6(void *arg)
{
    (void)arg;
    printf("[OLED] tarefa_display_word6 iniciada (GPIO18 -> OLED)\n");

    // *** NÃO configurar GPIO18 aqui ***
    // Outra tarefa já inicializou/definiu pull/dir. Aqui apenas lemos.

    int8_t ultimo = -1; // força refresh inicial
    TickType_t dt = pdMS_TO_TICKS(PERIOD_MS);

    for (;;) {
        bool level = gpio_get(GPIO_IN_PIN);

        if ((int8_t)level != ultimo) {
            ultimo = (int8_t)level;
            if (xSemaphoreTake(mutex_oled, pdMS_TO_TICKS(100))) {
                desenhar_bits_gpio18(level);
                xSemaphoreGive(mutex_oled);
            }
        }
        vTaskDelay(dt);
    }
}

void criar_tarefa_display_word6(UBaseType_t prio, UBaseType_t core_mask)
{
    TaskHandle_t th = NULL;
    BaseType_t ok = xTaskCreate(task_display_word6, "disp6",
                                1024, NULL, prio, &th);
    configASSERT(ok == pdPASS);
    vTaskCoreAffinitySet(th, core_mask);
}
