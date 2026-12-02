import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme.dart';
import '../widgets/paramedic_card.dart';
import 'profile_screen.dart';

class ParamedicsScreen extends StatefulWidget {
  const ParamedicsScreen({super.key});

  @override
  State<ParamedicsScreen> createState() => _ParamedicsScreenState();
}

class _ParamedicsScreenState extends State<ParamedicsScreen> {
  String searchText = '';
  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final results = AppData.searchParamedics(
      searchText,
      selectedFilter,
    ); // SEARCH: calls the search in sample_data.dart

    return Scaffold(
      appBar: AppBar(title: const Text('Paramedics')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              pagePadding,
              pagePadding,
              pagePadding,
              8,
            ),
            child: TextField(
              onChanged: (value) => setState(
                () => searchText = value,
              ), // SEARCH: typing updates the list
              decoration: const InputDecoration(
                hintText: 'Search by name or centre',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: pagePadding),
            child: Row(
              children: [
                for (final filter in AppData.filters)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: selectedFilter == filter,
                      onSelected: (_) {
                        setState(
                          () => selectedFilter = filter,
                        ); // SEARCH: chip tapped
                      },
                    ),
                  ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(pagePadding, 12, pagePadding, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${results.length} of ${AppData.totalParamedics()} paramedics',
                style: const TextStyle(color: AppColors.textGrey),
              ),
            ),
          ),

          Expanded(
            child: results.isEmpty
                ? buildEmptyMessage()
                : ListView.separated(
                    padding: const EdgeInsets.all(pagePadding),
                    itemCount: results.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final paramedic = results[index];
                      return ParamedicCard(
                        paramedic: paramedic,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProfileScreen(paramedic: paramedic),
                            ),
                          );
                          if (mounted) setState(() {});
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget buildEmptyMessage() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 48, color: AppColors.grey),
          SizedBox(height: 8),
          Text(
            'No paramedics found',
            style: TextStyle(color: AppColors.textGrey, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
