import 'package:flutter/material.dart';
import 'package:prueba_ejemplo/widgets/recipes.dart';

class TagFilterWidget extends StatefulWidget {
  final List<dynamic> recipes;
  const TagFilterWidget({super.key, required this.recipes});

  @override
  State<TagFilterWidget> createState() => _TagFilterWidgetState();
}

class _TagFilterWidgetState extends State<TagFilterWidget> {
  late List<dynamic> _filtered;
  late List<String> _tags;
  String? _selected;

  @override
  void initState() {
    super.initState();
    _filtered = widget.recipes;
    _tags = widget.recipes
        .expand((r) => r["tags"] as List<dynamic>? ?? [])
        .map((t) => t.toString())
        .toSet()
        .toList();
  }

  void _filter(String? tag) => setState(() {
    _selected = tag;
    _filtered = tag == null 
        ? widget.recipes 
        : widget.recipes.where((r) => r["tags"]?.contains(tag)).toList();
  });

  @override
  Widget build(BuildContext context) => Column(
    children: [
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding:  EdgeInsets.symmetric(horizontal: 8),
            itemCount: _tags.length,
            itemBuilder: (context, i) => Padding(
              padding:  EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () => _filter(_tags[i]),
                child: Chip(
                  label: Text(_tags[i]),
                  backgroundColor: _selected == _tags[i] ? Colors.blue : null,
                  labelStyle: TextStyle(color: _selected == _tags[i] ? Colors.white : null),
                ),
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () => _filter(null),
            child: Text('Limpiar filtro: $_selected'),
          ),
        ),
      Expanded(child: Recipes(info_general: _filtered)),
    ],
  );
}