import 'package:dae/Core/Controllers/user_role.controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DocumentUploadSection extends StatelessWidget {
  final UserSelectionController controller;

  const DocumentUploadSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.showDocumentUpload.value
          ? Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.upload_file, color: Colors.orange[700]),
                      SizedBox(width: 8),
                      Text(
                        'Document Upload Required',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange[700],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Please upload your credentials and identification documents',
                    style: TextStyle(color: Colors.orange[600]),
                  ),
                  SizedBox(height: 16),

                  // Upload Button
                  ElevatedButton.icon(
                    onPressed: controller.uploadDocument,
                    icon: Icon(Icons.cloud_upload),
                    label: Text('Upload Documents'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),

                  SizedBox(height: 16),

                  // Uploaded Documents List
                  if (controller.uploadedDocuments.isNotEmpty) ...[
                    Text(
                      'Uploaded Documents:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    ...controller.uploadedDocuments.asMap().entries.map((
                      entry,
                    ) {
                      int index = entry.key;
                      PlatformFile file = entry.value;
                      return Container(
                        margin: EdgeInsets.only(bottom: 8),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.description, color: Colors.blue),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    file.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    '${(file.size / 1024 / 1024).toStringAsFixed(2)} MB',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => controller.removeDocument(index),
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ],
              ),
            )
          : SizedBox.shrink(),
    );
  }
}
