import 'package:about_app/data/models/config_model.dart';
import 'package:about_app/features/about/controllers/about_controller.dart';
import 'package:about_app/features/about/widgets/rom_logo.dart';
import 'package:flutter/material.dart';

class RomInfoPage extends StatelessWidget {
  final AboutController controller;

  const RomInfoPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final data = controller.deviceInfo;

    if (data == null) {
      return const Center(child: Text("Loading device info..."));
    }

    final romName = _resolveRomName(data, controller.overrides);

    return CustomScrollView(
      slivers: [
        _RomSliverHeader(
          controller: controller,
          title: romName,
          version: data['androidVersion'] ?? 'Unknown',
        ),

        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _InfoTile(title: 'Device', value: data['device'] ?? 'Unknown'),
              _InfoTile(
                title: 'Android Version',
                value: data['androidVersion'] ?? 'Unknown',
              ),
              _InfoTile(title: 'Build ID', value: data['buildId'] ?? 'Unknown'),
              _InfoTile(
                title: 'Hardware',
                value: data['hardware'] ?? 'Unknown',
              ),
            ]),
          ),
        ),
      ],
    );
  }

  String _resolveRomName(Map data, Overrides? overrides) {
    if (overrides?.romName != null && overrides!.romName!.isNotEmpty) {
      return overrides.romName!;
    }

    if ((data['pixelVersion'] ?? '').isNotEmpty) return "Pixel Experience";
    if ((data['lineageVersion'] ?? '').isNotEmpty) return "LineageOS";
    if ((data['modVersion'] ?? '').isNotEmpty) return data['modVersion'];

    final fingerprint = (data['fingerprint'] ?? '').toLowerCase();
    if (fingerprint.contains("pixel")) return "Pixel Experience";

    return data['romDisplayId'] ?? "Unknown ROM";
  }
}

class _RomSliverHeader extends StatelessWidget {
  final String title;
  final String version;
  final AboutController controller;

  const _RomSliverHeader({
    required this.title,
    required this.version,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      stretch: true,
      surfaceTintColor: Colors.transparent,
      backgroundColor: color.surfaceContainerLow,

      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RomLogo(path: controller.overrides?.romLogo),
              const SizedBox(height: 12),
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              Text(
                "Android $version",
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: color.onSurfaceVariant),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String title;
  final String value;

  const _InfoTile({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: color.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(title: Text(title), subtitle: Text(value)),
    );
  }
}
