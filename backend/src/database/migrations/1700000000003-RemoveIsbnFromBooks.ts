import { MigrationInterface, QueryRunner, TableColumn } from 'typeorm';

export class RemoveIsbnFromBooks1700000000003 implements MigrationInterface {
  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.dropColumn('books', 'isbn');
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.addColumn(
      'books',
      new TableColumn({
        name: 'isbn',
        type: 'varchar',
        isUnique: true,
        isNullable: false,
      }),
    );
  }
}
