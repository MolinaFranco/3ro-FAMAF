#ifndef VERTEXAVLTREE_H
#define VERTEXAVLTREE_H

#include "EstructuraGrafo23.h"

typedef struct VertexAVLTreeNode *VertexAVLTree;

VertexAVLTree VertexAVLTree_init();

void VertexAVLTree_destroy(VertexAVLTree T);

VertexAVLTree VertexAVLTree_insert(VertexAVLTree T, u32 vertex_name, u32 vertex_id);

u32 VertexAVLTree_get_node_name(VertexAVLTree N);

u32 VertexAVLTree_get_node_id(VertexAVLTree N);

u32 VertexAVLTree_set_node_name(VertexAVLTree N, u32 name);

u32 VertexAVLTree_set_node_id(VertexAVLTree N, u32 id);

VertexAVLTree VertexAVLTree_search(VertexAVLTree N, u32 vertex_name);

void VertexAVLTree_BFS_foreach(VertexAVLTree N, void (*iterator_function)(VertexAVLTree Node, void *extra), void *extra);

#endif