# 🌍 Sistema de Reservas de Viagens - Banco de Dados Completo

Um banco de dados relacional completo e otimizado para sistemas de reservas de viagens, desenvolvido com MySQL.

## 📋 Índice

- [🎯 Sobre](#-sobre)
- [✨ Funcionalidades](#-funcionalidades)
- [🏗️ Estrutura do Banco](#-estrutura-do-banco)
- [🚀 Como Usar](#-como-usar)
- [📊 Modelo de Dados](#-modelo-de-dados)
- [🔧 Tecnologias](#-tecnologias)
- [📖 Exemplos de Uso](#-exemplos-de-uso)
- [🤝 Contribuindo](#-contribuindo)

## 🎯 Sobre

Este projeto fornece um banco de dados completo e pronto para uso em sistemas de reservas de viagens. Inclui todas as tabelas, relacionamentos, índices e procedimentos necessários para gerenciar usuários, destinos e reservas de forma eficiente.

## ✨ Funcionalidades

### 📊 Gerenciamento de Usuários
- Cadastro completo de usuários com informações pessoais
- Endereços normalizados e validados
- Controle de unicidade por e-mail

### 🗺️ Catálogo de Destinos
- Cadastro de destinos turísticos
- Descrições detalhadas
- Busca otimizada por nome

### 📅 Sistema de Reservas
- Criação e gerenciamento de reservas
- Status de reserva (confirmada, pendente, cancelada)
- Relacionamentos com usuários e destinos

### 🔍 Otimizações
- Índices para performance
- Chaves estrangeiras para integridade
- Normalização de dados
- CASCADE DELETE configurado

## 🏗️ Estrutura do Banco

### 📋 Tabelas Principais

#### `usuarios`
| Campo | Tipo | Descrição |
|-------|------|-----------|
| id | INT | Chave primária auto-incremento |
| nome | VARCHAR(255) | Nome completo do usuário |
| email | VARCHAR(255) | E-mail único do usuário |
| data_nascimento | DATE | Data de nascimento |
| rua | VARCHAR(100) | Rua do endereço |
| numero | VARCHAR(10) | Número do endereço |
| cidade | VARCHAR(50) | Cidade |
| estado | VARCHAR(50) | Estado |

#### `destinos`
| Campo | Tipo | Descrição |
|-------|------|-----------|
| id | INT | Chave primária auto-incremento |
| nome | VARCHAR(255) | Nome único do destino |
| descricao | VARCHAR(255) | Descrição detalhada |

#### `reservas`
| Campo | Tipo | Descrição |
|-------|------|-----------|
| id | INT | Chave primária auto-incremento |
| id_usuario | INT | FK para usuarios(id) |
| id_destino | INT | FK para destinos(id) |
| data | DATE | Data da reserva |
| status | VARCHAR(255) | Status da reserva |

## 🚀 Como Usar

### 📥 Instalação

1. **Clone o repositório**
   ```bash
   git clone https://github.com/seu-usuario/travel-booking-system.git
   cd travel-booking-system
   ```

2. **Execute o script SQL**
   ```bash
   mysql -u seu-usuario -p < travel-booking-system.sql
   ```

3. **Ou importe via MySQL Workbench**
   - Abra o MySQL Workbench
   - Crie uma nova conexão
   - Execute o arquivo `travel-booking-system.sql`

### 🐳 Docker (Opcional)

```bash
# Usando Docker Compose
docker-compose up -d

# Ou manualmente
docker run --name mysql-travel -e MYSQL_ROOT_PASSWORD=senha -p 3306:3306 -d mysql:latest
```

## 📊 Modelo de Dados

```mermaid
erDiagram
    usuarios ||--o{ reservas : faz
    destinos ||--o{ reservas : recebe
    
    usuarios {
        int id PK
        string nome
        string email UK
        date data_nascimento
        string rua
        string numero
        string cidade
        string estado
    }
    
    destinos {
        int id PK
        string nome UK
        string descricao
    }
    
    reservas {
        int id PK
        int id_usuario FK
        int id_destino FK
        date data
        string status
    }
```

## 🔧 Tecnologias

- **MySQL** 8.0+
- **InnoDB** Engine
- **UTF-8** Charset
- **Foreign Keys** para integridade referencial
- **Indexes** para performance

## 📖 Exemplos de Uso

### 🔍 Consultar todos os usuários
```sql
SELECT * FROM usuarios;
```

### 🏖️ Listar destinos disponíveis
```sql
SELECT * FROM destinos ORDER BY nome;
```

### 📅 Ver reservas de um usuário específico
```sql
SELECT u.nome, d.nome as destino, r.data, r.status
FROM reservas r
JOIN usuarios u ON r.id_usuario = u.id
JOIN destinos d ON r.id_destino = d.id
WHERE u.email = 'joao@example.com';
```

### 📊 Estatísticas
```sql
-- Total de reservas por destino
SELECT d.nome, COUNT(*) as total_reservas
FROM reservas r
JOIN destinos d ON r.id_destino = d.id
GROUP BY d.nome
ORDER BY total_reservas DESC;

-- Usuários mais ativos
SELECT u.nome, COUNT(*) as total_reservas
FROM reservas r
JOIN usuarios u ON r.id_usuario = u.id
GROUP BY u.nome
ORDER BY total_reservas DESC;
```

## 🎯 Casos de Uso

- **Agências de Viagens**: Sistema completo para gerenciar clientes e reservas
- **Hotéis e Pousadas**: Gerenciamento de hóspedes e reservas
- **Aplicativos de Viagem**: Backend para apps de reserva de viagens
- **Portais Turísticos**: Catálogo de destinos e sistema de reservas

## 🤝 Contribuindo

Contribuições são sempre bem-vindas! Para contribuir:

1. Faça um Fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 📞 Contato

Se você tiver alguma dúvida ou sugestão, fique à vontade para abrir uma [issue](https://github.com/seu-usuario/travel-booking-system/issues) ou entrar em contato.

---

<div align="center">
  <p>Desenvolvido com ❤️ para a comunidade de desenvolvimento</p>
  <p><em>Happy coding! 🚀</em></p>
</div>
</result>
</attempt_completion>
