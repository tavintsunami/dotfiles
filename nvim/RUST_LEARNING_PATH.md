# 🦀 Plano de Estudos: Rust do Zero ao Avançado

**Para programadores vindos de Java/Kotlin**

---

## 📅 Cronograma Sugerido (12 Semanas)

### **Semana 1-2: Fundamentos e Ownership**
### **Semana 3-4: Tipos e Estruturas de Dados**
### **Semana 5-6: Generics, Traits e Lifetimes**
### **Semana 7-8: Error Handling e Programação Funcional**
### **Semana 9-10: Concorrência e Async**
### **Semana 11-12: Projeto Prático**

---

## 🎯 Semana 1-2: Fundamentos e Ownership

### O que aprender:
- [x] Instalação e setup (✅ Você já tem!)
- [ ] Variáveis e mutabilidade
- [ ] Tipos básicos
- [ ] **OWNERSHIP** (conceito fundamental do Rust)
- [ ] Borrowing e References
- [ ] Slices

### Exercícios práticos:
1. **Calculadora simples** - Operações básicas
2. **Conversor de temperatura** - C° ↔ F°
3. **Jogo de adivinhação** - Input do usuário

### Código de exemplo (comece com isso):
```rust
fn main() {
    // Mutabilidade EXPLÍCITA (diferente de Java)
    let imutavel = 5;
    let mut mutavel = 10;
    mutavel += 5;
    
    // Ownership - a variável "dono" é movida
    let s1 = String::from("hello");
    let s2 = s1; // s1 não pode mais ser usado!
    // println!("{}", s1); // ERRO! s1 foi movido
    
    // Borrowing - empresta sem transferir ownership
    let s3 = String::from("world");
    usa_string(&s3); // & = borrow
    println!("{}", s3); // s3 ainda pode ser usado!
}

fn usa_string(s: &String) {
    println!("{}", s);
}
```

### 🔑 Conceitos-chave vs Java/Kotlin:

| Conceito | Java/Kotlin | Rust |
|----------|-------------|------|
| Variáveis | `final` para imutável | `let` = imutável por padrão |
| Mutabilidade | Padrão | `let mut` = explícito |
| GC | Sim | NÃO! Ownership system |
| Null | `null`/`null` | `Option<T>` (type-safe) |

---

## 🎯 Semana 3-4: Tipos e Estruturas de Dados

### O que aprender:
- [ ] Structs (similar a classes, mas sem herança)
- [ ] Enums (MUITO mais poderosos que em Java!)
- [ ] Pattern matching
- [ ] Vectors, HashMaps
- [ ] Strings (str vs String)

### Exercícios práticos:
1. **Sistema de biblioteca** - Structs e métodos
2. **Máquina de estados** - Enums e pattern matching
3. **Agenda de contatos** - HashMap e CRUD

### Código de exemplo:
```rust
// Enum poderoso (diferente de Java!)
enum Result<T, E> {
    Ok(T),
    Err(E),
}

// Struct (como class, mas sem herança)
struct User {
    name: String,
    age: u32,
}

// Implementação (como métodos de classe)
impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
    
    fn greet(&self) {
        println!("Olá, sou {}", self.name);
    }
}

// Pattern matching (MUITO melhor que switch)
fn processar_resultado(resultado: Result<i32, String>) {
    match resultado {
        Ok(valor) => println!("Sucesso: {}", valor),
        Err(erro) => println!("Erro: {}", erro),
    }
}
```

### 🔑 Conceitos-chave:

| Conceito | Java/Kotlin | Rust |
|----------|-------------|------|
| Classes | Sim | NÃO! Structs + traits |
| Herança | `extends` | Composition + traits |
| Enums | Valores simples | Podem conter dados! |
| Null safety | `?.` (Kotlin) | `Option<T>` |

---

## 🎯 Semana 5-6: Generics, Traits e Lifetimes

### O que aprender:
- [ ] Generics (similar, mas mais poderoso)
- [ ] Traits (como interfaces + mixins)
- [ ] Lifetimes (NOVO conceito!)
- [ ] Trait objects
- [ ] Closures

### Exercícios práticos:
1. **Coleção genérica** - Vec customizado
2. **Cache com traits** - Implementar trait `Cache`
3. **Parser de texto** - Lifetimes na prática

### Código de exemplo:
```rust
// Trait (como interface em Java)
trait Drawable {
    fn draw(&self);
}

// Implementar trait
struct Circle {
    radius: f64,
}

impl Drawable for Circle {
    fn draw(&self) {
        println!("Desenhando círculo de raio {}", self.radius);
    }
}

// Generic com trait bound
fn desenhar_tudo<T: Drawable>(items: Vec<T>) {
    for item in items {
        item.draw();
    }
}

// Lifetimes (garante que referências são válidas)
fn maior<'a>(x: &'a str, y: &'a str) -> &'a str {
    if x.len() > y.len() {
        x
    } else {
        y
    }
}
```

### 🔑 Lifetimes (NOVO!):
```rust
// 'a = lifetime annotation
// Garante que a referência retornada vive pelo menos
// tanto quanto as referências de entrada

fn exemplo<'a>(texto: &'a str) -> &'a str {
    &texto[0..5] // Retorna parte do texto
}
```

---

## 🎯 Semana 7-8: Error Handling e Programação Funcional

### O que aprender:
- [ ] `Result<T, E>` e `Option<T>`
- [ ] Operator `?` (propagação de erros)
- [ ] Iterators e métodos funcionais
- [ ] map, filter, fold, etc
- [ ] Custom errors

### Exercícios práticos:
1. **Parser JSON** - Result para erros
2. **Pipeline de dados** - Iterators e map/filter
3. **Leitor de CSV** - Error handling completo

### Código de exemplo:
```rust
use std::fs::File;
use std::io::Read;

// Propagação de erros com ?
fn ler_arquivo(path: &str) -> Result<String, std::io::Error> {
    let mut file = File::open(path)?; // ? propaga o erro
    let mut contents = String::new();
    file.read_to_string(&mut contents)?;
    Ok(contents)
}

// Programação funcional
fn processar_numeros(numeros: Vec<i32>) -> Vec<i32> {
    numeros
        .iter()
        .filter(|&&n| n > 0)      // Apenas positivos
        .map(|&n| n * 2)          // Dobra
        .collect()                 // Coleta em Vec
}

// Match vs if let
fn usar_opcional(valor: Option<i32>) {
    // Forma verbosa
    match valor {
        Some(v) => println!("Valor: {}", v),
        None => println!("Sem valor"),
    }
    
    // Forma concisa (when em Kotlin)
    if let Some(v) = valor {
        println!("Valor: {}", v);
    }
}
```

---

## 🎯 Semana 9-10: Concorrência e Async

### O que aprender:
- [ ] Threads (similar a Java)
- [ ] Message passing com channels
- [ ] Shared state com Arc e Mutex
- [ ] async/await (como Kotlin coroutines)
- [ ] tokio runtime

### Exercícios práticos:
1. **Web scraper concorrente** - Threads + channels
2. **Chat server** - Async + tokio
3. **Worker pool** - Concorrência na prática

### Código de exemplo:
```rust
use std::sync::{Arc, Mutex};
use std::thread;

// Threads (similar a Java)
fn exemplo_threads() {
    let handles: Vec<_> = (0..10)
        .map(|i| {
            thread::spawn(move || {
                println!("Thread {}", i);
            })
        })
        .collect();
    
    for handle in handles {
        handle.join().unwrap();
    }
}

// Shared state (Arc = Atomic Reference Count)
fn exemplo_shared_state() {
    let counter = Arc::new(Mutex::new(0));
    let mut handles = vec![];
    
    for _ in 0..10 {
        let counter = Arc::clone(&counter);
        let handle = thread::spawn(move || {
            let mut num = counter.lock().unwrap();
            *num += 1;
        });
        handles.push(handle);
    }
    
    for handle in handles {
        handle.join().unwrap();
    }
    
    println!("Resultado: {}", *counter.lock().unwrap());
}

// Async/await (como Kotlin coroutines)
use tokio;

#[tokio::main]
async fn main() {
    let result = buscar_dados().await;
    println!("{:?}", result);
}

async fn buscar_dados() -> Result<String, reqwest::Error> {
    let body = reqwest::get("https://api.example.com")
        .await?
        .text()
        .await?;
    Ok(body)
}
```

### 🔑 Conceitos de Concorrência:

| Conceito | Java | Kotlin | Rust |
|----------|------|--------|------|
| Threads | `Thread` | `Thread` | `thread::spawn` |
| Async | `CompletableFuture` | `suspend fun` | `async fn` |
| Locks | `synchronized` | `Mutex` | `Mutex<T>` |
| Safety | Runtime errors | Runtime errors | **Compile-time!** |

---

## 🎯 Semana 11-12: Projeto Prático

Escolha UM projeto para solidificar seu aprendizado:

### 1. **API REST com Actix-web**
- CRUD completo
- Autenticação JWT
- Banco de dados (PostgreSQL)
- Testes

### 2. **CLI Tool**
- Parser de argumentos (clap)
- Leitura/escrita de arquivos
- Processamento paralelo
- Progress bars

### 3. **Web Scraper**
- Requests HTTP async
- Parsing HTML
- Concorrência
- Export para CSV/JSON

### 4. **Chat Server**
- WebSockets
- Rooms/channels
- Broadcasting
- State management

---

# 🧠 HEAP vs STACK: Entendendo a Memória

## O que são Stack e Heap?

**SIM, são reais!** Não são abstrações. São regiões FÍSICAS da RAM do seu computador.

### 🔷 **STACK (Pilha)**

**Analogia:** Pilha de pratos - você só pode adicionar/remover do topo.

**Características:**
- ✅ **Muito rápida** (acesso O(1))
- ✅ **Tamanho fixo** conhecido em compile-time
- ✅ **Alocação/desalocação automática**
- ❌ **Tamanho limitado** (~8MB típico)
- ❌ **Dados vivem apenas no escopo**

**Armazenado na stack:**
```rust
fn exemplo() {
    let x: i32 = 5;           // 4 bytes na stack
    let y: f64 = 3.14;        // 8 bytes na stack
    let array: [i32; 3] = [1, 2, 3]; // 12 bytes na stack
    
    // Todos são desalocados automaticamente ao sair do escopo!
} // <- AQUI a stack é "liberada" instantaneamente
```

**Memória física:**
```
┌──────────────┐ ← Topo da stack (cresce para baixo)
│ array[2] = 3 │  
│ array[1] = 2 │  
│ array[0] = 1 │  
│ y = 3.14    │  
│ x = 5       │  
└──────────────┘ ← Base da stack
```

### 🔶 **HEAP (Montão)**

**Analogia:** Biblioteca - você pode pegar qualquer livro de qualquer prateleira.

**Características:**
- ❌ **Mais lenta** (precisa buscar espaço livre)
- ✅ **Tamanho dinâmico** (runtime)
- ❌ **Requer gerenciamento** (GC ou ownership)
- ✅ **Muito maior** (GB disponíveis)
- ✅ **Dados podem viver além do escopo**

**Armazenado na heap:**
```rust
fn exemplo() {
    // String armazena dados NA HEAP
    let s: String = String::from("hello"); 
    // ↑ Ponteiro na stack → dados na heap
    
    // Vec armazena dados NA HEAP
    let v: Vec<i32> = vec![1, 2, 3, 4, 5];
    // ↑ Ponteiro na stack → dados na heap
    
    // Box aloca explicitamente na heap
    let b: Box<i32> = Box::new(5);
    // ↑ Ponteiro na stack → dado na heap
}
```

**Memória física:**
```
STACK:                    HEAP:
┌──────────────┐         ┌──────────────────┐
│ b (ptr) ────────────→  │ 5                │
│ v (ptr) ────────────→  │ [1, 2, 3, 4, 5]  │
│ s (ptr) ────────────→  │ "hello"          │
└──────────────┘         └──────────────────┘
```

## 🎯 Como Java/Kotlin lidam com isso?

### Java/Kotlin:
```java
// TUDO É REFERÊNCIA (exceto primitivos)
String s = new String("hello"); // Heap
Integer x = 5;                  // Autoboxing → Heap
List<Integer> list = new ArrayList<>(); // Heap

// Garbage Collector limpa automaticamente
// Você NÃO controla quando
```

### Rust:
```rust
// Controle EXPLÍCITO
let x: i32 = 5;              // Stack
let s: String = String::from("hello"); // Heap

// Ownership garante limpeza DETERMINÍSTICA
// Você SABE exatamente quando é liberado!
```

## 📊 Comparação Visual

```
┌─────────────────────────────────────────┐
│           PROCESSOS NA RAM              │
├─────────────────────────────────────────┤
│                                         │
│  CÓDIGO DO PROGRAMA (Text segment)     │
│  (Instruções assembly)                  │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  DADOS ESTÁTICOS (Data segment)        │
│  (Variáveis globais, constantes)       │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│  HEAP  ▲                                │
│        │ (Cresce para cima)             │
│        │                                │
│        │  - String                      │
│        │  - Vec                         │
│        │  - Box                         │
│        │  - Rc/Arc                      │
│        │                                │
│        │                                │
│  LIVRE │                                │
│        │                                │
│        │                                │
│        │                                │
│        ▼ (Cresce para baixo)            │
│  STACK                                  │
│                                         │
│  - Variáveis locais                    │
│  - Parâmetros de função                │
│  - Endereços de retorno                │
│                                         │
└─────────────────────────────────────────┘
```

## 🔬 Exemplo Completo: Stack vs Heap

```rust
fn main() {
    // STACK
    let x = 5;                    // 4 bytes na stack
    let y = 10;                   // 4 bytes na stack
    
    // HEAP
    let s1 = String::from("Rust"); // Ponteiro na stack → "Rust" na heap
    let s2 = s1;                   // Move ownership! s1 inválido
    
    // Clone se você quer copiar
    let s3 = s2.clone();           // Copia dados da heap
    
    println!("s2: {}, s3: {}", s2, s3); // Ambos válidos
}

// Quando main() termina:
// 1. Stack é liberada automaticamente (x, y)
// 2. Heap é liberada pelo ownership (s2, s3 dropped)
```

## 🎭 Por que Rust é diferente?

### Problema em C/C++:
```c
int* ptr = malloc(sizeof(int)); // Aloca na heap
*ptr = 5;
// Esquecer de dar free() = MEMORY LEAK!
```

### Solução do Java/Kotlin:
```java
String s = new String("hello"); // Heap
// GC limpa... mas QUANDO? 🤷
// Pausas imprevisíveis!
```

### Solução do Rust:
```rust
{
    let s = String::from("hello"); // Heap
    // Usa s...
} // <- Automaticamente liberado AQUI!
  // Sem GC, sem memory leaks!
```

## 🏆 Vantagens do Sistema Rust:

1. **Zero-cost abstractions** - Sem GC = Sem pausas
2. **Previsível** - Você sabe EXATAMENTE quando memória é liberada
3. **Seguro** - Impossível ter use-after-free ou double-free
4. **Rápido** - Performance de C/C++ com segurança

---

# 🌐 Como Redes Funcionam (Basics)

## 📡 Modelo OSI Simplificado

```
┌─────────────────────────────────┐
│  7. APLICAÇÃO (HTTP, FTP, DNS)  │  Você programa aqui!
├─────────────────────────────────┤
│  4. TRANSPORTE (TCP, UDP)       │  Conexões confiáveis
├─────────────────────────────────┤
│  3. REDE (IP)                   │  Roteamento
├─────────────────────────────────┤
│  2. ENLACE (Ethernet, WiFi)     │  Envio físico
├─────────────────────────────────┤
│  1. FÍSICA (Cabos, ondas)       │  Hardware
└─────────────────────────────────┘
```

## 🔌 Como um Request HTTP funciona?

### 1. **Você digita:** `https://exemplo.com`

### 2. **DNS Lookup:**
```
Seu PC: "Qual o IP de exemplo.com?"
DNS Server: "É 93.184.216.34"
```

### 3. **TCP Handshake (3-way):**
```
Você:     SYN         →  Servidor
Servidor: SYN-ACK     →  Você
Você:     ACK         →  Servidor
✅ Conexão estabelecida!
```

### 4. **TLS Handshake (HTTPS):**
```
1. Client Hello (versões TLS, ciphers)
2. Server Hello (certificado, cipher escolhido)
3. Troca de chaves
4. ✅ Canal criptografado!
```

### 5. **HTTP Request:**
```http
GET / HTTP/1.1
Host: exemplo.com
User-Agent: Mozilla/5.0
Accept: text/html
```

### 6. **HTTP Response:**
```http
HTTP/1.1 200 OK
Content-Type: text/html
Content-Length: 1234

<!DOCTYPE html>
<html>...
```

## 🎯 Conceitos Importantes

### IP Address (Endereço)
```
IPv4: 192.168.1.1 (4 bytes)
IPv6: 2001:0db8:85a3::8a2e:0370:7334 (16 bytes)

Analogia: Endereço de uma casa
```

### Port (Porta)
```
80:   HTTP
443:  HTTPS
22:   SSH
3000: Desenvolvimento

Analogia: Número do apartamento
```

### TCP vs UDP

| Característica | TCP | UDP |
|----------------|-----|-----|
| Confiável | ✅ Sim | ❌ Não |
| Ordem garantida | ✅ Sim | ❌ Não |
| Velocidade | Mais lento | Mais rápido |
| Uso | HTTP, FTP, SSH | Streaming, Games |

## 🦀 Networking em Rust

### Cliente HTTP simples:
```rust
use reqwest;

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let response = reqwest::get("https://api.github.com")
        .await?
        .text()
        .await?;
    
    println!("Response: {}", response);
    Ok(())
}
```

### Servidor TCP simples:
```rust
use tokio::net::TcpListener;
use tokio::io::{AsyncReadExt, AsyncWriteExt};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let listener = TcpListener::bind("127.0.0.1:8080").await?;
    println!("Servidor rodando em http://127.0.0.1:8080");
    
    loop {
        let (mut socket, addr) = listener.accept().await?;
        println!("Nova conexão: {}", addr);
        
        tokio::spawn(async move {
            let mut buffer = [0; 1024];
            
            match socket.read(&mut buffer).await {
                Ok(n) => {
                    println!("Recebeu {} bytes", n);
                    let _ = socket.write_all(b"HTTP/1.1 200 OK\r\n\r\nHello!").await;
                }
                Err(e) => eprintln!("Erro: {}", e),
            }
        });
    }
}
```

---

# 📚 Recursos Recomendados

## 📖 Livros (GRÁTIS online):
1. **The Rust Book** - https://doc.rust-lang.org/book/
   - O recurso definitivo
   - Comece AQUI!

2. **Rust by Example** - https://doc.rust-lang.org/rust-by-example/
   - Aprenda fazendo
   - Excelente para praticar

3. **Rustlings** - https://github.com/rust-lang/rustlings
   - Exercícios interativos
   - Corrige seus erros

## 🎥 Vídeos:
1. **Let's Get Rusty** (YouTube)
2. **Jon Gjengset** - Rust avançado
3. **The Rust Programming Language** (No Starch Press)

## 🏃 Prática:
1. **Exercism.io** - Exercícios com mentoria
2. **Advent of Code** - Desafios de programação
3. **LeetCode** - Problemas de algoritmos

## 🌐 Comunidade:
1. **r/rust** (Reddit)
2. **Rust Discord**
3. **This Week in Rust** - Newsletter

---

# 🎯 Checklist de Progresso

## Fundamentos (Semana 1-2)
- [ ] Instalei Rust e configurei Neovim
- [ ] Entendi ownership e borrowing
- [ ] Fiz o "Jogo de Adivinhação" do Rust Book
- [ ] Consigo explicar stack vs heap

## Estruturas (Semana 3-4)
- [ ] Criei structs e implementei métodos
- [ ] Usei enums com pattern matching
- [ ] Trabalhei com Vec e HashMap
- [ ] Entendi str vs String

## Avançado (Semana 5-6)
- [ ] Escrevi código genérico
- [ ] Criei e implementei traits
- [ ] Entendi lifetimes básicos
- [ ] Usei closures

## Error Handling (Semana 7-8)
- [ ] Uso Result e Option naturalmente
- [ ] Propago erros com `?`
- [ ] Uso iterators funcionais
- [ ] Criei custom errors

## Concorrência (Semana 9-10)
- [ ] Criei threads
- [ ] Usei channels
- [ ] Trabalhei com Arc e Mutex
- [ ] Escrevi código async

## Projeto (Semana 11-12)
- [ ] Escolhi um projeto
- [ ] Implementei funcionalidades core
- [ ] Escrevi testes
- [ ] Deploy/publicação

---

# 🚀 Próximos Passos

1. **Hoje:** Leia os capítulos 1-3 do Rust Book
2. **Amanhã:** Faça o "Jogo de Adivinhação"
3. **Esta semana:** Complete Semana 1-2 do plano
4. **Use seu Neovim:** Pratique os atalhos que configuramos!

**Lembre-se:** Rust tem uma curva de aprendizado íngreme no início, mas vale MUITO a pena! 🦀

Boa sorte nos estudos! 🎉

