import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:contacts_service/contacts_service.dart';
import 'package:permission_handler/permission_handler.dart';

// Settings Screen
class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  late Battery _battery; // Battery instance to check battery status
  late Connectivity _connectivity; // Connectivity instance to check network connectivity
  late ConnectivityResult _connectivityResult; // Current network connectivity result
  int _batteryLevel = 0; // Battery level percentage
  BatteryState _batteryState = BatteryState.unknown; // Battery state (e.g., charging, discharging)

  @override
  void initState() {
    super.initState();
    _battery = Battery(); // Initialize battery instance
    _connectivity = Connectivity(); // Initialize connectivity instance
    _fetchBatteryStatus(); // Fetch initial battery status
    _fetchNetworkConnectivity(); // Fetch initial network connectivity
  }

  // Fetch the current battery status and level
  Future<void> _fetchBatteryStatus() async {
    _batteryLevel = await _battery.batteryLevel; 
    _batteryState = await _battery.batteryState; 
    setState(() {}); 
  }

  // Fetch the current network connectivity status
  Future<void> _fetchNetworkConnectivity() async {
    _connectivityResult = await _connectivity.checkConnectivity(); 
    setState(() {}); 
  }

  // Request permission to access contacts and navigate to the ContactsPage if granted
  Future<void> _requestContactsPermission() async {
    final status = await Permission.contacts.status; 
    if (!status.isGranted) {
      final result = await Permission.contacts.request(); 
      if (!result.isGranted) {
        print('Contacts permission denied');
        return;
      }
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ContactsPage()), 
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'), 
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildStatusCard(
              title: "Battery Status",
              icon: Icons.battery_full, 
              content: "${_batteryLevel}% (${_batteryState.toString().split('.').last})", // Display battery level and state
              color: theme.primaryColor,
            ),
            const SizedBox(height: 16.0),
            _buildStatusCard(
              title: "Network Connectivity",
              icon: Icons.network_check, 
              content: _connectivityResult.toString().split('.').last, // Display network connectivity status
              color: theme.primaryColor,
            ),
            const SizedBox(height: 16.0),
            ElevatedButton.icon(
              onPressed: _requestContactsPermission, // Button to request contacts permission
              icon: const Icon(Icons.contacts),
              label: const Text('View Contacts'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
                backgroundColor: theme.primaryColor,
                textStyle: theme.textTheme.bodyLarge?.copyWith(fontSize: 16.0, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build a status card displaying information
  Widget _buildStatusCard({required String title, required IconData icon, required String content, required Color color}) {
    final theme = Theme.of(context);

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: Icon(icon, color: color), 
        title: Text(title, style: theme.textTheme.titleLarge?.copyWith(color: color)), 
        subtitle: Text(content, style: theme.textTheme.bodyMedium), 
      ),
    );
  }
}

// ContactsPage class to display a list of contacts
class ContactsPage extends StatefulWidget {
  @override
  _ContactsPageState createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  List<Contact> _contacts = []; // List to store contacts

  @override
  void initState() {
    super.initState();
    _getContacts(); 
  }

  // Fetch contacts from the device
  Future<void> _getContacts() async {
    try {
      Iterable<Contact> contacts = await ContactsService.getContacts(); 
      setState(() {
        _contacts = contacts.toList(); 
      });
    } catch (e) {
      print('Error fetching contacts: $e'); 
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'), 
      ),
      body: _contacts.isEmpty
          ? const Center(child: CircularProgressIndicator()) // Show loading spinner if contacts are empty
          : ListView.builder(
              itemCount: _contacts.length, 
              itemBuilder: (context, index) {
                final contact = _contacts[index]; 
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16.0),
                    leading: CircleAvatar(
                      child: Text(contact.displayName?[0] ?? 'N'), 
                      backgroundColor: theme.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    title: Text(contact.displayName ?? 'No Name', style: theme.textTheme.bodyLarge), 
                    subtitle: Text(contact.phones?.isNotEmpty == true ? contact.phones!.first.value ?? '' : 'No Phone Number', style: theme.textTheme.bodySmall), 
                  ),
                );
              },
            ),
    );
  }
}
