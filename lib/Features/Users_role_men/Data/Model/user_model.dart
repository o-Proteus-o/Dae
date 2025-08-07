import 'package:flutter/material.dart';

class UserRole {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final bool requiresDocuments;

  const UserRole({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    this.requiresDocuments = false,
  });

  // Override equality operator
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! UserRole) return false;
    return id == other.id;
  }

  // Override hashCode
  @override
  int get hashCode => id.hashCode;

  // Optional: Override toString for debugging
  @override
  String toString() {
    return 'UserRole(id: $id, name: $name, requiresDocuments: $requiresDocuments)';
  }

  // Optional: Add copyWith method for immutability
  UserRole copyWith({
    String? id,
    String? name,
    String? description,
    IconData? icon,
    bool? requiresDocuments,
  }) {
    return UserRole(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      requiresDocuments: requiresDocuments ?? this.requiresDocuments,
    );
  }
}
