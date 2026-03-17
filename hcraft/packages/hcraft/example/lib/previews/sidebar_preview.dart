import 'package:flutter/material.dart';
import 'package:hcraft/hcraft.dart';

class SidebarPreview extends StatefulWidget {
  const SidebarPreview({super.key});

  @override
  State<SidebarPreview> createState() => _SidebarPreviewState();
}

class _SidebarPreviewState extends State<SidebarPreview> {
  String _activeTab = 'Dashboard';

  void _setActiveTab(String tab) {
    setState(() => _activeTab = tab);
  }

  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final colors = theme.colorScheme;
    final typo = theme.typography;

    return Container(
      color: colors.background,
      child: SafeArea(
        child: Row(
          children: [
            // Left sidebar
            HCraftSidebar(
              topItems: [
                HCraftSidebarItem(
                  label: 'Dashboard',
                  iconBuilder: (color) => Icon(Icons.grid_view_rounded, color: color, size: 20),
                  isActive: _activeTab == 'Dashboard',
                  onTap: () => _setActiveTab('Dashboard'),
                ),
                HCraftSidebarItem(
                  label: 'Meetings',
                  iconBuilder: (color) => Icon(Icons.video_call_outlined, color: color, size: 20),
                  isActive: _activeTab == 'Meetings',
                  onTap: () => _setActiveTab('Meetings'),
                ),
                HCraftSidebarItem(
                  label: 'Calendar',
                  iconBuilder: (color) => Icon(Icons.calendar_month_outlined, color: color, size: 20),
                  isActive: _activeTab == 'Calendar',
                  onTap: () => _setActiveTab('Calendar'),
                ),
                HCraftSidebarItem(
                  label: 'Participants',
                  iconBuilder: (color) => Icon(Icons.people_outline, color: color, size: 20),
                  isActive: _activeTab == 'Participants',
                  onTap: () => _setActiveTab('Participants'),
                ),
                HCraftSidebarItem(
                  label: 'Invites',
                  iconBuilder: (color) => Icon(Icons.mail_outline, color: color, size: 20),
                  isActive: _activeTab == 'Invites',
                  onTap: () => _setActiveTab('Invites'),
                ),
                HCraftSidebarItem(
                  label: 'Plans',
                  iconBuilder: (color) => Icon(Icons.description_outlined, color: color, size: 20),
                  isActive: _activeTab == 'Plans',
                  onTap: () => _setActiveTab('Plans'),
                ),
                HCraftSidebarItem(
                  label: 'Integrations',
                  iconBuilder: (color) => Icon(Icons.electrical_services_outlined, color: color, size: 20),
                  isActive: _activeTab == 'Integrations',
                  onTap: () => _setActiveTab('Integrations'),
                ),
              ],
              bottomItems: [
                HCraftSidebarItem(
                  label: 'Settings',
                  iconBuilder: (color) => Icon(Icons.settings_outlined, color: color, size: 20),
                  isActive: _activeTab == 'Settings',
                  onTap: () => _setActiveTab('Settings'),
                ),
                HCraftSidebarItem(
                  label: 'Profile',
                  iconBuilder: (color) => Icon(Icons.person_outline, color: color, size: 20),
                  isActive: _activeTab == 'Profile',
                  onTap: () => _setActiveTab('Profile'),
                ),
              ],
            ),

            // Main content area placeholder
            Expanded(
              child: Container(
                color: HCraftColors.surface.muted,
                child: Center(
                  child: Text(
                    '$_activeTab Content',
                    style: typo.h2.semiBold.copyWith(
                      color: HCraftColors.text.muted,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
