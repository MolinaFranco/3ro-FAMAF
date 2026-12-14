#ifndef ARRAYLIST_H
#define ARRAYLIST_H

#include "EstructuraGrafo23.h"


typedef struct ArrayList_S* ArrayList;

ArrayList ArrayList_init(u32 elem_size);

ArrayList ArrayList_with_capacity(u32 elem_size, u32 initial_capacity);

void ArrayList_destroy(ArrayList AL);

void* ArrayList_getItem(ArrayList AL, u32 index);

// void ArrayList_setItem(ArrayList AL, u32 index, void* value);

void ArrayList_addItem(ArrayList AL, void* value);

u32 ArrayList_getLength(ArrayList AL);


#endif


