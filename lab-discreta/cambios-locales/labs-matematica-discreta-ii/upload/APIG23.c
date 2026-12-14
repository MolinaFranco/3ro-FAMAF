#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>
#include "APIG23.h"
#include "ArrayList.h"
#include "VertexAVLTree.h"

#define MAX_LINE_CHARS 10000 + 1

struct Grafo__St
{
    u32 vertex_count;
    u32 edge_count;
    u32 delta;
    u32 *vertexs_names;
    ArrayList *vertex_list;
};

struct Graph_Tree_Iterator_Helper
{
    u32 index;
    u32 *names;
};

void Graph_Tree_Iterator(VertexAVLTree Node, void *extra)
{
    struct Graph_Tree_Iterator_Helper *helper = extra;
    VertexAVLTree_set_node_id(Node, helper->index);
    u32 vertex_name = VertexAVLTree_get_node_name(Node);
    helper->names[helper->index] = vertex_name;
    helper->index += 1;
}

struct Edge
{
    u32 vertex1;
    u32 vertex2;
};

Grafo ConstruirGrafo()
{
    // Ignore comments:
    char buf[MAX_LINE_CHARS];
    char *result = fgets(buf, MAX_LINE_CHARS, stdin);
    if (result == NULL)
    {
        return NULL;
    }
    while (buf[0] == 'c')
    {
        result = fgets(buf, MAX_LINE_CHARS, stdin);
        if (result == NULL)
        {
            return NULL;
        }
    }

    u32 vertexs_count;
    u32 edges_count;
    u32 res = sscanf(buf, "p edge %u %u", &vertexs_count, &edges_count);
    if (res != 2)
    {
        return NULL;
    }

    // Requerimos almenos 2 vertices y un lado
    if (vertexs_count < 2 || edges_count < 1)
    {
        return NULL;
    }

    Grafo graph = malloc(sizeof(struct Grafo__St));
    graph->vertex_count = vertexs_count;
    graph->edge_count = edges_count;
    graph->vertexs_names = calloc(vertexs_count, sizeof(u32));
    graph->vertex_list = calloc(vertexs_count, sizeof(ArrayList));
    if (graph->vertex_list == NULL)
    {
        return NULL;
    }
    ArrayList edges = ArrayList_with_capacity(sizeof(struct Edge), edges_count);
    if (edges == NULL)
    {
        return NULL;
    }
    VertexAVLTree vertex_tree = NULL;
    for (int i = 0; i < edges_count; ++i)
    { // Complejidad O(2MLog(N))
        struct Edge edge;
        res = fscanf(stdin, "e %d %d\n", &edge.vertex1, &edge.vertex2);
        if (res != 2)
        {
            return NULL;
        }
        ArrayList_addItem(edges, &edge);
        vertex_tree = VertexAVLTree_insert(VertexAVLTree_insert(vertex_tree, edge.vertex1, 0), edge.vertex2, 0);
    }

    struct Graph_Tree_Iterator_Helper helper;
    helper.index = 0;
    helper.names = graph->vertexs_names;
    VertexAVLTree_BFS_foreach(vertex_tree, &Graph_Tree_Iterator, &helper); // Complejidad O(N)

    for (int i = 0; i < edges_count; i++)
    { // Complejidad O(2M(Log N))
        struct Edge edge = *(struct Edge *)ArrayList_getItem(edges, i);
        // Busco de cada lado del arbol el vertice de ahi obtengo su id
        // Podriamos ver de hacer esta busqueda en una sola llamada, teniendo Log(N) y no 2Log(N) TODO!
        VertexAVLTree vertex1 = VertexAVLTree_search(vertex_tree, edge.vertex1);
        VertexAVLTree vertex2 = VertexAVLTree_search(vertex_tree, edge.vertex2);
        u32 vertex1_id = VertexAVLTree_get_node_id(vertex1);
        u32 vertex2_id = VertexAVLTree_get_node_id(vertex2);

        if (graph->vertex_list[vertex1_id] == NULL)
        {
            graph->vertex_list[vertex1_id] = ArrayList_init(sizeof(u32));
        }
        if (graph->vertex_list[vertex2_id] == NULL)
        {
            graph->vertex_list[vertex2_id] = ArrayList_init(sizeof(u32));
        };

        ArrayList_addItem(graph->vertex_list[vertex1_id], &vertex2_id);
        ArrayList_addItem(graph->vertex_list[vertex2_id], &vertex1_id);
    }

    // Calculamos el Delta del Grafo.
    u32 delta = 0;
    for (u32 i = 0; i < vertexs_count; i++)
    { // Complejidad O(N)
        u32 vertex_delta = ArrayList_getLength(graph->vertex_list[i]);
        if (delta < vertex_delta)
            delta = vertex_delta;
    }
    graph->delta = delta;


    // Complejidad O(2M(Log N) + N + 2M(Log N) + N) = O (4M(Log N) + 2N) = Aprox O(M(Log N) + N)
    // TODO! FALTA LIBERAR MEMORIA.

    // for(u32 i = 0; i < vertexs_count; i++) {
    //     for(u32 u = 0; u < Grado(i, graph); u++) {
    //         printf("e %d %d\n", Nombre(i, graph), Nombre(IndiceVecino(u, i, graph), graph));
    //     }
    // }

    ArrayList_destroy(edges);
    VertexAVLTree_destroy(vertex_tree);
    return graph;
}

void DestruirGrafo(Grafo G)
{
    for (u32 i = 0; i < G->vertex_count; i++)
    {
        ArrayList_destroy(G->vertex_list[i]);
    }
    free(G->vertex_list);
    free(G->vertexs_names);
    free(G);
    G = NULL;
}

u32 NumeroDeVertices(Grafo G)
{
    return G->vertex_count;
}

u32 NumeroDeLados(Grafo G)
{
    return G->edge_count;
}

u32 Delta(Grafo G)
{
    return G->delta;
}

u32 Nombre(u32 i, Grafo G)
{
    return G->vertexs_names[i];
}

u32 Grado(u32 i, Grafo G)
{
    return ArrayList_getLength(G->vertex_list[i]);
}

u32 IndiceVecino(u32 j, u32 i, Grafo G)
{
    return *(u32 *)ArrayList_getItem(G->vertex_list[i], j);
}
