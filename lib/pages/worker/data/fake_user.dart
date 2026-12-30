import 'model/user.dart';

final List<User> fakeUsers = [
  User(
    id: 'worker-001',
    firstName: 'Mary',
    lastName: 'Wanjiku',
    avatarUrl: 'https://gravatar.com/avatar/55dc03d54bb5528929de73b81fe43e2d?s=400&d=robohash&r=x',
    phone: '254712345678',
    email: 'mary@gmail.com',
    role: UserRole.worker,
  ),

  User(
    id: 'user-002',
    firstName: 'John',
    lastName: 'Kamau',
    avatarUrl: 'https://gravatar.com/avatar/55dc03d54bb5528929de73b81fe43e2d?s=400&d=robohash&r=x',
    phone: '254723456789',
    email: 'john@gmail.com',
    role: UserRole.customer,
  ),

  User(
    id: 'worker-002',
    firstName: 'Jane',
    lastName: 'Njeri',
    avatarUrl: 'https://gravatar.com/avatar/55dc03d54bb5528929de73b81fe43e2d?s=400&d=robohash&r=x',
    phone: '254734567890',
    email: 'jane@gmail.com',
    role: UserRole.worker,
  ),
];
