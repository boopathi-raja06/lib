import { IsNotEmpty, IsString, IsOptional, IsDateString } from 'class-validator';

export class CreateBookDto {
  @IsNotEmpty()
  @IsString()
  title: string;

  @IsNotEmpty()
  @IsString()
  author: string;

  @IsOptional()
  @IsString()
  description?: string;

  @IsNotEmpty()
  @IsDateString()
  publishedAt: string;

  @IsOptional()
  @IsString()
  coverUrl?: string;
}
