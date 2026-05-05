import 'package:about_app/data/models/person_model.dart';
import 'package:about_app/features/about/controllers/about_controller.dart';
import 'package:about_app/features/about/widgets/person_avatar.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PeoplePage extends StatelessWidget {
  final AboutController controller;
  const PeoplePage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final people = controller.people;

    if (people.isEmpty) {
      return const Center(child: Text('No contributors found'));
    }

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 140,
          pinned: true,
          stretch: true,
          surfaceTintColor: Colors.transparent,
          backgroundColor: Theme.of(context).colorScheme.surface,

          flexibleSpace: FlexibleSpaceBar(
            title: const Text('Team'),
            titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
            collapseMode: CollapseMode.pin,
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return _PersonCard(person: people[index]);
            }, childCount: people.length),
          ),
        ),
      ],
    );
  }
}

class _PersonCard extends StatelessWidget {
  final Person person;
  const _PersonCard({required this.person});

  Future _handleTap(BuildContext context, Person person) async {
    if (person.links.isEmpty) return;

    if (person.links.length == 1) {
      final url = Uri.parse(person.links.first.url);
      await launchUrl(url, mode: LaunchMode.inAppWebView);
      return;
    }

    _showLinkChooser(context, person.links);
  }

  void _showLinkChooser(BuildContext context, List<Link> links) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "${person.name}'s Links",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              Divider(
                color: Theme.of(context).colorScheme.outlineVariant,
                height: 1,
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: links.map((link) {
                    return ListTile(
                      leading: Icon(_getIcon(link.type)),
                      title: Text(_formatType(link.type)),
                      subtitle: Text(link.url),
                      trailing: const Icon(Icons.open_in_new_rounded),
                      onTap: () async {
                        Navigator.pop(context);
                        final url = Uri.parse(link.url);
                        await launchUrl(url, mode: LaunchMode.inAppWebView);
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  IconData _getIcon(String type) {
    switch (type.toLowerCase()) {
      case 'github':
        return Icons.code;
      case 'telegram':
        return Icons.send;
      case 'website':
      case 'portfolio':
        return Icons.language;
      default:
        return Icons.link;
    }
  }

  String _formatType(String type) {
    switch (type.toLowerCase()) {
      case 'github':
        return 'GitHub';
      case 'telegram':
        return 'Telegram';
      case 'website':
        return 'Website';
      case 'portfolio':
        return 'Portfolio';
      default:
        return type;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: color.outlineVariant),
        borderRadius: BorderRadiusGeometry.circular(16),
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        onTap: () => _handleTap(context, person),
        leading: PersonAvatar(person: person),
        title: Text(
          person.name,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Text(person.designation),
        trailing: person.links.isNotEmpty
            ? const Icon(Icons.chevron_right_rounded)
            : null,
      ),
    );
  }
}
