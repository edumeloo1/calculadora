# Calculadora de Rescisão

Sistema completo de cálculo de verbas rescisórias trabalhistas conforme legislação brasileira (CLT), desenvolvido para **Mendonça Galvão Contadores Associados**.

## 🎯 Características

- ✅ **Motor de Cálculo Robusto**: Implementação pura Python com todas as regras da CLT
- ✅ **Interface Web Moderna**: Flask com design responsivo e intuitivo
- ✅ **Memória de Cálculo Detalhada**: Auditoria completa de todas as rubricas
- ✅ **Geração de PDF**: Recibos profissionais prontos para impressão
- ✅ **Validação Completa**: CNPJ, CPF, datas e regras de negócio
- ✅ **Tabelas Configuráveis**: INSS e IRRF atualizáveis via JSON
- ✅ **Testes Automatizados**: Cobertura completa com pytest

## 📋 Funcionalidades

### Tipos de Rescisão Suportados
- Demissão sem justa causa (com multa FGTS 40%)
- Acordo mútuo (com multa FGTS 20%)
- Pedido de demissão
- Demissão com justa causa

### Cálculos Implementados
1. **Saldo de Salário**: Proporcional aos dias trabalhados no mês
2. **Aviso Prévio**: 30 dias + 3 dias/ano (máx 90 dias)
3. **Férias Proporcionais**: Com 1/3 constitucional
4. **Férias Vencidas**: Período aquisitivo completo + 1/3
5. **13º Salário Proporcional**: 1/12 por mês trabalhado
6. **Multa FGTS**: 40% (sem justa causa) ou 20% (acordo)
7. **INSS**: Alíquotas progressivas conforme tabela 2024
8. **IRRF**: Imposto de renda com deduções

## 🚀 Instalação

### Pré-requisitos
- Python 3.8 ou superior
- pip

### Passos

1. **Clone ou navegue até o diretório do projeto**
```bash
cd C:\Users\user\CalculatorRescision
```

2. **Crie um ambiente virtual (recomendado)**
```bash
python -m venv venv
venv\Scripts\activate  # Windows
```

3. **Instale as dependências**
```bash
pip install -r requirements.txt
```

4. **Execute a aplicação**
```bash
python run.py
```

5. **Acesse no navegador**
```
http://localhost:5000
```

## 📁 Estrutura do Projeto

```
CalculatorRescision/
├── app/
│   ├── core/                    # Motor de cálculo
│   │   ├── calculation_engine.py
│   │   ├── models.py
│   │   ├── validators.py
│   │   └── config_loader.py
│   ├── services/                # Serviços (PDF)
│   │   └── pdf_generator.py
│   └── web/                     # Camada web
│       ├── routes.py
│       ├── templates/
│       └── static/
├── config/
│   └── tax_tables.json          # Tabelas INSS/IRRF
├── tests/                       # Testes automatizados
├── requirements.txt
└── run.py
```

## 🧪 Testes

Execute os testes com pytest:

```bash
# Todos os testes
pytest tests/ -v

# Com cobertura
pytest tests/ --cov=app --cov-report=html

# Apenas cenários de referência
pytest tests/test_scenarios.py -v
```

## ⚙️ Configuração

### Tabelas Tributárias

Edite `config/tax_tables.json` para atualizar:
- Faixas e alíquotas do INSS
- Faixas e alíquotas do IRRF
- Deduções por dependente
- Parâmetros de aviso prévio e FGTS

### Variáveis de Ambiente

```bash
# Opcional: definir chave secreta
export SECRET_KEY="sua-chave-secreta-aqui"
```

## 📖 Uso

1. **Preencha o formulário** com dados da empresa, colaborador e rescisão
2. **Clique em "Calcular Rescisão"** para processar
3. **Revise os resultados** com proventos, descontos e total líquido
4. **Expanda "Memória de Cálculo"** para ver detalhes das fórmulas
5. **Gere o PDF** para impressão ou arquivo

## 🔍 Validações

O sistema valida automaticamente:
- ✅ CNPJ com dígitos verificadores
- ✅ CPF com dígitos verificadores
- ✅ Datas cronológicas (admissão < desligamento)
- ✅ Valores numéricos positivos
- ✅ Regras de negócio (ex: aviso prévio não aplicável em pedido de demissão)

## 📄 Geração de PDF

O sistema gera recibos profissionais em PDF com:
- Cabeçalho da empresa
- Dados do colaborador
- Discriminação de verbas rescisórias
- Totalizadores
- Espaço para assinaturas
- Observações legais

## 🛠️ Tecnologias

- **Backend**: Python 3.8+, Flask 3.0
- **PDF**: WeasyPrint 60.1
- **Testes**: pytest 7.4
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)
- **Validação**: python-dateutil 2.8

## ⚠️ Avisos Importantes

1. **Tabelas Tributárias**: Atualize regularmente conforme legislação vigente
2. **Validação Profissional**: Este sistema é auxiliar - sempre consulte um contador
3. **Homologação**: Para rescisões que exigem homologação, consulte o sindicato
4. **Backup**: Mantenha backup dos cálculos e PDFs gerados

## 📝 Próximos Passos

- [ ] Interface admin para editar tabelas tributárias
- [ ] Histórico de cálculos realizados
- [ ] Exportação para Excel
- [ ] Integração com sistemas de folha de pagamento
- [ ] Cálculo de rescisão complementar
- [ ] Suporte a múltiplos vínculos
- [ ] API REST para integração

## 📞 Suporte

Para dúvidas ou problemas:
1. Consulte a documentação no código
2. Execute os testes de referência
3. Verifique os logs de erro
4. Entre em contato com o desenvolvedor

## 📜 Licença

Desenvolvido para uso interno de **Mendonça Galvão Contadores Associados**.

---

**Desenvolvido com ❤️ para simplificar cálculos trabalhistas**
