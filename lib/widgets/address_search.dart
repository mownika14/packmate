import 'package:corider/providers/place_api_provider.dart';
import 'package:flutter/material.dart';

class AddressSearch extends SearchDelegate<Suggestion> {
  final String sessionToken;
  late PlaceApiProvider apiClient;

  AddressSearch(this.sessionToken) {
    apiClient = PlaceApiProvider(sessionToken);
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        tooltip: 'Clear',
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      )
    ];
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return FutureBuilder(
      future: query == ""
          ? null
          : apiClient.fetchSuggestions(
              query, Localizations.localeOf(context).languageCode, 'IN'),
      builder: (context, snapshot) => query == ''
          ? Container(
              padding: const EdgeInsets.all(16.0),
              child: const Text('Enter your address'),
            )
          : snapshot.hasError
              ? Container(
                  padding: const EdgeInsets.all(16.0),
                  child: Text('Error: ${snapshot.error}'),
                )
              : snapshot.hasData
                  ? snapshot.data!.isEmpty
                      ? Container(
                          padding: const EdgeInsets.all(16.0),
                          child: const Text('No addresses found'),
                        )
                      : ListView.builder(
                          itemBuilder: (context, index) => ListTile(
                            title: Text((snapshot.data![index]).description),
                            onTap: () {
                              close(context, snapshot.data![index]);
                            },
                          ),
                          itemCount: snapshot.data!.length,
                        )
                  : const Padding(
                      padding: EdgeInsets.all(16), child: Text('Searching...')),
    );
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      tooltip: 'Back',
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return const Center(
      child: Text('No results'),
    );
  }
}
