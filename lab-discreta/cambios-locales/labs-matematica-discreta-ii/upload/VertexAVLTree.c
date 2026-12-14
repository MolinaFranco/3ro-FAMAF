#include "VertexAVLTree.h"
#include <stdio.h>
#include <stdlib.h>

struct VertexData {
    u32 name;
    u32 id;
};

struct VertexAVLTreeNode
{
    struct VertexData vertex; // informacion del nodo
    struct VertexAVLTreeNode *left;
    struct VertexAVLTreeNode *right;
    int height; // altura de este nodo
};

int max(int a, int b) {
    return (a > b) ? a : b;
}

// Altura del arbol
int height(VertexAVLTree N)
{
    if (N == NULL)
        return 0;
    return N->height;
}

VertexAVLTree VertexAVLTree_init(u32 vertex_name, u32 vertex_id) {
    struct VertexAVLTreeNode * node = malloc(sizeof(struct VertexAVLTreeNode));
    node->vertex.name = vertex_name;
    node->vertex.id = vertex_id;
    node->left = NULL;
    node->right = NULL;
    node->height = 1; //El nuevo nodo se agrega inicialmente en la hoja
    return node;
}

void VertexAVLTree_destroy(VertexAVLTree N) {
    if (N == NULL) {
        return;
    }
    // Recursively delete left and right subtrees
    VertexAVLTree_destroy(N->left);
    VertexAVLTree_destroy(N->right);
    // Delete current node
    free(N);
}

//rotar para la derecha el subarbol
VertexAVLTree rightRotate(VertexAVLTree y){
    VertexAVLTree x = y->left;
    VertexAVLTree T2 = x->right;

    //rotacion
    x->right = y;
    y->left = T2;

    //actualizar alturas
    y->height = max(height(y->left), height(y->right)) + 1;
    x->height = max(height(x->left), height(x->right)) + 1;

    //retornar nueva raiz
    return x;
}

//rotar para la izquierda el subarbol
VertexAVLTree leftRotate(VertexAVLTree y){
    VertexAVLTree x = y->right;
    VertexAVLTree T2 = x->left;

    //rotacion
    x->left = y;
    y->right = T2;

    //actualizar alturas
    y->height = max(height(y->left), height(y->right)) + 1;
    x->height = max(height(x->left), height(x->right)) + 1;

    //retornar nueva raiz
    return x;
}

//obtiene el balance del nodo
int get_balance(VertexAVLTree N)
{
    if (N == NULL)
        return 0;
    return height(N->left) - height(N->right);
}

//inserta un nodo
VertexAVLTree VertexAVLTree_insert(VertexAVLTree N, u32 vertex_name, u32 vertex_id)
{
    //1. insertar normalmente
    if (N == NULL)
        return VertexAVLTree_init(vertex_name, vertex_id);

    if (vertex_name < N->vertex.name)
        N->left = VertexAVLTree_insert(N->left, vertex_name, vertex_id);
    else if (vertex_name > N->vertex.name)
        N->right = VertexAVLTree_insert(N->right, vertex_name, vertex_id);
    else //no se permiten valores duplicados
        return N;

    //2. actualizar la altura del nodo
    N->height = max(height(N->left), height(N->right)) + 1;
   
   int balance = get_balance(N);
    if (balance > 1 && vertex_name < N->left->vertex.name) {
    return rightRotate(N);
  }
  if (balance < -1 && vertex_name > N->right->vertex.name) {
    return leftRotate(N);
  }
    if (balance > 1 && vertex_name > N->left->vertex.name) {
    N->left = leftRotate(N->left);
    return rightRotate(N);
  }
  if (balance < -1 && vertex_name < N->right->vertex.name) {
    N->right = rightRotate(N->right);
    return leftRotate(N);
  }
  return N;
}

// Busca un nodo
VertexAVLTree VertexAVLTree_search(VertexAVLTree N, u32 vertex_name) {
    if (N == NULL) { 
        return NULL;
    }
    if (vertex_name == N->vertex.name) {
        return N;
    }
    if (vertex_name < N->vertex.name) {
        return VertexAVLTree_search(N->left, vertex_name); 
    }
    return VertexAVLTree_search(N->right, vertex_name);
}

u32 VertexAVLTree_get_node_name(VertexAVLTree N) {
    return N->vertex.name;
}

u32 VertexAVLTree_get_node_id(VertexAVLTree N) {
    return N->vertex.id;
}

u32 VertexAVLTree_set_node_name(VertexAVLTree N, u32 name) {
    N->vertex.name = name;
}

u32 VertexAVLTree_set_node_id(VertexAVLTree N, u32 id) {
    N->vertex.id = id;
}


void VertexAVLTree_BFS_foreach(VertexAVLTree N, void (* iterator_function)(VertexAVLTree Node, void* extra), void * extra) {
   if (N == NULL) {
        return;
    }
    VertexAVLTree_BFS_foreach(N->left, iterator_function, extra);
    iterator_function(N, extra);
    VertexAVLTree_BFS_foreach(N->right, iterator_function, extra);
}