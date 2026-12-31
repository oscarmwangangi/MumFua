import 'model/user.dart';

final List<User> fakeUsers = [
  // Workers
  const User(
    id: 'worker-001',
    firstName: 'Mary',
    lastName: 'Wanjiku',
    avatarUrl: 'https://gravatar.com/avatar/55dc03d54bb5528929de73b81fe43e2d?s=400&d=robohash&r=x',
    phone: '254712345678',
    email: 'mary@gmail.com',
    role: UserRole.worker,
    area: 'Kasarani',
  ),
  const User(
    id: 'worker-002',
    firstName: 'Jane',
    lastName: 'Njeri',
    avatarUrl: 'https://gravatar.com/avatar/55dc03d54bb5528929de73b81fe43e2d?s=400&d=robohash&r=x',
    phone: '254734567890',
    email: 'jane@gmail.com',
    role: UserRole.worker,
    area: 'Roysambu',
  ),

  // Customers
  const User(
    id: 'user-002',
    firstName: 'John',
    lastName: 'Kamau',
    avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
    phone: '254723456789',
    email: 'john@gmail.com',
    role: UserRole.customer,
    area: 'Kasarani',
  ),
  const User(
    id: 'user-003',
    firstName: 'Sarah',
    lastName: 'Wambui',
    avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    phone: '254711223344',
    email: 'sarah.wambui@gmail.com',
    role: UserRole.customer,
    area: 'Kasarani',
  ),
  const User(
    id: 'user-004',
    firstName: 'Peter',
    lastName: 'Mwangi',
    avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
    phone: '254733888999',
    email: 'peter.mwangi@gmail.com',
    role: UserRole.customer,
    area: 'Roysambu',
  ),
  const User(
    id: 'user-005',
    firstName: 'Faith',
    lastName: 'Njeri',
    avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150',
    phone: '254755112233',
    email: 'faith.njeri@gmail.com',
    role: UserRole.customer,
    area: 'Zimmerman',
  ),
];

/// List containing only fake customers
final List<User> fakeCustomers = fakeUsers.where((u) => u.role == UserRole.customer).toList();

/// Helper to get user by ID (customer or worker)
User? getUserById(String id) {
  try {
    return fakeUsers.firstWhere((u) => u.id == id);
  } catch (_) {
    return null;
  }
}

/// Helper to get customer by ID
User? getCustomerById(String id) {
  try {
    return fakeCustomers.firstWhere((u) => u.id == id);
  } catch (_) {
    return null;
  }
}
