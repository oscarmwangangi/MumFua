
import 'model/user.dart';

final List<User> fakeUsers = [
  User(
    id: 'user-001',
    firstName: 'Mary',
    lastName: 'Wanjiku',
    phone: '254712345678',
    email: 'mary@gmail.com',
    role: UserRole.worker,
  ),

  User(
    id: 'user-002',
    firstName: 'John ',
    lastName: 'Kamau',
    phone: '254723456789',
    email: 'john@gmail.com',
    role: UserRole.customer,
  ),

  User(
    id: 'user-003',
    firstName: 'Jane ',
    lastName: 'Njeri',
    phone: '254734567890',
    email: 'jane@gmail.com',
    role: UserRole.worker,
  ),
];