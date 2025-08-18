# order_system

Implementation of the Budgeting System with Business Rules requested in the test.
Focus on OOP, generics, DRY, Strategy, Template Method, Composition, Factory Pattern, and dynamic forms.

## Getting Started

Clone or extract this repository into a folder.

Install dependencies:
flutter pub get

### Structure

lib/
├─ models/
│  ├─ products/        # Product(abstract) + especializações
│  ├─ rules/           # BusinessRule(abstract) + estratégias
│  └─ fields/          # FormField(abstract) + configurações
├─ repositories/       # IRepository<T> + InMemoryRepository
├─ services/           # RulesEngine<T> + PriorityManager
├─ controllers/        # FormController<T> com estados interdependentes
└─ widgets/            # Widgets dinâmicos + FieldWidgetFactory
test/                  # Testes unitários (pricing, validation, visibility, controller)


#### Architectural Strategies

OOP & GENERIC

- FormController<T extends Product> guarantees type-safety.

- IRepository<T extends BaseModel> does not accept invalid types at compile time.

Strategy Pattern

- Interfaces IPricingStrategy, IValidationStrategy, IVisibilityStrategy.

- Rules implement these interfaces, allowing dynamic exchanges.

Template Method

- BusinessRule.apply()defines the base algorithm (canApply → applyEffect).

- Each rule only implements business logic.

Composition over Inheritance

- RulesEngine composed of PriorityManager (+ possibility of ConditionEvaluator and ActionExecutor).

Factory Pattern

- FieldWidgetFactory generates dynamic widgets based on metadata.
  
- Avoid duplicate if/switch in the main widget.

Mixins & Extensions

- Supported for validations and cross-sectional calculations.
  

#### Dry Analysis 

- Centralized validations in rules (IndustrialCertificationRule) and not duplicated in the UI.

- Price calculations are only done in the RulesEngine, never inside the Controller or Widget.
  
- Field visibility handled by a single rule (ProductFieldVisibilityRule), not duplicated across screens.
  
- Reuse: Any new product/rule can be plugged in without changing existing code (just inherit from Product or BusinessRule).

#### Generics & Constraints

- FormController<T extends Product> → only accepts products that inherit from Product.

- IRepository<T extends BaseModel> → only accepts models that inherit from BaseModel.

- This prevents the use of invalid types at compile time (e.g., Repository<String> does not compile).

 ### Screenshots

  <img width="352" height="784" alt="Captura de tela 2025-08-17 210120" src="https://github.com/user-attachments/assets/75a2e5d3-fe4b-4e91-bc34-43b0378c4a69" />
