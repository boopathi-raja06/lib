import { AppDataSource } from '../../config/typeorm.config';
import { User } from '../../users/user.entity';
import { UserRole } from '../../users/enums/user-role.enum';
import * as bcrypt from 'bcrypt';

async function seed() {
  try {
    // Initialize database connection
    await AppDataSource.initialize();
    console.log('✅ Database connection established');

    const userRepository = AppDataSource.getRepository(User);

    // Check if admin already exists
    const existingAdmin = await userRepository.findOne({
      where: { email: 'admin@library.com' },
    });

    if (existingAdmin) {
      console.log('⚠️  Admin user already exists');
      await AppDataSource.destroy();
      return;
    }

    // Create admin user
    // Note: Password will be hashed by @BeforeInsert hook in User entity
    const admin = userRepository.create({
      email: 'admin@library.com',
      password: 'Admin@123',
      role: UserRole.ADMIN,
    });

    await userRepository.save(admin);
    console.log('✅ Admin user created successfully');
    console.log('📧 Email: admin@library.com');
    console.log('🔑 Password: Admin@123');

    await AppDataSource.destroy();
    console.log('✅ Seeding completed');
  } catch (error) {
    console.error('❌ Error seeding database:', error);
    process.exit(1);
  }
}

seed();
