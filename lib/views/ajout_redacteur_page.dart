import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';

class AjoutRedacteurPage extends StatefulWidget {
  final RedacteurController controller;

  const AjoutRedacteurPage({super.key, required this.controller});

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _disciplineController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nomController.dispose();
    _disciplineController.dispose();
    super.dispose();
  }

  Future<void> _ajouterRedacteur() async {
    if (!_formKey.currentState!.validate() || _isSubmitting) return;

    setState(() => _isSubmitting = true);
    try {
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _disciplineController.text.trim(),
      );
      if (!mounted) return;
      await _afficherSuccesDialog();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de l’ajout : $e')),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _afficherSuccesDialog() async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Succès'),
        content: const Text('Rédacteur ajouté avec succès !'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryPink = Color(0xFFC2185B);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un Rédacteur'),
        backgroundColor: primaryPink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Veuillez saisir un nom'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _disciplineController,
                decoration: const InputDecoration(
                  labelText: 'Discipline',
                  prefixIcon: Icon(Icons.work),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Veuillez saisir une discipline'
                    : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPink,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _isSubmitting ? null : _ajouterRedacteur,
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Ajouter le rédacteur'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
