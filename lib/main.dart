import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FormExample());
  }
}

class FormExample extends StatefulWidget {
  @override
  _FormExampleState createState() => _FormExampleState();
}

class _FormExampleState extends State<FormExample> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _apellidoController = TextEditingController();
  final _correoController = TextEditingController();

  List<Map<String, String>> datos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Formulario')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(labelText: 'Nombre'),
                validator: (value) =>
                    value!.isEmpty ? 'Ingrese el nombre' : null,
              ),
              TextFormField(
                controller: _apellidoController,
                decoration: InputDecoration(labelText: 'Apellido'),
                validator: (value) =>
                    value!.isEmpty ? 'Ingrese el apellido' : null,
              ),
              TextFormField(
                controller: _correoController,
                decoration: InputDecoration(labelText: 'Correo'),
                validator: (value) =>
                    value!.isEmpty ? 'Ingrese el Correo' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Guardar'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    setState(() {
                      datos.add({
                        'nombre': _nombreController.text,
                        'apellido': _apellidoController.text,
                        'correo': _correoController.text,
                      });
                      _nombreController.clear();
                      _apellidoController.clear();
                      _correoController.clear();
                    });
                  }
                },
              ),
              SizedBox(height: 20),
              Text('Datos Ingresados:'),
              ...datos.map(
                (dato) => Text(
                  '${dato['nombre']} ${dato['apellido']} - ${dato['correo']}',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
