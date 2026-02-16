import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ShippingAddressesPage()));

class Address {
  String name, street, city, state, zip, phone;
  bool isDefault;

  Address({
    required this.name,
    required this.street,
    required this.city,
    required this.state,
    required this.zip,
    required this.phone,
    this.isDefault = false,
  });
}

class ShippingAddressesPage extends StatefulWidget {
  const ShippingAddressesPage({super.key});

  @override
  State<ShippingAddressesPage> createState() => _ShippingAddressesPageState();
}

class _ShippingAddressesPageState extends State<ShippingAddressesPage> {
  final List<Address> _addresses = [
    Address(
      name: 'Home',
      street: '123 Main Street, Apt 4B',
      city: 'New York',
      state: 'NY',
      zip: '10001',
      phone: '+1 (123) 456-7890',
      isDefault: true,
    ),
    Address(
      name: 'Office',
      street: '456 Business Ave, Suite 200',
      city: 'New York',
      state: 'NY',
      zip: '10002',
      phone: '+1 (123) 456-7891',
    ),
  ];

  void _showAddAddressDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            backgroundColor: Colors.white, // Matching that cream/tan color
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Add New Address",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTextField("Name (e.g., Home, Office)"),
                  _buildTextField("Street Address"),
                  _buildTextField("City"),
                  Row(
                    children: [
                      Expanded(child: _buildTextField("State")),
                      const SizedBox(width: 10),
                      Expanded(child: _buildTextField("ZIP Code")),
                    ],
                  ),
                  _buildTextField("Phone Number"),
                  Row(
                    children: [
                      Checkbox(
                        value: false,
                        onChanged: (val) {},
                        activeColor: const Color(0xFF005F5F),
                      ),
                      const Text("Set as default address"),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: const Color(0xFF005F5F)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF005F5F),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          "Add",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }

  Widget _buildTextField(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 14, color: Colors.grey),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Shipping Addresses",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: const Color(0xFF005F5F)),
            onPressed: _showAddAddressDialog,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _addresses.length,
                itemBuilder:
                    (context, index) => _addressCard(_addresses[index]),
              ),
            ),
            OutlinedButton.icon(
              onPressed: _showAddAddressDialog,
              icon: const Icon(Icons.add, color: const Color(0xFF005F5F)),
              label: const Text(
                "Add New Address",
                style: TextStyle(color: Colors.black),
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                side: const BorderSide(color: const Color(0xFF005F5F)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _addressCard(Address address) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0,
      color: Colors.grey[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  address.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
                if (address.isDefault)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(119, 0, 95, 95),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "Default",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                  ),
                const Spacer(),
                const Icon(Icons.more_vert, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 8),
            Text(address.street, style: const TextStyle(color: Colors.grey)),
            Text(
              "${address.city}, ${address.state} ${address.zip}",
              style: const TextStyle(color: Colors.grey),
            ),
            Text(address.phone, style: const TextStyle(color: Colors.grey)),
            if (!address.isDefault) ...[
              const Divider(height: 32),
              const Center(
                child: Text(
                  "Set as Default",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
