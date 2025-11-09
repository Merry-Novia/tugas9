import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../edit/edit.dart';
import '../models/device_model.dart';
import '../viewmodels/device_viewmodel.dart';

class DeviceActionButtons extends StatelessWidget {
  final DeviceModel? device;

  const DeviceActionButtons({super.key, this.device});

  @override
  Widget build(BuildContext context) {
    final editDevice = EditDevice();

    if (device == null) {
      return FloatingActionButton.extended(
        onPressed: () async {
          try {
            await editDevice.addDevice({
              "name": "Device Baru",
              "data": {
                "year": 2024,
                "price": "899.99",
                "CPU model": "Intel Core i7",
                "Hard disk size": "512 GB",
              }
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('✅ Device baru berhasil ditambahkan!')),
            );
            context.read<DeviceViewModel>().refreshDevices();
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('❌ Gagal menambah device: $e')),
            );
          }
        },
        icon: const Icon(Icons.add),
        label: const Text("Tambah Device"),
        backgroundColor: Colors.blue,
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(
          icon: const Icon(Icons.edit, color: Colors.blue),
          tooltip: "Edit Device (PUT)",
          onPressed: () async {
            try {
              await editDevice.updateDevice(device!.id, {
                "name": "${device!.name} (Updated)",
                "data": device!.data,
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('✅ Device berhasil diperbarui!')),
              );
              context.read<DeviceViewModel>().refreshDevices();
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('❌ Gagal update device: $e')),
              );
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          tooltip: "Hapus Device (DELETE)",
          onPressed: () async {
            try {
              await editDevice.deleteDevice(device!.id);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('🗑️ Device berhasil dihapus!')),
              );
              context.read<DeviceViewModel>().refreshDevices();
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('❌ Gagal menghapus device: $e')),
              );
            }
          },
        ),
      ],
    );
  }
}
