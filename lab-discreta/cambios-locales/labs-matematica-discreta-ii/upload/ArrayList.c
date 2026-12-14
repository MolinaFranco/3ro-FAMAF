#include "ArrayList.h"
#include "stdlib.h"
#include "stdio.h"
#include "string.h"

struct ArrayList_S
{
    u32 capacity;
    u32 length;
    u32 elem_size;
    void *items;
};

ArrayList ArrayList_build(u32 elem_size, u32 initial_capacity)
{
    if (elem_size == 0)
    {
        exit(1);
    }
    ArrayList AL = malloc(sizeof(struct ArrayList_S));
    if (AL == NULL)
        return NULL;
    AL->elem_size = elem_size;
    AL->capacity = initial_capacity;
    AL->length = 0;
    AL->items = calloc(initial_capacity, AL->elem_size);
    if (AL->items == NULL)
        return NULL;
    return AL;
}

ArrayList ArrayList_init(u32 elem_size)
{
    return ArrayList_build(elem_size, 1);
}

ArrayList ArrayList_with_capacity(u32 elem_size, u32 initial_capacity)
{
    return ArrayList_build(elem_size, initial_capacity);
}

void ArrayList_resize(ArrayList AL)
{
    AL->capacity *= 2;
    AL->items = realloc(AL->items, AL->capacity * AL->elem_size);
}

void ArrayList_destroy(ArrayList AL)
{
    free(AL->items);
    free(AL);
}

void *ArrayList_getItem(ArrayList AL, u32 index)
{
    if (index >= AL->length)
    {
        exit(1);
    }
    char *base = AL->items; // Cast necesario para que el compilador sume los bytes correctamente.
    return base + index * AL->elem_size;
}

void ArrayList_addItem(ArrayList AL, void *value)
{
    if (AL->length == AL->capacity)
    {
        AL->capacity = AL->capacity * 2;
        AL->items = realloc(AL->items, AL->capacity * AL->elem_size);
    }
    char *dest = AL->items; // Cast necesario para que el compilador sume los bytes correctamente.
    memcpy(dest + AL->length * AL->elem_size, value, AL->elem_size);
    AL->length += 1;
}

u32 ArrayList_getLength(ArrayList AL)
{
    return AL->length;
}
