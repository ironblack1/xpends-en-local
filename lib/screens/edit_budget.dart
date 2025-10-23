import 'package:flutter/material.dart';

class EditBudget extends StatefulWidget {

  const EditBudget({
    super.key,
    required this.categoria,
    required this.gastoActual,
    required this.presupuesto,
    required this.color,
    required this.icono,
  });

  final String categoria;
  final double gastoActual;
  final double presupuesto;
  final Color color;
  final IconData icono;

  @override
  EditBudgetState createState() => EditBudgetState();
}

class EditBudgetState extends State<EditBudget> {
  
  late TextEditingController _presupuestoController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _presupuestoController = TextEditingController(
      text: widget.presupuesto.toString(),
    );
  }

  @override
  void dispose() {
    _presupuestoController.dispose();
    super.dispose();
  }

  void _guardarPresupuesto() {
    if (_formKey.currentState!.validate()) {
      final nuevoPresupuesto = double.tryParse(
        _presupuestoController.text.replaceAll(RegExp(r'[^0-9.]'), ''),
      );
      
      if (nuevoPresupuesto != null) {
        Navigator.pop(context, {
          'categoria': widget.categoria,
          'nuevoPresupuesto': nuevoPresupuesto,
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Text('Editar ${widget.categoria}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _guardarPresupuesto,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: widget.color.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(widget.icono, size: 40, color: widget.color),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.categoria,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Gasto actual: \$${widget.gastoActual.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Campo de entrada para el presupuesto
              TextFormField(
                controller: _presupuestoController,
                decoration: InputDecoration(
                  labelText: 'Nuevo presupuesto',
                  prefixText: '\$ ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese un valor';
                  }
                  final number = double.tryParse(
                    value.replaceAll(RegExp(r'[^0-9.]'), ''),
                  );
                  if (number == null || number <= 0) {
                    return 'Ingrese un valor válido mayor a 0';
                  }
                  return null;
                },
                onChanged: (value) {
                  final cleanValue = value.replaceAll(RegExp(r'[^0-9.]'), '');
                  if (cleanValue != value) {
                    _presupuestoController.value = TextEditingValue(
                      text: cleanValue,
                      selection: TextSelection.collapsed(offset: cleanValue.length),
                    );
                  }
                },
              ),
              
              const SizedBox(height: 24),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _guardarPresupuesto,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Guardar Cambios',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}