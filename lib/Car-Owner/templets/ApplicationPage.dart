import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:brd/GETX/GetxFunctions/UserGetxController.dart';

class Applicationpage extends StatelessWidget {
  Applicationpage({super.key});

  final Usergetxcontroller controller = Get.put(Usergetxcontroller());

  // Controllers
  final TextEditingController locationCtrl = TextEditingController();
  final TextEditingController salaryCtrl = TextEditingController();
  final TextEditingController experienceCtrl = TextEditingController();
  final TextEditingController workingHoursCtrl = TextEditingController();
  final TextEditingController contactCtrl = TextEditingController();
  final TextEditingController createdAtCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Job Application'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _hasApplicationData()
            ? _buildFormView(context)
            : _buildEmptyView(context),
      ),
    );
  }

  bool _hasApplicationData() {
    return _isNotEmpty('location') &&
        _isNotEmpty('salary') &&
        _isNotEmpty('experience') &&
        _isNotEmpty('working_hours') &&
        _isNotEmpty('contact_number') &&
        _isNotEmpty('created_at');
  }

  bool _isNotEmpty(String key) {
    final value = controller.box.read(key);
    return value != null && value.toString().trim().isNotEmpty;
  }

  Widget _buildFormView(BuildContext context) {
    String location = controller.box.read('location') ?? 'N/A';
    String salary = controller.box.read('salary') ?? 'N/A';
    String experience = controller.box.read('experience') ?? 'N/A';
    String workingHours = controller.box.read('working_hours') ?? 'N/A';
    String contactNumber = controller.box.read('contact_number') ?? 'N/A';
    String createdAt = controller.box.read('created_at') ?? 'N/A';

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildField('Location', location),
          _buildField('Salary', salary),
          _buildField('Experience', experience),
          _buildField('Working Hours', workingHours),
          _buildField('Contact Number', contactNumber),
          _buildField('Created At', createdAt),
          const SizedBox(height: 20),

          // UPDATE + DELETE BUTTONS
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _openFormModal(context, isUpdate: true),
                  child: const Text('Update'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    Get.defaultDialog(
                      title: 'Confirm Deletion',
                      middleText:
                          'Are you sure you want to delete this application?',
                      textCancel: 'No',
                      textConfirm: 'Yes',
                      confirmTextColor: Colors.white,
                      onConfirm: () {
                        _deleteApplication();
                        Get.back();
                      },
                      onCancel: () {
                        Get.back();
                      },
                    );
                  },
                  child: const Text('Delete'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyView(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.insert_drive_file_outlined,
            size: 140,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          const Text(
            'No application applied',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => _openFormModal(context),
            child: const Text('Add Application'),
          ),
        ],
      ),
    );
  }

  void _openFormModal(BuildContext context, {bool isUpdate = false}) {
    // Prefill if update
    if (isUpdate) {
      locationCtrl.text = controller.box.read('location') ?? '';
      salaryCtrl.text = controller.box.read('salary') ?? '';
      experienceCtrl.text = controller.box.read('experience') ?? '';
      workingHoursCtrl.text = controller.box.read('working_hours') ?? '';
      contactCtrl.text = controller.box.read('contact_number') ?? '';
      createdAtCtrl.text = controller.box.read('created_at') ?? '';
    }

    showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
  builder: (context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        top: 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _inputField('Location', controller.locationcontroller),
            _inputField('Salary', controller.salarycontroller),
            _inputField('Experience', controller.experiencecontroller),
            _inputField('Working Hours', controller.workingcontroller),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: (){
                controller.UploadUserApplication(); // FIXED

                
              },
              child: const Text('Confirm'),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  },
);
  }

  void _deleteApplication() {
    controller.box.remove('location');
    controller.box.remove('salary');
    controller.box.remove('experience');
    controller.box.remove('working_hours');
    controller.box.remove('contact_number');
    controller.box.remove('created_at');

    Get.offAll(Applicationpage());
  }

  Widget _inputField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
