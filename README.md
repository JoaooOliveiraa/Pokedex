Arquitetura da Aplicação

A aplicação foi desenvolvida utilizando uma arquitetura em camadas, separando cada responsabilidade para manter o código organizado, facilitar manutenção e permitir futuras melhorias.

O fluxo da aplicação acontece da seguinte forma:

A camada de interface é responsável pela exibição das informações e interação com o usuário.
A camada de serviços realiza as requisições externas e comunicação com o banco de dados.
A PokéAPI fornece os dados dos Pokémon.
O Firebase Firestore armazena e recupera dados persistentes da aplicação.
Os models fazem a conversão e estruturação dos dados para uso na interface.

```mermaid
graph TD
    UI[Interface do Usuário] --> Services[Serviços]
    Services --> API[PokéAPI]
    Services --> Firestore[Firebase Firestore]
    API --> Models[Modelos de Dados]
    Firestore --> Models
    Models --> UI
```

Estrutura das camadas

Interface (UI):
Responsável pelas telas e componentes visuais.

Serviços (Services):
Responsável pela comunicação com APIs e Firebase.

Modelos (Models):
Responsável pela estruturação dos dados.

API Externa:
Fonte de dados dos Pokémon.

Firebase:
Responsável pela persistência de dados da aplicação.

Link da aplicação: https://cheerful-madeleine-2ee412.netlify.app/