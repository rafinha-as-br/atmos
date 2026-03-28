import 'package:atmos_app/features/search_city/presentation/widgets/city_suggestion_card.dart';
import 'package:flutter/material.dart';
import '../../../../core/services/location/location_service.dart';
import '../../../../app/providers/location_controller.dart';

/* Todo:
*   - Adjust the search suggestion for showing the city name, lat, lon and country name.
*   -
*
* */


class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _searchController = TextEditingController();
  List<LocationSuggestion> _suggestions = [];
  bool _isLoading = false;

  Future<void> _performSearch(String query) async {
    if (query.isEmpty) {
      setState(() => _suggestions = []);
      return;
    }

    setState(() => _isLoading = true);
    final results = await LocationService().getSuggestions(query);
    setState(() {
      _suggestions = results;
      print('passed here!');
      print(_suggestions);
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search City'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              onChanged: _performSearch,
              decoration: InputDecoration(
                labelText: 'City Name',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _isLoading 
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : null,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _suggestions.isEmpty && !_isLoading
                  ? const Center(child: Text('Type a city to search'))
                  : ListView.builder(
                      itemCount: _suggestions.length,
                      itemBuilder: (context, index) {
                        final suggestion = _suggestions[index];
                        return CitySuggestionCard(
                            locationSuggestion: suggestion
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
