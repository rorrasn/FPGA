// inc/tarefa_display_word_1.h
#ifndef TAREFA_DISPLAY_WORD_1_H
#define TAREFA_DISPLAY_WORD_1_H

#include "FreeRTOS.h"

// Cria a tarefa que lê a GPIO18 e replica seu valor (0/1) nos 6 dígitos do OLED.
//  - prio: prioridade da tarefa
//  - core_mask: afinidade de núcleo (bit 0 = core0, bit 1 = core1)
void criar_tarefa_display_word_1(UBaseType_t prio, UBaseType_t core_mask);

#endif // TAREFA_DISPLAY_WORD_1_H
